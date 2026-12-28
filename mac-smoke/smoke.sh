#!/bin/bash
# Smoke test of one published, unsigned PaxCue alpha on a hosted Mac. Works with the Bash 3.2 that macOS includes.
# It downloads one public file, keeps everything in one new folder and never changes a security setting.
name=PaxCue-0.2.2-alpha.1-macOS14-Apple-silicon-UNSIGNED-UNTESTED.zip
url=https://github.com/Noonamous/PaxCue/releases/download/v0.2.2-macos-alpha.1/$name
sha=4c7f87b53eef5522846a2635bf4a3d791a6ea5e6b0789957e1c915d92adcfc74
size=50720457
work=$HOME/paxcue-smoke
bin="PaxCue.app/Contents/MacOS/PaxCue"

note() { echo "[$1] $2"; echo "$1 $2" >> "$work/results.txt"; }
need() { if "${@:2}"; then echo "ok: $1"; else note FAIL "$1"; exit 1; fi; }
gui() { [ "$(cat "$work/gui.txt" 2>/dev/null)" = yes ]; }
# Without a desktop session a failed start says nothing about the app.
bad() { if gui; then note FAIL "$1"; else note UNKNOWN "$1 (no desktop session was found on this machine)"; fi; }
running() { kill -0 "$1" 2>/dev/null; }

machine() {
  [ -e "$work" ] && { echo "$work already exists"; exit 1; }
  mkdir "$work" || exit 1
  sw_vers; uname -m; sysctl -n machdep.cpu.brand_string hw.model hw.memsize
  echo "Built from ${CM_BRANCH:-?} at ${CM_COMMIT:-?}"
  echo "Session type: $(launchctl managername 2>&1). Desktop user: $(stat -f %Su /dev/console 2>&1). This user: $(id -un)"
  echo "Gatekeeper setting on this machine, read only: $(spctl --status 2>&1)"
  need "Apple silicon processor" test "$(uname -m)" = arm64
  cat > "$work/probe.swift" <<'S'
import CoreGraphics
import Foundation
// "probe session" tells if there is a desktop. "probe <pid>" lists the windows on screen and marks those of that process.
let word = CommandLine.arguments.last ?? ""
if word == "session" {
    let d = CGMainDisplayID()
    let there = CGSessionCopyCurrentDictionary() != nil
    print("desktop=\(there ? "yes" : "no") display=\(CGDisplayPixelsWide(d))x\(CGDisplayPixelsHigh(d))")
    exit(0)
}
let want = Int(word) ?? 0
func number(_ v: Any?) -> Int { return (v as? NSNumber)?.intValue ?? 0 }
let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]] ?? []
for w in list {
    let pid = number(w["kCGWindowOwnerPID"])
    let owner = w["kCGWindowOwnerName"] as? String ?? "?"
    let b = w["kCGWindowBounds"] as? [String: Any] ?? [:]
    let width = number(b["Width"])
    let height = number(b["Height"])
    let layer = number(w["kCGWindowLayer"])
    let mine = pid == want && layer == 0 && width >= 400 && height >= 300
    print("\(mine ? "APP-WINDOW" : "other") owner=\(owner) pid=\(pid) layer=\(layer) size=\(width)x\(height)")
}
S
  if swiftc -o "$work/probe" "$work/probe.swift"; then
    look=$("$work/probe" session); echo "$look"
    case "$look" in desktop=yes*) echo yes > "$work/gui.txt";; *) echo no > "$work/gui.txt";; esac
  else
    echo "The window probe did not compile"; echo unknown > "$work/gui.txt"
  fi
  note PASS "Apple silicon Mac, macOS $(sw_vers -productVersion)"
}

package() {
  cd "$work" || exit 1
  curl -sSfL --max-time 90 -o cue.zip "$url"; need "download" test $? -eq 0
  need "published size $size" test "$(stat -f %z cue.zip)" = "$size"
  got=$(shasum -a 256 cue.zip | cut -d ' ' -f 1); echo "SHA-256 $got"
  need "published SHA-256" test "$got" = "$sha"
  need "archive integrity" unzip -tq cue.zip
  need "unpacked" ditto -x -k cue.zip .
  cd "PaxCue Trial" || exit 1
  need "Info.plist is valid" plutil -lint PaxCue.app/Contents/Info.plist
  for k in CFBundleIdentifier CFBundleShortVersionString CFBundleVersion LSMinimumSystemVersion; do echo "$k = $(plutil -extract $k raw PaxCue.app/Contents/Info.plist)"; done
  need "app identity" test "$(plutil -extract CFBundleIdentifier raw PaxCue.app/Contents/Info.plist)" = app.paxcue.desk
  need "program can be started" test -x "$bin"
  need "arm64 program" test "$(lipo -archs "$bin")" = arm64
  note PASS "exact published ZIP: size, SHA-256, integrity, Info.plist, arm64 program"
  echo "--- signature facts, information only"
  codesign -dv "$bin" 2>&1 | grep -E 'Identifier|Signature|TeamIdentifier|flags'
  echo "Gatekeeper assessment: $(spctl --assess --type execute -v PaxCue.app 2>&1 | tr '\n' ' ')"
  echo "Files marked as quarantined: $(xattr -r PaxCue.app 2>/dev/null | grep -c quarantine). curl adds no mark, so the first-open security question is not tested."
  exit 0
}

