# PaxCue Mac alpha smoke test

This scratch branch tests one file that is already public: [PaxCue 0.2.2 alpha 1 for Apple silicon](https://github.com/Noonamous/PaxCue/releases/tag/v0.2.2-macos-alpha.1). It is not a release, and it changes nothing on `main`.

[`codemagic.yaml`](../codemagic.yaml) runs [`smoke.sh`](smoke.sh) on a Codemagic Mac mini M2. The workflow ID is `paxcue-macos-arm64-smoke`. It starts only by hand, stops after 10 minutes at most, and uses no secrets, artifacts or publishing.

## What it checks

1. The Mac's processor and macOS version, and whether it has a desktop session.
2. The ZIP's published size and SHA-256, its integrity, and the app's identity and processor type.
3. PaxCue starts with a new, separate profile, shows a window and keeps running.
4. Three of PaxCue's own checks pass: `workspace`, `slide-desk` and `frame`. They use made-up services only.

The last step lists each result as `PASS`, `FAIL` or `UNKNOWN`. `UNKNOWN` means the machine could not answer the question, for example because it has no desktop session. The build passes only if all six results pass.

## What it does not check

- Opening the app from Finder, or the security question macOS asks the first time. The app has no Developer ID signature and is not notarized. The test changes no security setting.
- Intel Macs.
- Real displays, cameras, microphones, sound or network devices.
- Use in a church or during a service.
