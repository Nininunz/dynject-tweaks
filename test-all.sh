#!/bin/sh
# test-all: builds every tweak and runs the test hosts of those that have one. nothing here touches dynject,
# the live config or a real app; the test hosts are accessory apps and never take focus.
#
#   ./test-all.sh           builds and test hosts
#   ./test-all.sh --quick   builds only
#
# DYNJECT_SDK=<dir> builds against another copy of the sdk (dynject-workbench's TweakSDK) instead of ./sdk.
# logs: .build/test-all/<step>.log. exit 1 if anything failed.
set -u
ROOT=$(cd "$(dirname "$0")" && pwd)
LOGS="$ROOT/.build/test-all"
quick=0
case ${1:-} in --quick) quick=1 ;; '') ;; *) echo "usage: $0 [--quick]" >&2; exit 2 ;; esac
rm -rf "$LOGS"; mkdir -p "$LOGS"
passed=0 failed=0 failures="" start=$(date +%s)

# step <name> <tweak folder> [build.sh argument]
step() {
  name=$1 dir=$2; shift 2
  printf '%-22s ' "$name"
  t0=$(date +%s)
  (cd "$ROOT/$dir" && ./build.sh "$@") >"$LOGS/$name.log" 2>&1; rc=$?
  dt=$(( $(date +%s) - t0 ))
  if [ "$rc" -eq 0 ]; then
    passed=$((passed + 1)); printf '✓ %4ss\n' "$dt"
  else
    failed=$((failed + 1)); failures="$failures $name"
    printf '✗ %4ss  exit %s, log: .build/test-all/%s.log\n' "$dt" "$rc" "$name"
    tail -20 "$LOGS/$name.log" | sed 's/^/      /'
  fi
}

step oledfinder       OLEDFinder
step classicbattery   ClassicBattery
step notchpadding     NotchPadding
step spotlightdrawer  SpotlightDrawer
if [ "$quick" -eq 0 ]; then
  step oledfinder-host      OLEDFinder test
  step classicbattery-host  ClassicBattery test
  step notchpadding-host    NotchPadding test
fi

echo
echo "$passed passed, $failed failed in $(( $(date +%s) - start ))s"
[ "$failed" -eq 0 ] || { printf 'failed:%s\n' "$failures"; exit 1; }
