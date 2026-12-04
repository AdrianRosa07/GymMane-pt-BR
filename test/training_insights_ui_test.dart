import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repforja/l10n/l10n.dart';
import 'package:repforja/models/workout.dart';
import 'package:repforja/screens/progress_screen.dart';
import 'package:repforja/screens/session_screen.dart';
import 'package:repforja/services/local_store.dart';
import 'package:repforja/state/fit_state.dart';
import 'package:repforja/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const bench = 'EIeI8Vf';

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('pt');
  });

  testWidgets('select a movement equivalent from an active session', (tester) async {
    final routine = fit.createRoutine('Treino A');
    fit.toggleRoutineExercise(routine, bench);
    fit.startRoutine(fit.routines.single);
    late BuildContext context;
    await tester.pumpWidget(MaterialApp(theme: AppTheme.light, home: Builder(builder: (ctx) {
      context = ctx;
      return const Scaffold();
    })));
    showSwapExerciseSheet(context, 0);
    await tester.pumpAndSettle();
    expect(find.text('EXERCÍCIOS EQUIVALENTES'), findsOneWidget);
    final replacement = fit.equivalentExercises(fit.exerciseById(bench)!).first;
    await tester.tap(find.text(t.catalogName(replacement.id, replacement.name)).first);
    await tester.pumpAndSettle();
    expect(fit.session!.exercises.single.id, replacement.id);
    fit.saveAndExit();
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('open the recovery map from the accumulated fatigue estimate', (tester) async {
    fit.sessions.add(LoggedSession(DateTime.now(), 1800, [
      LoggedExercise(bench, 'Bench', 'chest', [for (var i = 0; i < 6; i++) LoggedSet(8, 60)]),
    ]));
    await tester.pumpWidget(MaterialApp(theme: AppTheme.light, home: const Scaffold(body: ProgressScreen())));
    final summary = find.text(t.accumulatedFatigue);
    await tester.scrollUntilVisible(summary, 320, scrollable: find.byType(Scrollable).first);
    await tester.pump(const Duration(seconds: 1));
    await Scrollable.ensureVisible(tester.element(summary), alignment: 0.4);
    await tester.pump();
    expect(find.textContaining(t.muscle('chest'), findRichText: true), findsWidgets);
    await tester.tap(summary);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(t.recoveryAdjust), findsOneWidget);
    expect(find.text(t.muscle('chest')), findsWidgets);
  });
}
