# Verification

15 project modules were freshly compiled in a separate directory, with no project object reuse, and individually replayed by the stock leanchecker. Toolchain Lean 4.36.0 (commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9), Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Previously built pinned Mathlib dependencies were reused; missing imports compiled from the pinned sources. This is not a replay of every upstream Mathlib module.

The actual main theorem, CayleyAnswer.counterexample_family, and graph cardinality corollaries in CayleyPublication use only propext, Classical.choice and Quot.sound. The listed project sources contain no sorry/admit, native_decide or additional axioms.

For an existing correctly pinned Lean and Mathlib installation:

    CAYLEY_USE_EXISTING_LEAN=1 bash scripts/replay.sh

Set PATH and LEAN_PATH beforehand to the pinned Lean binaries and Mathlib's dependency paths. The script uses a separate temporary workspace and checks all source hashes before compiling. The local full run used that environment.

For a fresh Linux installation (network access, git, curl, tar/zstd, Python 3 and standard shell tools required), the bootstrap wrapper fetches the pinned toolchain and dependency sources, and requests the targeted Mathlib cache:

    bash scripts/replay.sh

The wrapper is adapted from the previously used cycle-replay bootstrap. The network-install path has not been independently replayed for this package; successful verification evidence is the recorded pinned-environment run. In case of cache unavailability, build the required Mathlib imports in that pinned checkout before rerunning.

The arbitrary vertical-set, repeated-clock and projective-order extensions in the paper are analytic corollaries. They are not claimed as separate Lean-certified theorems.
