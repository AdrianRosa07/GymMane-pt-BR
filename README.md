# Repforja

<img src="assets/img/repforja-icon.png" alt="Ícone do Repforja" width="112" height="112">

Diário de treinos e nutrição em português do Brasil, com registro offline.
Inclui pratos como arroz com feijão, tapioca com queijo minas e cuscuz de milho,
com registro em medidas caseiras.

Repforja por [Adrian Rosa](https://github.com/AdrianRosa07).

Durante um treino, abra **Trocar exercício → Exercícios equivalentes** para ver opções com o mesmo movimento e músculo principal, de acordo com o equipamento do local. As séries já concluídas continuam no histórico. A ficha de cada exercício também mostra equivalentes quando há opções.

Em **Progresso → Mapa muscular → Fadiga acumulada**, toque no resumo para abrir a recuperação do grupo mais exigido. O cálculo usa as séries de trabalho dos últimos oito dias, o esforço registrado e o tempo desde cada treino.

Em **Hoje → Esta semana → Metas**, confira o volume dos três músculos mais treinados e ajuste o alvo de cada um e a margem da faixa semanal. Na ficha do exercício, a sugestão de carga explica a decisão e mostra o RPE ou RIR registrado. Em **Rotinas**, o modelo **ABC para iniciantes** usa equivalentes do local quando disponíveis. O histórico mostra ritmo de corrida em min/km e velocidade de bike em km/h.

Em **Nutrição**, toque no ícone de código de barras ao lado da busca. Também dá para escanear ao adicionar um alimento a uma refeição. A câmera do Android ou iOS lê o código no aparelho. O app pede permissão de câmera ao abrir o leitor. Se preferir, digite os números da embalagem para usar a mesma consulta. Se o código estiver salvo, o formulário usa o alimento local. Para consultar um código novo, confirme o envio apenas do código e da identificação do aplicativo à [Open Food Facts](https://br.openfoodfacts.org/). Compare a porção e os valores com a embalagem antes de salvar. Sem internet, sem resultado ou se você recusar a consulta, preencha o formulário manualmente. O código salvo fica disponível offline na próxima leitura.

As funções de treino e nutrição continuam funcionando offline e sem conta, anúncios ou analytics. O Android declara `INTERNET` para a consulta voluntária, que só ocorre com sua confirmação e não executa em segundo plano. Os dados nutricionais consultados vêm da Open Food Facts, sob [ODbL](https://opendatacommons.org/licenses/odbl/1-0/). Consulte os [créditos](CREDITS.md#consulta-de-código-de-barras) para detalhes.

Para migrar seus dados, abra **Configurações → Dados e cópia de segurança → Trocar de aparelho**. O guia orienta a exportação e a importação do ZIP e mostra a quantidade de treinos e fichas restaurados.

## Instalar no Android

1. No celular, abra a [última versão](https://github.com/AdrianRosa07/Repforja/releases/latest) e baixe **Repforja.apk**. Na versão 2.5.6, o arquivo se chama **GymMane-pt-BR.apk**.
2. Abra o arquivo baixado. Se o Android pedir, autorize a instalação pelo app que abriu o arquivo.
3. Abra o Repforja. O app requer Android 7.0 ou superior.

### Receber atualizações pelo GitHub no celular

1. Instale o [Obtainium para Android](https://obtainium.imranr.dev/).
2. No celular, abra [Adicionar Repforja ao Obtainium](https://apps.obtainium.imranr.dev/redirect?r=obtainium://app/%7B%22id%22%3A%22io.github.adrianrosa07.gymmane.ptbr%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2FAdrianRosa07%2FRepforja%22%2C%22author%22%3A%22AdrianRosa07%22%2C%22name%22%3A%22Repforja%22%7D) e confirme. Você também pode colar a URL deste repositório em **Adicionar aplicativo**.
3. Permita as notificações do Obtainium. Quando aparecer uma versão nova, toque em **Atualizar** e confirme a instalação se o Android pedir. O Obtainium acompanha as versões mesmo com o Repforja fechado.

Quem prefere baixar pelo navegador pode usar sempre o link de download acima. Quem vem da edição 2.5.0 precisa fazer a migração abaixo uma vez.

### Migrar para o GymMane PT-BR 2.5.1

A edição 2.5.1 tem um identificador Android próprio e aparece no celular como **GymMane PT-BR**. Ela pode ficar instalada ao lado do **GymMane** original ou do APK PT-BR 2.5.0. Para transferir o histórico uma vez:

1. No app antigo, abra **Configurações → Dados e cópia de segurança → Exportar backup**. Na versão 2.5.0, o botão diz **Exportar backup (JSON)**, mas gera um arquivo `.zip`. Salve-o em uma pasta que você consiga abrir pelo seletor de arquivos.
2. Instale o APK 2.5.1 e abra **GymMane PT-BR**. Em **Configurações → Dados e cópia de segurança → Importar backup**, selecione o ZIP. A importação substitui o conteúdo da nova instalação. Faça isso antes de registrar treinos nela.
3. Confira no histórico o último treino, as cargas e as repetições. Confira também suas fichas e refeições. Guarde o ZIP e mantenha o app antigo instalado até terminar a conferência.
4. Se usava backup automático, escolha a pasta e a frequência de novo no GymMane PT-BR. O Android concede acesso à pasta separadamente para cada instalação.

Nas próximas versões desta edição, abra o APK mais recente e toque em **Atualizar**. Se o Android recusar a atualização, preserve a instalação e o histórico enquanto confere a origem e a versão do arquivo.

## Licença

Copyright (C) 2026 InlitX

Copyright (C) 2026 Adrian Rosa (modificações)

Baseado no [GymMane de InlitX](https://github.com/InlitX/GymMane), modificado em 29 de novembro de 2026 na edição brasileira que passou a se chamar Repforja.
O código está disponível sob a [GPL-3.0](LICENSE) e os [termos adicionais de atribuição](ADDITIONAL_TERMS.md).
As fontes dos dados nutricionais estão nos [créditos](CREDITS.md).

## Compilar

Use Flutter 3.41.9 e o SDK do Android. Para desenvolvimento, execute `flutter pub get` e `flutter build apk --debug`.

Para gerar a versão de distribuição, configure `GYMMANE_SIGNING_PROPERTIES` com o caminho do arquivo privado de assinatura ou use `android/key.properties`. Ele contém `storeFile` (caminho absoluto do keystore), `storePassword`, `keyAlias` e `keyPassword`. Mantenha uma cópia de recuperação dos arquivos em armazenamento seguro fora do computador. O Repforja mantém o identificador Android e a assinatura de produção desta edição para instalar atualizações por cima do APK existente e preservar o histórico. O projeto verifica o certificado de produção para o pacote `io.github.adrianrosa07.gymmane.ptbr`. Aumente o número após o `+` em `pubspec.yaml` a cada atualização.

```sh
flutter pub get
flutter build apk --release
```

O APK gerado fica em `build/app/outputs/flutter-apk/app-release.apk`.

### Publicar uma atualização Android

Envie para `main` uma nova versão de `pubspec.yaml`, por exemplo, de `2.5.1+18` para `2.5.2+19`. O GitHub Actions compara a versão com a última publicação, roda os testes e compila o APK. Ele confere o identificador, o código de versão e a assinatura antes de disponibilizar o arquivo `Repforja.apk` em **Releases**. A página da última versão e a fonte cadastrada no Obtainium continuam as mesmas.

A assinatura no GitHub usa o ambiente `android-production` e os segredos `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS` e `KEY_PASSWORD`. Uma publicação que falhar pode ser executada novamente na aba **Actions**.

<details>
<summary>Documentação do projeto original em inglês</summary>

<div align="center">

<img src="docs/screenshots/banner-en.png" alt="GymMane — Lift. Log it. Grow." width="860" />

<br/>

<img src="docs/screenshots/icon.png" width="94" alt="GymMane" />

# GymMane

A free, offline gym log for Android.<br/>
Tap the muscles you want to train, log your sets and watch your numbers go up.

<br/>

<p>
  <img alt="Android 7.0+" src="https://img.shields.io/badge/Android-7.0%2B-3DDC84?style=flat&logo=android&logoColor=white" />
  <img alt="License GPLv3" src="https://img.shields.io/badge/Code-GPLv3-C2410C?style=flat&logo=gnu&logoColor=white" />
  <img alt="Art CC BY-SA 4.0" src="https://img.shields.io/badge/Art-CC%20BY--SA%204.0-8A6B41?style=flat&logo=creativecommons&logoColor=white" />
  <a href="https://github.com/InlitX/GymMane/stargazers"><img alt="Stars" src="https://img.shields.io/github/stars/InlitX/GymMane?style=flat&color=D9A184&labelColor=181717&logo=github" /></a>
  <a href="https://github.com/InlitX/GymMane/releases"><img alt="Downloads" src="https://img.shields.io/github/downloads/InlitX/GymMane/total?style=flat&color=D9A184&labelColor=181717&logo=github&label=downloads" /></a>
</p>

<p>
  <a href="https://trendshift.io/repositories/107197?utm_source=repository-badge&amp;utm_medium=badge&amp;utm_campaign=badge-repository-107197" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/repositories/107197" alt="InlitX%2FGymMane | Trendshift" width="250" height="55"/></a>
  <br/>
</p>

<a href="https://f-droid.org/packages/com.gymmane.app/"><img alt="Get it on F-Droid" src="docs/badges/get-it-on-fdroid.png" height="60" /></a>
&nbsp;
<a href="https://apt.izzysoft.de/fdroid/index/apk/com.gymmane.app?repo=main"><img alt="Get it on IzzyOnDroid" src="docs/badges/get-it-on-izzyondroid.png" height="60" /></a>
&nbsp;
<a href="https://www.openapk.net/gymmane/com.gymmane.app/"><img alt="Get it on OpenAPK" src="docs/badges/get-it-on-openapk.png" height="60" /></a>
&nbsp;
<a href="https://github.com/InlitX/GymMane/releases"><img alt="Get it on GitHub" src="docs/badges/get-it-on-github.png" height="60" /></a>
&nbsp;
<a href="https://apps.obtainium.imranr.dev/redirect?r=obtainium://app/%7B%22id%22%3A%22com.gymmane.app%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2FInlitX%2FGymMane%22%2C%22author%22%3A%22InlitX%22%2C%22name%22%3A%22GymMane%22%2C%22preferredApkIndex%22%3A0%2C%22additionalSettings%22%3A%22%7B%5C%22includePrereleases%5C%22%3Afalse%2C%5C%22fallbackToOlderReleases%5C%22%3Atrue%2C%5C%22filterReleaseTitlesByRegEx%5C%22%3A%5C%22%5C%22%2C%5C%22filterReleaseNotesByRegEx%5C%22%3A%5C%22%5C%22%2C%5C%22verifyLatestTag%5C%22%3Afalse%2C%5C%22dontSortReleasesList%5C%22%3Afalse%2C%5C%22useLatestAssetDateAsReleaseDate%5C%22%3Afalse%2C%5C%22trackOnly%5C%22%3Afalse%2C%5C%22versionExtractionRegEx%5C%22%3A%5C%22%5C%22%2C%5C%22matchGroupToUse%5C%22%3A%5C%22%5C%22%2C%5C%22versionDetection%5C%22%3Atrue%2C%5C%22releaseDateAsVersion%5C%22%3Afalse%2C%5C%22useVersionCodeAsOSVersion%5C%22%3Afalse%2C%5C%22apkFilterRegEx%5C%22%3A%5C%22%5C%22%2C%5C%22invertAPKFilter%5C%22%3Afalse%2C%5C%22autoApkFilterByArch%5C%22%3Atrue%2C%5C%22appName%5C%22%3A%5C%22%5C%22%2C%5C%22shizukuPretendToBeGooglePlay%5C%22%3Afalse%2C%5C%22allowInsecure%5C%22%3Afalse%2C%5C%22exemptFromBackgroundUpdates%5C%22%3Afalse%2C%5C%22skipUpdateNotifications%5C%22%3Afalse%2C%5C%22about%5C%22%3A%5C%22GymMane%20is%20an%20open%20source%20gym%20log%20for%20Android.%20Pick%20your%20muscles%20on%20a%20body%20map%2C%20log%20your%20sets%2C%20and%20watch%20your%20numbers%20grow.%20No%20accounts%2C%20no%20ads%2C%20no%20tracking%2C%20no%20internet%20permission.%5C%22%7D%22%2C%22overrideSource%22%3Anull%7D"><img alt="Get it on Obtainium" src="docs/badges/get-it-on-obtainium.png" height="60" /></a>

<sub><b>English</b> · <a href="docs/readme/README.es.md">Español</a> · <a href="docs/readme/README.it.md">Italiano</a> · <a href="docs/readme/README.zh.md">简体中文</a></sub>

<br/>
<br/>

<img src="docs/screenshots/store/en/01-hero.jpg" width="196" alt="Lift. Log it. Grow." />
<img src="docs/screenshots/store/en/02-train.jpg" width="196" alt="Tap the muscle, get the session" />
<img src="docs/screenshots/store/en/03-rest.jpg" width="196" alt="Tick the set, rest rings itself" />
<img src="docs/screenshots/store/en/04-progress.jpg" width="196" alt="Progress from your own sets" />

<img src="docs/screenshots/store/en/05-library.jpg" width="196" alt="500+ exercises with animations" />
<img src="docs/screenshots/store/en/10-nutrition.jpg" width="196" alt="What you eat, at a glance" />
<img src="docs/screenshots/store/en/06-privacy.jpg" width="196" alt="No account. No internet. No smoke." />

<details>
<summary><sub><b>Plain screenshots</b>, every screen straight off the phone</sub></summary>
<br/>

<img src="docs/screenshots/mock/01-home.png" width="215" alt="Today" />
<img src="docs/screenshots/mock/03-train.png" width="215" alt="Body map" />
<img src="docs/screenshots/mock/04-session.png" width="215" alt="Live session" />
<img src="docs/screenshots/mock/02-progress.png" width="215" alt="Progress" />

<sub><b>Today</b> &nbsp;·&nbsp; <b>Body map</b> &nbsp;·&nbsp; <b>Live session</b> &nbsp;·&nbsp; <b>Progress</b></sub>

<br/>
<br/>

<img src="docs/screenshots/mock/05-history.png" width="215" alt="History" />
<img src="docs/screenshots/mock/06-library.png" width="215" alt="Library" />
<img src="docs/screenshots/mock/07-routines.png" width="215" alt="Routines" />
<img src="docs/screenshots/mock/08-settings.png" width="215" alt="Settings" />

<img src="docs/screenshots/mock/09-notes.png" width="215" alt="Journal" />
<img src="docs/screenshots/mock/10-places.png" width="215" alt="Places" />
<img src="docs/screenshots/mock/11-body.png" width="215" alt="Muscle timeline" />
<img src="docs/screenshots/mock/12-profile.png" width="215" alt="Profile" />

<sub><b>History</b> &nbsp;·&nbsp; <b>Library</b> &nbsp;·&nbsp; <b>Routines</b> &nbsp;·&nbsp; <b>Settings</b></sub>

</details>

</div>

## What it does

<table>
<tr>
<td width="50%" valign="top">

### Training

- Tap the muscles on a **body map** and get a session
- Reps, weight and a **rest timer** with your own sound
- Warm-up, drop, failure, rest-pause and cluster sets, with RPE or RIR
- **Supersets** and **plates per side**
- **Routines**, weekly plans and rotations, with days off that keep your streak
- **Progression** per exercise, **deload weeks** and light sessions
- A **voice** that guides your rest (beta)

</td>
<td width="50%" valign="top">

### Progress

- Volume, streaks, weekly goal and **records** for every rep range
- **Strength curves** with estimated 1RM and strength per bodyweight
- An **activity heatmap** and a muscle map of what you trained
- **Your month, recapped**, as a story and a card to share
- **Progress photos** on a timeline
- Bodyweight, **ten body measurements**, steps, sleep and heart rate
- Levels, **medals** and a sticker to share your workout

</td>
</tr>
<tr>
<td width="50%" valign="top">

### Exercises and tools

- **500+ exercises** with animations and instructions
- Browse by muscle, equipment or level, or add **your own**
- Use **your own photo, GIF or video** for any exercise
- **Places**: tell it your kit and it only suggests what fits
- A **training journal** with photos and video
- Twelve **calculators**, five **widgets** and an **NFC sticker** that opens today's workout

</td>
<td width="50%" valign="top">

### Your data

- **CSV** export and a full **ZIP backup**
- Import from **Hevy**, **Strong**, **Lyfta**, **Liftosaur**, **JEFIT**, **StrongLifts**, **FitNotes** or **openGym**
- **Health Connect** in and out, and workouts to **Strava** as a `.fit` file
- No account, no ads, no analytics, no **internet permission**
- **22 languages**, light and dark, kg or lb
- Delete everything in one tap

</td>
</tr>
</table>

## Nutrition (beta)

Calories and macros against your goal, 500+ foods with photos, your own foods
and dishes, water, supplements with dose and stock, meal plans and meal prep.
**Ask any AI for a meal**, paste its answer and GymMane turns it into real
food, with nothing sent from the app. No scanner and no online database. Don't
need it? Turn it off in **Settings › Beta**.

Want to scan barcodes? [GymMane Scanner](https://github.com/KingMezzo/GymMane-Scanner)
is a separate community app (MIT) that looks the product up and sends it to
GymMane as a new food.

## Download

Get it from F-Droid, IzzyOnDroid, OpenAPK, Obtainium or the
[GitHub releases](https://github.com/InlitX/GymMane/releases/latest). Not sure
which APK? Take `arm64-v8a`.

| Platform | Status |
|---|---|
| Android 7.0+ | Supported |
| Web, self-hosted | Supported, see [SELFHOST.md](SELFHOST.md) |
| Wear OS 3+ | Beta, see [WEAR.md](WEAR.md) |
| iOS 15+ | In progress |

### Self-hosted

The full app also runs in the browser from your own server, laid out for big
screens, with your data in one folder on that machine:

```sh
curl -fsSLO https://raw.githubusercontent.com/InlitX/GymMane/main/compose.yaml
docker compose up -d
```

No Docker? There are one-line installers for Linux, macOS, Windows and
Proxmox VE, a template for Unraid and a compose file you can paste into
Synology, QNAP, TrueNAS, CasaOS or Portainer. Everything, including syncing
with the phone through Syncthing, is in [SELFHOST.md](SELFHOST.md).

## Privacy

GymMane doesn't have the internet permission, so your training never leaves
your phone. The permissions it asks for are for the rest timer, its
notification and the widgets.

## Contributing

Bug reports, ideas and pull requests are welcome. For anything big, open an
issue first. Want to translate? Edit your language's file and send a pull
request, [TRANSLATING.md](TRANSLATING.md) shows how.

```bash
git clone https://github.com/InlitX/GymMane.git
cd GymMane
flutter pub get
flutter build apk --release
```

## Support

GymMane is free and will stay that way. A star, a translation or a clear bug
report helps a lot. If you want to buy me a coffee:

<div align="center">


<table align="center">
  <tr>
    <td align="center" width="130"><img src="docs/crypto/bitcoin.svg" width="22" alt="Bitcoin" /><br/><sub><b>Bitcoin</b></sub></td>
    <td><code>bc1qm0r4pg8nknnjh3a7n2t63ckafhsz8jdd6qer29</code></td>
  </tr>
  <tr>
    <td align="center" width="130"><img src="docs/crypto/ethereum.svg" width="22" alt="Ethereum" /><br/><sub><b>Ethereum</b></sub></td>
    <td><code>0x34b7A5552132cBca150Ae29c1E632faA49430e1a</code></td>
  </tr>
  <tr>
    <td align="center" width="130"><img src="docs/crypto/solana.svg" width="22" alt="Solana" /><br/><sub><b>Solana</b></sub></td>
    <td><code>DC8dNEUNJhWdtBHBZAn4FTheVC3W4PtkGhbazvtk17Jo</code></td>
  </tr>
  <tr>
    <td align="center" width="130"><img src="docs/crypto/monero.svg" width="22" alt="Monero" /><br/><sub><b>Monero</b></sub></td>
    <td><code>44SECMEf3rfV228kpy3Gs48wLmLXnq231gAMG7ULYoCWBWLYLHdwYV7YFkhMk31DR5P7SRAyRPyhkYaehtgEoajASz7qubq</code></td>
  </tr>
</table>

</div>

## License

The code is [GPL-3.0](LICENSE), with one [additional term](ADDITIONAL_TERMS.md)
under its section 7(b): works based on GymMane must credit it as "Based on
GymMane by InlitX". The exercise art comes from
[Workout Guide](https://github.com/bryllim/workout-guide) by Bryl Lim and from
[Everkinetic](https://github.com/everkinetic/data), the drawings Workout Guide
builds on, and is
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). The fonts use
the SIL Open Font License. [CREDITS.md](CREDITS.md) has the details.

## Star history

<a href="https://www.star-history.com/?repos=inlitx%2Fgymmane&type=date&legend=top-left">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/chart?repos=inlitx/gymmane&type=date&theme=dark&legend=top-left" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/chart?repos=inlitx/gymmane&type=date&legend=top-left" />
   <img alt="Star History Chart" src="https://api.star-history.com/chart?repos=inlitx/gymmane&type=date&legend=top-left" />
 </picture>
</a>

</details>
