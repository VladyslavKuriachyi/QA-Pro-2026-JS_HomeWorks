#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ "$#" -ne 1 ]; then
  echo "Usage: bash run_test.sh smoke|load_100|load_1000|load_5000|duration_1000|duration_5000|duration_10000"
  exit 1
fi
PROFILE="$1"
case "$PROFILE" in
  smoke)          TEST_PLAN="qa_pro_load.jmx"; THREADS=1; RAMP=1; LOOPS=1; DURATION=0 ;;
  load_100)       TEST_PLAN="qa_pro_load.jmx"; THREADS=100; RAMP=1; LOOPS=1; DURATION=0 ;;
  load_1000)      TEST_PLAN="qa_pro_load.jmx"; THREADS=1000; RAMP=1; LOOPS=2; DURATION=0 ;;
  load_5000)      TEST_PLAN="qa_pro_load.jmx"; THREADS=5000; RAMP=1; LOOPS=4; DURATION=0 ;;
  duration_1000)  TEST_PLAN="qa_pro_duration.jmx"; THREADS=1000; RAMP=2; LOOPS=-1; DURATION=30 ;;
  duration_5000)  TEST_PLAN="qa_pro_duration.jmx"; THREADS=5000; RAMP=3; LOOPS=-1; DURATION=60 ;;
  duration_10000) TEST_PLAN="qa_pro_duration.jmx"; THREADS=10000; RAMP=5; LOOPS=-1; DURATION=180 ;;
  *) echo "Unknown profile: $PROFILE"; exit 1 ;;
esac

if ! command -v jmeter >/dev/null 2>&1; then
  echo "JMeter CLI not found. Install with: brew install jmeter"
  exit 1
fi
if ! command -v curl >/dev/null 2>&1; then
  echo "curl was not found. Install curl before running tests."
  exit 1
fi
BASE_URL="${BASE_URL:-http://localhost:3001}"
if ! curl --connect-timeout 3 --max-time 5 -fsS "$BASE_URL/characters" >/dev/null; then
  echo "REST App is unreachable at $BASE_URL/characters"
  echo "Start it in a separate Terminal: node server.js OR docker run --rm -p 3001:3001 oleksandrgolubishko/qa_pro_rest_app"
  exit 1
fi
if [ "$THREADS" -ge 5000 ] && [ "${ALLOW_HEAVY_LOAD:-no}" != "yes" ]; then
  echo "Safety check: $THREADS threads in $RAMP seconds can freeze a laptop or exhaust RAM."
  echo "Review system resources. Only on your own local machine, run:"
  echo "ALLOW_HEAVY_LOAD=yes bash run_test.sh $PROFILE"
  exit 1
fi
REPORT_DIR="reports/$PROFILE"
if [ -e "$REPORT_DIR/results.jtl" ] || [ -e "$REPORT_DIR/html/index.html" ]; then
  echo "Report already exists at $REPORT_DIR. Move or remove it first to prevent overwriting evidence."
  exit 1
fi
mkdir -p "$REPORT_DIR"
MAX_RESPONSE_MS="${MAX_RESPONSE_MS:-2000}"
echo "Profile=$PROFILE | threads=$THREADS | ramp=${RAMP}s | loops=$LOOPS | duration=${DURATION}s | URL=$BASE_URL"
echo "NOTE: RAM and CPU usage may be high. Observe Activity Monitor in a separate window."
jmeter -n \
  -t "$TEST_PLAN" \
  -l "$REPORT_DIR/results.jtl" \
  -e -o "$REPORT_DIR/html" \
  -Jbase_url="$BASE_URL" \
  -Jthreads="$THREADS" \
  -Jramp="$RAMP" \
  -Jloops="$LOOPS" \
  -Jduration="$DURATION" \
  -Jmax_response_ms="$MAX_RESPONSE_MS" \
  -j "$REPORT_DIR/jmeter.log"
python3 analyze_results.py "$REPORT_DIR/results.jtl" "$REPORT_DIR/SUMMARY.md" "$PROFILE" "$THREADS" "$RAMP" "$LOOPS" "$DURATION" "$MAX_RESPONSE_MS"
echo "DONE: $REPORT_DIR/html/index.html"
echo "Open: open '$REPORT_DIR/html/index.html'"
