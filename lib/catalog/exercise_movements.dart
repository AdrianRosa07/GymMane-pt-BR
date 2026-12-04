// Catalogue IDs keep movement matches stable across display languages.
const exerciseMovements = <String, String>{
  'EIeI8Vf': 'flat chest press', // Barbell Bench Press
  'SpYC0Kp': 'flat chest press', // Dumbbell Bench Press
  'I4hDWkc': 'flat chest press', // Push-up
  'PSlvNMs': 'flat chest press', // Weighted Push-up
  'WbNq5Xu': 'flat chest press', // Machine Chest Press
  'trqKQv2': 'flat chest press', // Smith Bench Press
  'JsKq9so': 'flat chest press', // Barbell Wide Bench Press
  'knee-push-up': 'flat chest press', // Knee Push-up
  'wall-push-up': 'flat chest press', // Wall Push-up
  'rNG2pus': 'flat chest press', // Ring Push-Up
  'single-arm-dumbbell-bench-press': 'flat chest press', // Single-Arm Dumbbell Bench Press
  '3TZduzM': 'incline chest press', // Barbell Incline Bench Press
  'ns0SIbU': 'incline chest press', // Dumbbell Incline Bench Press
  'incline-dumbbell-hammer-press': 'incline chest press', // Incline Dumbbell Hammer Press
  'smith-incline-bench-press': 'incline chest press', // Smith Incline Bench Press
  'incline-chest-press-machine': 'incline chest press', // Incline Chest Press Machine
  'GrO65fd': 'decline chest press', // Barbell Decline Bench Press
  'hl8DUh8': 'decline chest press', // Barbell Decline Wide-grip Press
  'DwhEmmE': 'decline chest press', // Dumbbell Decline Bench Press
  'decline-chest-press-machine': 'decline chest press', // Decline Chest Press Machine
  'yz9nUhF': 'chest fly', // Dumbbell Fly
  '0CXGHya': 'chest fly', // Cable Crossover
  'xXm4nYq': 'chest fly', // Dumbbell Decline Fly
  'tBWXbIT': 'chest fly', // Cable Incline Fly
  'pec-deck': 'chest fly', // Pec Deck
  'rNG3fly': 'chest fly', // Ring Chest Fly
  'band-chest-fly': 'chest fly', // Band Chest Fly
  'flat-bench-cable-fly': 'chest fly', // Flat Bench Cable Fly
  'incline-dumbbell-fly': 'chest fly', // Incline Dumbbell Fly
  'eZyBC3j': 'horizontal row', // Barbell Bent Over Row
  'BJ0Hz5L': 'horizontal row', // Dumbbell Bent Over Row
  'r0z6xzQ': 'horizontal row', // Barbell Pendlay Row
  'fUBheHs': 'horizontal row', // Cable Seated Row
  '7vG5o25': 'horizontal row', // Dumbbell Incline Row
  '7I6LNUG': 'horizontal row', // Machine Seated Row
  'aaXr7ld': 'horizontal row', // T-Bar Row
  'one-arm-dumbbell-row': 'horizontal row', // One-Arm Dumbbell Row
  'single-arm-cable-row': 'horizontal row', // Single-Arm Cable Row
  'meadows-row': 'horizontal row', // Meadows Row
  'banded-row': 'horizontal row', // Banded Row
  'kettlebell-single-arm-row': 'horizontal row', // Kettlebell Single-Arm Row
  'rNG7row': 'horizontal row', // Ring Inverted Row
  'incline-row': 'horizontal row', // Incline Row
  'weighted-inverted-row': 'horizontal row', // Weighted Inverted Row
  'RVwzP10': 'vertical pull', // Cable Pulldown
  'lBDjFxJ': 'vertical pull', // Pull-up
  'T2mxWqc': 'vertical pull', // Chin-up
  'Gk1r408': 'vertical pull', // Weighted Chin-up
  'kiJ4Z2K': 'vertical pull', // Assisted Pull-up
  '7OeHptV': 'vertical pull', // Assisted Standing Chin-up
  'HMzLjXx': 'vertical pull', // Weighted Pull-up
  'close-grip-lat-pulldown': 'vertical pull', // Close-Grip Lat Pulldown
  'wide-grip-lat-pulldown': 'vertical pull', // Wide-Grip Lat Pulldown
  'neutral-grip-pull-up': 'vertical pull', // Neutral-Grip Pull-up
  'banded-lat-pulldown': 'vertical pull', // Banded Lat Pulldown
  'rNG5pul': 'vertical pull', // Ring Pull-Up
  'rNG6chi': 'vertical pull', // Ring Chin-Up
  'reverse-grip-lat-pulldown': 'vertical pull', // Reverse-Grip Lat Pulldown
  'Kyd9Rz5': 'overhead press', // Barbell Standing Wide Military Press
  'A6wtbuL': 'overhead press', // Dumbbell Standing Overhead Press
  'Xy4jlWA': 'overhead press', // Dumbbell Arnold Press
  '67n3r98': 'overhead press', // Lever Shoulder Press
  '3d7wHyd': 'overhead press', // Seated Dumbbell Shoulder Press
  '903mzG8': 'overhead press', // Smith Shoulder Press
  'kTbSH9h': 'overhead press', // Barbell Seated Overhead Press
  'kettlebell-overhead-press': 'overhead press', // Kettlebell Overhead Press
  'single-arm-dumbbell-shoulder-press': 'overhead press', // Single-Arm Dumbbell Shoulder Press
  'DsgkuIt': 'lateral raise', // Dumbbell Lateral Raise
  'goJ6ezq': 'lateral raise', // Cable Lateral Raise
  'machine-lateral-raise': 'lateral raise', // Machine Lateral Raise
  'v1qBec9': 'rear fly', // Dumbbell Rear Lateral Raise
  'myfUsKf': 'rear fly', // Machine Reverse Fly
  'aqvSOQE': 'rear fly', // Cable Reverse Fly
  'cable-bent-over-rear-delt-raise': 'rear fly', // Cable Bent-over Rear Delt Raise
  'band-reverse-fly': 'rear fly', // Band Reverse Fly
  'lying-rear-lateral-raise': 'rear fly', // Lying Rear Lateral Raise
  '3eGE2JC': 'front raise', // Dumbbell Front Raise
  'e4aFmFY': 'front raise', // Plate Front Raise
  'u2X71Np': 'front raise', // Cable Front Raise
  'NJzBsGJ': 'shrug', // Dumbbell Shrug
  'dG7tG5y': 'shrug', // Barbell Shrug
  'Eg98Ft9': 'shrug', // Cable Shrug
  'OUQ0ZyW': 'shrug', // Smith Shrug
  'kettlebell-shrug': 'shrug', // Kettlebell Shrug
  'upright-row': 'upright row', // Upright Row
  'smith-upright-row': 'upright row', // Smith Upright Row
  'cable-upright-row': 'upright row', // Cable Upright Row
  'dumbbell-upright-row': 'upright row', // Dumbbell Upright Row
  'band-upright-row': 'upright row', // Band Upright Row
  'face-pull': 'face pull', // Face Pull
  'banded-face-pull': 'face pull', // Banded Face Pull
  'rNG8fac': 'face pull', // Ring Face Pull
  'zG0zs85': 'bilateral squat', // Barbell Front Squat
  'W9pFVv1': 'bilateral squat', // Barbell Bench Squat
  '6YUfHPL': 'bilateral squat', // Bodyweight Squat
  'belt-squat': 'bilateral squat', // Belt Squat
  'landmine-squat': 'bilateral squat', // Landmine Squat
  'heel-elevated-goblet-squat': 'bilateral squat', // Heel-Elevated Goblet Squat
  'banded-squat': 'bilateral squat', // Banded Squat
  'mnzcrIB': 'bilateral squat', // Dumbbell Bench Squat
  'NNoHCEA': 'bilateral squat', // Smith Full Squat
  'ZuPXtCK': 'bilateral squat', // Smith Hack Squat
  '5VCj6iH': 'bilateral squat', // Barbell Hack Squat
  'kettlebell-goblet-squat': 'bilateral squat', // Kettlebell Goblet Squat
  'kettlebell-front-squat': 'bilateral squat', // Kettlebell Front Squat
  'assisted-squat': 'bilateral squat', // Assisted Squat
  'dumbbell-squat': 'bilateral squat', // Dumbbell Squat
  'hack-squat-machine': 'bilateral squat', // Hack Squat
  'qx4fgX7': 'split squat', // Dumbbell Single Leg Split Squat
  'wWFspEi': 'split squat', // Smith Single Leg Split Squat
  'gGNQmVt': 'split squat', // Barbell Single Leg Split Squat
  '9E25EOx': 'split squat', // Split Squats
  'front-foot-elevated-split-squat': 'split squat', // Front-Foot Elevated Split Squat
  'smith-machine-bulgarian-split-squat': 'split squat', // Smith Machine Bulgarian Split Squat
  'bulgarian-split-squat': 'split squat', // Bulgarian Split Squat
  'smith-machine-reverse-lunge': 'reverse lunge', // Smith Machine Reverse Lunge
  'reverse-lunge': 'reverse lunge', // Reverse Lunge
  'deficit-reverse-lunge': 'reverse lunge', // Deficit Reverse Lunge
  'kettlebell-reverse-lunge': 'reverse lunge', // Kettlebell Reverse Lunge
  'barbell-reverse-lunge': 'reverse lunge', // Barbell Reverse Lunge
  'W31mMjd': 'lateral lunge', // Lateral Lunge
  'dumbbell-lateral-lunge': 'lateral lunge', // Dumbbell Lateral Lunge
  'gFyFj9z': 'step up', // Dumbbell Step-up
  'barbell-step-up': 'step up', // Barbell Step-up
  'CqhoytW': 'hip thrust', // Smith Hip Thrust
  'hip-thrust': 'hip thrust', // Hip Thrust
  'dumbbell-hip-thrust': 'hip thrust', // Dumbbell Hip Thrust
  'banded-hip-thrust': 'hip thrust', // Banded Hip Thrust
  'qKBpF7I': 'glute bridge', // Barbell Glute Bridge
  'glute-bridge': 'glute bridge', // Glute Bridge
  'single-leg-glute-bridge': 'glute bridge', // Single-Leg Glute Bridge
  'dumbbell-glute-bridge': 'glute bridge', // Dumbbell Glute Bridge
  'banded-glute-bridge': 'glute bridge', // Banded Glute Bridge
  'KgI0tqW': 'sumo deadlift', // Barbell Sumo Deadlift
  'dumbbell-sumo-deadlift': 'sumo deadlift', // Dumbbell Sumo Deadlift
  'kettlebell-sumo-deadlift': 'sumo deadlift', // Kettlebell Sumo Deadlift
  'wQ2c4XD': 'hip hinge', // Barbell Romanian Deadlift
  'UfePqpx': 'hip hinge', // Smith Romanian Deadlift
  'nUwVh7b': 'hip hinge', // Dumbbell Romanian Deadlift
  'kettlebell-romanian-deadlift': 'hip hinge', // Kettlebell Romanian Deadlift
  'single-leg-romanian-deadlift': 'hip hinge', // Single-Leg Romanian Deadlift
  'landmine-romanian-deadlift': 'hip hinge', // Landmine Romanian Deadlift
  'bodyweight-romanian-deadlift': 'hip hinge', // Bodyweight Romanian Deadlift
  'barbell-stiff-leg-deadlift': 'hip hinge', // Barbell Stiff-Leg Deadlift
  'dumbbell-stiff-leg-deadlift': 'hip hinge', // Dumbbell Stiff-Leg Deadlift
  'standing-single-leg-curl': 'knee flexion', // Machine Standing Single-Leg Curl
  'cable-standing-leg-curl': 'knee flexion', // Cable Standing Leg Curl
  'hamstring-back-extension-45': 'hip hinge', // 45-Degree Hamstring Back Extension
  'glute-ham-raise': 'knee flexion', // Glute-Ham Raise
  'dumbbell-good-morning': 'hip hinge', // Dumbbell Good Morning
  'seated-single-leg-curl': 'knee flexion', // Seated Single-Leg Curl
  'XlZ4lAC': 'hip hinge', // Barbell Good Morning
  '1bQkKZK': 'hip hinge', // Smith Good Morning
  'nordic-curl': 'knee flexion', // Nordic Curl
  'banded-nordic-curl': 'knee flexion', // Banded Nordic Curl
  'FkBIE6a': 'knee flexion', // Dumbbell Lying Leg Curl
  'C5jncD2': 'knee flexion', // Lying Leg Curl
  'seated-leg-curl': 'knee flexion', // Seated Leg Curl
  'stability-ball-hamstring-curl': 'knee flexion', // Stability Ball Hamstring Curl
  'rNGaham': 'knee flexion', // Ring Hamstring Curl
  '8ozhUIZ': 'calf raise', // Barbell Standing Calf Raise
  'ktsFQAZ': 'calf raise', // Barbell Seated Calf Raise
  'IeDEXTe': 'calf raise', // Leg Press Calf Raise
  'LmaFNZS': 'calf raise', // Weighted Donkey Calf Raise
  'ykUOVze': 'calf raise', // Lever Standing Calf Raise
  'bJYHBIN': 'calf raise', // Bodyweight Standing Calf Raise
  '6HiHHe0': 'calf raise', // Barbell Standing Rocking Leg Calf Raise
  'VW88JNd': 'calf raise', // Dumbbell Seated One Leg Calf Raise
  'ywaNfuh': 'calf raise', // Smith Calf Raise
  'u5ESqzH': 'calf raise', // Donkey Calf Raise
  '1kB3Wmk': 'calf raise', // Dumbbell Single Leg Calf Raise
  '0jp9Rlz': 'calf raise', // One Leg Floor Calf Raise
  'band-calf-raise': 'calf raise', // Band Calf Raise
  '25GPyDY': 'biceps curl', // Barbell Curl
  'G08RZcQ': 'biceps curl', // Cable Curl
  '4dUn2iv': 'biceps curl', // Barbell Standing Close Grip Curl
  'incline-dumbbell-curl': 'biceps curl', // Incline Dumbbell Curl
  'rNG9cur': 'biceps curl', // Ring Biceps Curl
  'seated-dumbbell-curl': 'biceps curl', // Seated Dumbbell Curl
  'single-arm-cable-curl': 'biceps curl', // Single-Arm Cable Curl
  'wide-grip-barbell-curl': 'biceps curl', // Wide-Grip Barbell Curl
  'machine-biceps-curl': 'biceps curl', // Machine Biceps Curl
  'band-biceps-curl': 'biceps curl', // Band Biceps Curl
  'slDvUAU': 'hammer curl', // Dumbbell Hammer Curl
  'HPlPoQA': 'hammer curl', // Cable Hammer Curl (With Rope)
  'cross-body-hammer-curl': 'hammer curl', // Cross-Body Hammer Curl
  'incline-hammer-curl': 'hammer curl', // Incline Hammer Curl
  'qOgPVf6': 'preacher curl', // Barbell Preacher Curl
  'fy7Tgy4': 'preacher curl', // Dumbbell Alternate Hammer Preacher Curl
  'NlfIbzq': 'preacher curl', // Dumbbell Alternate Preacher Curl
  'cable-preacher-curl': 'preacher curl', // Cable Preacher Curl
  'dumbbell-preacher-curl': 'preacher curl', // Dumbbell Preacher Curl
  '2IxROQ1': 'elbow extension overhead', // Cable Overhead Triceps Extension (Rope Attachment)
  'kettlebell-overhead-tricep-extension': 'elbow extension overhead', // Kettlebell Overhead Triceps Extension
  'barbell-seated-overhead-triceps-extension': 'elbow extension overhead', // Barbell Seated Overhead Triceps Extension
  '3ZflifB': 'pushdown', // Cable Pushdown
  'rope-tricep-pushdown': 'pushdown', // Rope Tricep Pushdown
  'single-arm-cable-pushdown': 'pushdown', // Single-Arm Cable Pushdown
  'reverse-grip-triceps-pushdown': 'pushdown', // Reverse-Grip Triceps Pushdown
  'v-bar-pushdown': 'pushdown', // V-Bar Triceps Pushdown
  'X6C6i5Y': 'triceps dip', // Triceps Dip
  'RrLske5': 'triceps dip', // Bench Dip (Knees Bent)
  'MU9HnE7': 'triceps dip', // Weighted Bench Dip
  'bZq4bwK': 'triceps dip', // Weighted Tricep Dips
  'chair-dip': 'triceps dip', // Chair Dip
  'VBAWRPG': 'plank', // Weighted Front Plank
  'bear-plank': 'plank', // Bear Plank
  'plank-hold': 'plank', // Plank
  'pallof-press': 'anti-rotation press', // Pallof Press
  'half-kneeling-pallof-press': 'anti-rotation press', // Half-Kneeling Pallof Press
  'banded-pallof-press': 'anti-rotation press', // Banded Pallof Press
  'XVDdcoj': 'russian twist', // Russian Twist
  'fZFZ704': 'russian twist', // Weighted Russian Twist
  'kettlebell-russian-twist': 'russian twist', // Kettlebell Russian Twist
  'QOA0FD0': 'leg raise', // Hanging Leg Raise
  'uWpxD4v': 'leg raise', // Hanging Knee Raise
  'captains-chair-knee-raise': 'leg raise', // Captain\'s Chair Knee Raise
  'lying-leg-raise': 'leg raise', // Lying Leg Raise
  'bench-leg-raise': 'leg raise', // Bench Leg Raise
  'cycling': 'cycling', // Stationary Bike
  'assault-bike': 'cycling', // Air Bike
  'outdoor-cycling': 'cycling', // Outdoor Cycling
  'running': 'running', // Treadmill Run
  'outdoor-run': 'running', // Outdoor Run
  'walking': 'walking', // Treadmill Walk
  'treadmill-incline-walk': 'walking', // Treadmill Incline Walk
  'outdoor-walk': 'walking', // Walk
};
