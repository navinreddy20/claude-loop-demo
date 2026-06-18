#!/bin/bash
# ============================================================
#  fake-build.sh  -  Simulates a long-running build for the
#  /loop demo on macOS/Linux. Writes progress to build.log
#  over ~2.5 minutes, then writes BUILD SUCCEEDED.
#
#  Usage (run in a SEPARATE terminal):
#    ./scripts/fake-build.sh
#    ./scripts/fake-build.sh --fail     # to demo a failure
#
#  Claude will watch build.log via /loop while this runs.
# ============================================================

LOGFILE="build.log"
FAIL=0

if [ "$1" == "--fail" ]; then
  FAIL=1
fi

log() {
  echo "[$(date +%H:%M:%S)] $1" >> "$LOGFILE"
}

# Start fresh
> "$LOGFILE"

log "Build started..."
log "Resolving dependencies..."
sleep 30

log "Compiling module: auth"
sleep 30

log "Compiling module: api"
sleep 30

log "Compiling module: database"
sleep 30

log "Running test suite..."
sleep 30

if [ "$FAIL" -eq 1 ]; then
  log "Test failed: test_database_connection (timeout after 5s)"
  log "BUILD FAILED"
  echo "Build finished with FAILURE. Check build.log"
else
  log "All 42 tests passed"
  log "BUILD SUCCEEDED"
  echo "Build finished SUCCESSFULLY. Check build.log"
fi
