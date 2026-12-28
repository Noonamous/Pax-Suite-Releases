# PaxCue Mac alpha visual session

This scratch branch opens one file that is already public, [PaxCue 0.2.2 alpha 1 for Apple silicon](https://github.com/Noonamous/PaxCue/releases/tag/v0.2.2-macos-alpha.1), so a person can look at it on a hosted Mac. It is not a release or a test result, and it changes nothing on `main`.

[`codemagic.yaml`](../codemagic.yaml) has one workflow, `paxcue-macos-arm64-visual`. It starts only by hand, on a Mac mini M2, and stops after 15 minutes at most. It uses no secrets, artifacts or publishing.

1. Start the build with **Enable SSH/VNC access** ticked.
2. Wait for the step "PaxCue is open - connect with VNC now". Connect with the details Codemagic shows above the build steps. Keep them private.
3. PaxCue opens with a new, empty profile. Choose **Skip setup**, then **File > Open workspace**. The made-up service "PaxCue Trial Rehearsal" is in the home folder, `builder`.
4. Quit PaxCue to finish, then cancel the build if it is still running.

Use made-up content only, and do not sign in to anything. If macOS asks for the camera, microphone or network, choose Don't Allow.

Known fault: on this small screen, Maximize and then Restore can leave the window wider than the screen.