launch() {
  cd "$work/PaxCue Trial" || exit 1
  PRESENTER_STUDIO_HOME="$PWD/Profile" "./$bin" > ../app.out 2>&1 &
  pid=$!; seen=0
  for i in $(seq 1 40); do
    sleep 1; running $pid || break
    if [ -x ../probe ] && ../probe $pid | grep -q '^APP-WINDOW'; then seen=$i; break; fi
  done
  sleep 10; alive=no; running $pid && alive=yes
  echo "Window first seen after ${seen}s (0 = never). Still running 10s later: $alive"
  ps -o pid,stat,etime,%cpu,rss,comm -p $pid
  echo "--- windows on screen"; [ -x ../probe ] && ../probe $pid
  echo "--- the app's libraries in the process"; lsof -nP -p $pid 2>/dev/null | grep -oE 'lib(coreclr|clrjit|AvaloniaNative|SkiaSharp|HarfBuzzSharp|PresenterMac)\.dylib' | sort -u
  echo "--- network sockets"; lsof -nP -a -p $pid -i 2>/dev/null || echo none
  echo "--- files in the new profile"; find Profile -type f 2>/dev/null | head -30
  echo "--- app output"; head -c 3000 ../app.out
  echo "--- app problem log"; head -60 Profile/Logs/problems.txt 2>/dev/null || echo none
  if [ $alive = yes ]; then
    kill -TERM $pid; for i in 1 2 3 4 5 6 7 8; do running $pid || break; sleep 1; done
    running $pid && { echo "It did not end when asked, so the test stopped it"; kill -9 $pid; }
  fi
  wait $pid; code=$?; echo "Exit code: $code"
  if [ $alive = no ]; then bad "launch: the app ended by itself, exit $code"; exit 1; fi
  if [ $seen -gt 0 ]; then note PASS "launch: window on screen after ${seen}s, still running 10s later"; exit 0; fi
  if [ ! -x ../probe ]; then note UNKNOWN "launch: the app kept running, but windows could not be inspected"; exit 1; fi
  bad "launch: the app kept running but showed no window"; exit 1
}

checks() {
  cd "$work" || exit 1; mkdir -p checks/Home; failed=0
  cp -R "PaxCue Trial/PaxCue.app/Contents/MacOS" checks/Release || exit 1
  for mode in workspace slide-desk frame; do
    id=$(uuidgen | tr -d '-' | tr 'A-F' 'a-f'); report=checks/Release/rehearsal-$id/quick.txt
    PRESENTER_STUDIO_HOME="$PWD/checks/Home" checks/Release/PaxCue --verify "--$mode" "--evidence-id=$id" > "checks/$mode.out" 2>&1 &
    pid=$!; n=0; late=""
    while running $pid && [ $n -lt 60 ]; do sleep 1; n=$((n+1)); done
    running $pid && { late=", stopped at the time limit"; kill -9 $pid; }
    wait $pid; code=$?
    if [ $code -eq 0 ] && [ -s "$report" ]; then note PASS "built-in check $mode, ${n}s"; else bad "built-in check $mode, exit $code, ${n}s$late"; failed=1; fi
    head -c 2500 "$report" 2>/dev/null; echo; head -c 1500 "checks/$mode.out"
  done
  echo "--- app problem log"; head -60 checks/Home/Logs/problems.txt 2>/dev/null || echo none
  exit $failed
}

verdict() {
  sleep 3
  for f in "$HOME"/Library/Logs/DiagnosticReports/PaxCue*; do
    [ -f "$f" ] || continue
    note FAIL "crash report ${f##*/}"; head -c 5000 "$f"; echo
  done
  echo; echo "===== RESULT ====="; cat "$work/results.txt"
  echo "Not covered: Finder and the first-open security question, Intel, real displays, cameras, microphones, sound, network devices, church use."
  want=6; have=$(grep -c '^PASS ' "$work/results.txt")
  if [ "$have" -eq $want ] && ! grep -qvE '^PASS ' "$work/results.txt"; then echo "All $want results passed."; exit 0; fi
  echo "$have of $want results passed."; exit 1
}

case "${1:-}" in machine|package|launch|checks|verdict) "$1";; *) echo "Use: smoke.sh machine|package|launch|checks|verdict"; exit 2;; esac
