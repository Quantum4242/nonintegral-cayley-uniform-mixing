#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd -P)"
work="$(mktemp -d "${TMPDIR:-/tmp}/cayley-ium-replay.XXXXXX")"
echo "Fresh verification workspace: $work"
cd "$root/lean"
sha256sum -c "$root/SOURCE-SHA256.txt"
cp "$root/lean/"*.lean "$work/"
mkdir "$work/logs"
cd "$work"
# Set CAYLEY_USE_EXISTING_LEAN=1 only when Lean, leanchecker and a pinned Mathlib
# LEAN_PATH are already configured. The default mode bootstraps pinned dependencies.
if [[ "${CAYLEY_USE_EXISTING_LEAN:-0}" != 1 ]]; then
  bash "$root/scripts/bootstrap.sh" "$root/dependencies/mathlib-cache-modules.txt"
  export PATH="$work/LeanCycleToolchain/lean-4.36.0-linux/bin:$PATH"
  cd "$work/CycleMathlib"
  cmp lake-manifest.json "$root/dependencies/mathlib-lake-manifest.json"
  cmp lean-toolchain "$root/dependencies/mathlib-lean-toolchain"
  export LEAN_PATH="$(lake env printenv LEAN_PATH)"
  # Lake may report paths relative to the Mathlib checkout.
  LEAN_PATH="$(python3 -c 'import os;print(os.pathsep.join(os.path.abspath(x) for x in os.environ["LEAN_PATH"].split(os.pathsep) if x))')"
fi
cd "$work"
lean --version | grep -F "611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9"
export LEAN_PATH="$work:${LEAN_PATH:?Configure the pinned Mathlib search path}"
while IFS= read -r m; do
  lean -o "$m.olean" "$m.lean" > "logs/$m.compile.log" 2>&1
  leanchecker "$m" > "logs/$m.replay.log" 2>&1
  echo "PASS $m"
done < "$root/MODULES.txt"
echo "ALL FRESH COMPILE AND OFFICIAL REPLAY PASS $(wc -l < "$root/MODULES.txt")/15"
