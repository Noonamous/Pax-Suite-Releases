# Pax downloads

[Website](https://pax-suite.pages.dev/) · [Windows setup](https://pax-suite.pages.dev/download/windows/) · [Mac setup](https://pax-suite.pages.dev/download/mac/) · [PaxCue source](https://github.com/Noonamous/PaxCue)

**Choose a version to download its ZIP.** Windows builds are unsigned previews. Mac builds are alphas, untested on a physical Mac. On a Mac, check **About This Mac**. An M-series chip means Apple silicon.

> **Manual Mac trials.** Pax Suite 0.2.0 alpha 3 requires macOS 15 or later. Try it on a spare Mac with sample data and outputs off. Use alpha 3 instead of Pax Suite 0.1.0 alpha 1. The older launcher can still show blocked files from its built-in or saved list. Skip those files.

> **PaxPlan alpha 5 requires macOS 15 or later.** Never run on a Mac. Tests on Windows simulated sleep for its 20-minute idle and eight-hour sign-out limits. Save edits before sleep. Records are unencrypted.

> **PaxPlan on Mac, alphas 1–3.** Use fictional data only. Your session can stay signed in after sleep. Don’t rely on closing the lid or the app window. **Sign out or quit PaxPlan (⌘Q) before leaving the Mac.**

| App | Win<br>x64 | Apple<br>silicon | Mac<br>Intel |
| --- | --- | --- | --- |
| Pax Suite | [0.1.0](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxsuite-v0.1.0-windows-preview.1/Pax-Suite-0.1.0-preview-win-x64-portable.zip) | [0.2.0](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxsuite-v0.2.0-macos-alpha.3/PaxSuite-0.2.0-alpha.3-macos-arm64.zip)<br>alpha 3 | [0.2.0](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxsuite-v0.2.0-macos-alpha.3/PaxSuite-0.2.0-alpha.3-macos-x64.zip)<br>alpha 3 |
| PaxPlan | [1.0.0](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-windows-preview.2/PaxPlan-1.0.0-preview.2-win-x64.zip)<br>preview 2 | [1.0.0](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-macos-alpha.5/PaxPlan-1.0.0-alpha.5-macos-arm64.zip)<br>alpha 5 | [1.0.0](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-macos-alpha.5/PaxPlan-1.0.0-alpha.5-macos-x64.zip)<br>alpha 5 |
| PaxCue | [0.2.2](https://github.com/Noonamous/PaxCue/releases/download/v0.2.2-preview/PaxCue-v0.2.2-Preview-win-x64.zip) | [0.2.2](https://github.com/Noonamous/PaxCue/releases/download/v0.2.2-macos-alpha.5/PaxCue-0.2.2-alpha.5-macOS15-Apple-silicon-UNSIGNED-UNTESTED.zip)<br>alpha 5 | [0.2.2](https://github.com/Noonamous/PaxCue/releases/download/v0.2.2-macos-alpha.5/PaxCue-0.2.2-alpha.5-macOS15-Intel-UNSIGNED-UNTESTED.zip)<br>alpha 5 |
| PaxLight | [0.3.0†](https://pax-suite.pages.dev/releases/paxlight/0.3.0-preview.1/PaxLight-0.3.0-preview.1-win-x64.zip)<br>[0.2.1](https://pax-suite.pages.dev/releases/paxlight/PaxLight-0.2.1-preview.1-win-x64.zip) | [0.2.1](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxlight-v0.2.1-preview.1-macos-alpha.1/PaxLight-0.2.1-preview.1-macos-alpha.1-arm64-trial.zip) | [0.2.1](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxlight-v0.2.1-preview.1-macos-alpha.1/PaxLight-0.2.1-preview.1-macos-alpha.1-x64-trial.zip) |
| PaxTrack | [0.1.0](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxtrack-v0.1.0-windows-preview.1/PaxTrack-0.1.0-preview-win-x64.zip) | [0.1.0](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxtrack-v0.1.0-macos-alpha.1/PaxTrack-0.1.0-alpha.1-macOS-arm64-trial.zip) | [0.1.0](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxtrack-v0.1.0-macos-alpha.1/PaxTrack-0.1.0-alpha.1-macOS-x64-trial.zip) |

> **Pax Suite has no Mac app to install yet.** It blocks PaxPlan 1.0.0 alphas 1 to 3, PaxCue 0.2.2 alpha 1, PaxLight 0.2.1 preview 1 and PaxTrack 0.1.0 alpha 1 because of known faults. PaxPlan alpha 5 and PaxCue alpha 5 are separate manual trials and are not offered in Pax Suite. The guides inside this app were written before those two were published and say that no corrected version exists.

† **PaxLight 0.3.0 on Windows can send real lighting commands.** Even after PaxLight stops sending sACN, fixtures may hold the last look. Check the lighting desk and the fixtures to confirm blackout. Use [0.2.1 for simulation only](https://pax-suite.pages.dev/releases/paxlight/PaxLight-0.2.1-preview.1-win-x64.zip). For experimental output, read the [isolated test precautions](https://pax-suite.pages.dev/download/paxlight/#output-limits) first. The Mac build is simulation only.

## Before you open a ZIP

Use a spare computer outside a service. Use fictional data, disconnect venue equipment and keep outputs off. Check the ZIP against its SHA-256 below and extract it to a fresh folder. Mac builds have no Developer ID signature or notarization. If a device blocks launch, stop and record the exact message. Keep security settings unchanged.

**Mac security.** The Apple silicon and Intel builds of PaxCue 0.2.2 alpha 1, PaxLight 0.2.1 preview 1 and PaxTrack 0.1.0 alpha 1 have incomplete app bundle seals. Gatekeeper may block launch or report a damaged app. Neither outcome has been observed on a Mac for these PaxLight or PaxTrack builds. If blocked, stop and keep security settings unchanged.

**PaxCue and PaxPlan alpha 5 require macOS 15 or later.** We recommend it for PaxTrack too. [Microsoft’s .NET 10 support list](https://github.com/dotnet/core/blob/main/release-notes/10.0/supported-os.md) starts at macOS 15, even where a ZIP or guide lists an earlier minimum.

- **Pax Suite**, the launcher, runs on Windows 11 x64 with the [.NET 10 Desktop Runtime for x64](https://dotnet.microsoft.com/en-us/download/dotnet/10.0). The Windows launcher manages PaxCue. Get the other apps separately here.<br>**Mac alpha 3** includes .NET 10.0.16 and uses ad hoc signatures. It has never run on a Mac. Gatekeeper will probably block launch. If it does, stop, leave security settings unchanged and record the message. Real installations, native menus and VoiceOver remain untested.
- **PaxPlan** needs current Edge or Chrome on either platform. On Windows, use Windows 10 or 11 x64. It was called **Pax** until Windows preview 2 and Mac alpha 2. To bring practice records from Windows preview 1, or to recover them there, [follow the Windows notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxplan-v1.0.0-windows-preview.2). Use only fictional data. Keep real records and payments out. PaxPlan source is private.
- **PaxCue** for Windows requires Windows 11 x64 with .NET 10 Desktop Runtime x64 and Windows PowerShell 5.1. Start with a fictional chart on one screen.<br>**Mac alpha 5 is manual practice only.** Never run on a Mac. Unplug speakers or turn them down before the first sound test. Leave outputs off and production devices disconnected. In a test on Windows with very few processor threads, a small stream stopped just after its first picture, every time. The cause is a fault in PaxCue, found after this version. Mac audio, camera, microphone, recording, display outputs and VoiceOver remain untested.<br>**Archived Mac alpha 1.** Do not play WAV or AVI clips in front of an audience. A WAV or an AVI with audio may start at full volume even when muted or turned down. Clips may stop repeating after the first repeat. If a playing AVI becomes unavailable, PaxCue may close. Windows tests found that the player did not receive the volume setting. Actual Mac audio output has not been tested.
- **PaxLight** needs .NET 10 Desktop Runtime x64 and WebView2 on Windows, or macOS 13+. Venue hardware is untested.
- **PaxTrack** includes its Windows runtime. We recommend macOS 15+ on a Mac. Start in Silent rehearsal. No songs are included.

## Release notes and checksums

- **Pax Suite**  [Windows notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxsuite-v0.1.0-windows-preview.1) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxsuite-v0.1.0-windows-preview.1/SHA256SUMS.txt) · [Mac notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxsuite-v0.2.0-macos-alpha.3) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxsuite-v0.2.0-macos-alpha.3/SHA256SUMS.txt)
- **PaxPlan**  [Windows notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxplan-v1.0.0-windows-preview.2) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-windows-preview.2/SHA256SUMS.txt) · [Mac notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxplan-v1.0.0-macos-alpha.5) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-macos-alpha.5/SHA256SUMS.txt)
- **PaxCue**  [Windows notes](https://github.com/Noonamous/PaxCue/releases/tag/v0.2.2-preview) · [SHA-256](https://github.com/Noonamous/PaxCue/releases/download/v0.2.2-preview/SHA256SUMS.txt) · [Mac notes](https://github.com/Noonamous/PaxCue/releases/tag/v0.2.2-macos-alpha.5) · [SHA-256](https://github.com/Noonamous/PaxCue/releases/download/v0.2.2-macos-alpha.5/SHA256SUMS.txt)
- **PaxLight**  [Rehearsal notes](https://pax-suite.pages.dev/releases/paxlight/release-notes.txt) · [SHA-256](https://pax-suite.pages.dev/releases/paxlight/SHA256SUMS.txt) · [Experimental notes](https://pax-suite.pages.dev/releases/paxlight/0.3.0-preview.1/release-notes.txt) · [SHA-256](https://pax-suite.pages.dev/releases/paxlight/0.3.0-preview.1/SHA256SUMS.txt) · [Mac notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxlight-v0.2.1-preview.1-macos-alpha.1) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxlight-v0.2.1-preview.1-macos-alpha.1/SHA256SUMS.txt)
- **PaxTrack**  [Windows notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxtrack-v0.1.0-windows-preview.1) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxtrack-v0.1.0-windows-preview.1/SHA256SUMS.txt) · [Mac notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxtrack-v0.1.0-macos-alpha.1) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxtrack-v0.1.0-macos-alpha.1/SHA256SUMS.txt)

**PaxLight engineering test only.** The [Apple silicon window test](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxlight-v0.3.0-macos-nativeproof.1-arm64) checks a native window and WebKit on macOS 15 or later. It has no lighting output. Choose the simulation in the table for rehearsal.

<details>
<summary>Earlier Pax Suite launcher and warning</summary>

Use alpha 3 instead of Pax Suite 0.1.0 alpha 1. The older launcher can still show blocked files from its built-in or saved list. Skip those files. These links are for reference only.

[Apple silicon](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxsuite-v0.1.0-macos-alpha.1/PaxSuite-0.1.0-alpha.1-macos-arm64-trial.zip) · [Intel](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxsuite-v0.1.0-macos-alpha.1/PaxSuite-0.1.0-alpha.1-macos-x64-trial.zip) · [Alpha 1 notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxsuite-v0.1.0-macos-alpha.1) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxsuite-v0.1.0-macos-alpha.1/SHA256SUMS.txt)

</details>

<details>
<summary>Earlier PaxCue downloads and audio warning</summary>

**Alpha 1 may start WAV or AVI audio at full volume even when muted.** Keep speakers disconnected. It opened on a virtual Apple M2 running macOS 15.7. Both archives have incomplete seals. Stop if Gatekeeper blocks launch.

[Apple silicon](https://github.com/Noonamous/PaxCue/releases/download/v0.2.2-macos-alpha.1/PaxCue-0.2.2-alpha.1-macOS14-Apple-silicon-UNSIGNED-UNTESTED.zip) · [Intel](https://github.com/Noonamous/PaxCue/releases/download/v0.2.2-macos-alpha.1/PaxCue-0.2.2-alpha.1-macOS14-Intel-UNSIGNED-UNTESTED.zip) · [Alpha 1 notes](https://github.com/Noonamous/PaxCue/releases/tag/v0.2.2-macos-alpha.1) · [SHA-256](https://github.com/Noonamous/PaxCue/releases/download/v0.2.2-macos-alpha.1/SHA256SUMS.txt)

</details>

<details>
<summary>Earlier PaxPlan downloads and safety warning</summary>

Manual archives only. Alphas 1–3 can leave you signed in after sleep. Quit or sign out before leaving. Use fictional records only. If blocked, stop and leave security settings unchanged. Ignore the outdated opening instructions in the alpha 2 guide.

- **PaxPlan alpha 3** [Apple silicon](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-macos-alpha.3/PaxPlan-1.0.0-alpha.3-macos-arm64.zip) · [Intel](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-macos-alpha.3/PaxPlan-1.0.0-alpha.3-macos-x64.zip) · [Notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxplan-v1.0.0-macos-alpha.3) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-macos-alpha.3/SHA256SUMS.txt)
- **PaxPlan alpha 2** [Apple silicon](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-macos-alpha.2/PaxPlan-1.0.0-alpha.2-macos-arm64.zip) · [Intel](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-macos-alpha.2/PaxPlan-1.0.0-alpha.2-macos-x64.zip) · [Notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/paxplan-v1.0.0-macos-alpha.2) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/paxplan-v1.0.0-macos-alpha.2/SHA256SUMS.txt)
- **Pax alpha 1** [Apple silicon](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/pax-v1.0.0-macos-alpha.1/Pax-1.0.0-alpha.1-macos-arm64-trial.zip) · [Intel](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/pax-v1.0.0-macos-alpha.1/Pax-1.0.0-alpha.1-macos-x64-trial.zip) · [Notes](https://github.com/Noonamous/Pax-Suite-Releases/releases/tag/pax-v1.0.0-macos-alpha.1) · [SHA-256](https://github.com/Noonamous/Pax-Suite-Releases/releases/download/pax-v1.0.0-macos-alpha.1/SHA256SUMS.txt)

</details>

[All release assets](https://github.com/Noonamous/Pax-Suite-Releases/releases) · [PaxCue releases](https://github.com/Noonamous/PaxCue/releases) · [Release manifest](https://pax-suite.pages.dev/releases/manifest-v1.json)

This repository contains only this index and downloadable releases. The source archives GitHub generates here contain the README. Application packages include their own licenses and third-party notices. For PaxLight source, use the [Windows release page](https://pax-suite.pages.dev/download/paxlight/#source).
