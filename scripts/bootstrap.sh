#!/usr/bin/env bash
# Pinned toolchain and targeted Mathlib cache. Run in a scratch directory.
# Optionally give a directory with the six or more certified pilot source files.
set -euo pipefail
WORK="$(pwd)"

LEAN_REV=611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9
MATHLIB_REV=fc4f59e577feb1a4956671bc04ac18aaaf8cd842
mkdir -p LeanCycleToolchain
exec 9>"$WORK/.cycle-lean-bootstrap.lock"
flock 9
if [[ ! -x "$WORK/LeanCycleToolchain/lean-4.36.0-linux/bin/lean" ]]; then
  curl -fsSL --retry 1 --max-time 180 \
    https://github.com/leanprover/lean4/releases/download/v4.36.0/lean-4.36.0-linux.tar.zst \
    -o LeanCycleToolchain/lean.tar.zst
  tar --zstd -xf LeanCycleToolchain/lean.tar.zst -C LeanCycleToolchain
  rm LeanCycleToolchain/lean.tar.zst
fi
export PATH="$WORK/LeanCycleToolchain/lean-4.36.0-linux/bin:$PATH"
lean --version | grep -F "$LEAN_REV"
if [[ ! -d CycleMathlib/.git ]]; then
  git clone -q --depth 1 --branch v4.36.0 \
    https://github.com/leanprover-community/mathlib4.git CycleMathlib
fi

cd CycleMathlib
[[ "$(git rev-parse HEAD)" == "$MATHLIB_REV" ]]
python3 - <<'PY'
import json, pathlib, subprocess, concurrent.futures
p = pathlib.Path('.lake/packages')
p.mkdir(parents=True, exist_ok=True)
def fetch(q):
    d = p / q['name']
    d.mkdir(exist_ok=True)
    def git(*args, check=True):
        return subprocess.run(['git', '-C', str(d), *args], check=check,
                              stdout=subprocess.PIPE, text=True)
    if (d / '.git').is_dir():
        if git('rev-parse', 'HEAD', check=False).stdout.strip() == q['rev']:
            return
    else:
        git('init', '-q')
    if git('remote', 'get-url', 'origin', check=False).returncode != 0:
        git('remote', 'add', 'origin', q['url'])
    subprocess.run(['timeout', '90', 'git', '-C', str(d), 'fetch', '-q',
                    '--depth', '1', q['url'], q['rev']], check=True)
    git('checkout', '-q', '--detach', 'FETCH_HEAD')
    assert git('rev-parse','HEAD').stdout.strip() == q['rev']
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
    list(pool.map(fetch, json.load(open('lake-manifest.json'))['packages']))
PY
mapfile -t imports < "$1"
lake exe cache get "${imports[@]}"
