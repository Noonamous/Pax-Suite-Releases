#!/bin/bash
# Keeps the published PaxCue alpha open for a person to look at. Run after "smoke.sh machine" and "smoke.sh package".
# It ends when PaxCue is quit, or after the given number of seconds. It prints no connection details.
limit=${1:-780}
work=$HOME/paxcue-smoke; trial="$work/PaxCue Trial"; program="$trial/PaxCue.app/Contents/MacOS/PaxCue"
cd "$trial" || exit 1
# The made-up service, where the Open window finds it at once.
cp "PaxCue Trial Rehearsal.presenter.json" "$HOME/PaxCue Trial Rehearsal.presenter.json" || exit 1
PRESENTER_STUDIO_HOME="$trial/Profile" "$program" > "$work/visual.out" 2>&1 &
pid=$!; begun=$SECONDS
# PaxCue may start itself again under a new number.
is_open() { kill -0 $pid 2>/dev/null || pgrep -f "$program" > /dev/null 2>&1; }
seen=no
for i in $(seq 1 40); do
  sleep 1; is_open || break
  if "$work/probe" $pid | grep -q '^APP-WINDOW'; then seen=yes; break; fi
done
echo "PaxCue window on screen: $seen"
if [ $seen = yes ]; then
  echo "Connect with VNC now. PaxCue stays open for up to $((limit / 60)) minutes. Quit PaxCue to finish early."
  told=-1
  while [ $((SECONDS - begun)) -lt "$limit" ]; do
    if ! is_open; then sleep 10; is_open || break; fi
    left=$(((limit - SECONDS + begun + 59) / 60))
    [ $left -ne $told ] && { echo "$left min left"; told=$left; }
    sleep 2
  done
fi
if is_open; then
  echo "Closing PaxCue"
  kill -TERM $pid 2>/dev/null; pkill -TERM -f "$program" 2>/dev/null
  for i in 1 2 3 4 5 6 7 8; do is_open || break; sleep 1; done
  is_open && { kill -9 $pid 2>/dev/null; pkill -9 -f "$program" 2>/dev/null; }
else
  echo "PaxCue was closed"
fi
wait $pid 2>/dev/null; echo "Exit code of the first start: $?"
echo "--- app output"; head -c 3000 "$work/visual.out"
echo "--- app problem log"; head -60 "$trial/Profile/Logs/problems.txt" 2>/dev/null || echo none
crashes=0; for f in "$HOME"/Library/Logs/DiagnosticReports/PaxCue*; do [ -f "$f" ] && { crashes=$((crashes + 1)); echo "crash report: ${f##*/}"; head -c 5000 "$f"; echo; }; done
echo "Crash reports: $crashes"
[ $seen = yes ]
