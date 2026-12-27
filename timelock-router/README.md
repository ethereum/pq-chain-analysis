# A timelock's Safe sets a new router on RUBT's CCIP pool

The pool `0x22b8b1ea` is owned by the timelock `0x5eb52f8a`, which has no minimum delay. The 2-of-3 Safe `0x29869422` holds the timelock's proposer, executor and canceller roles.

On a fork of block 26,700,000 the Safe schedules `setRouter` and executes it in the same block, each time through its own `execTransaction` with two owners' approvals. The pool then uses the new router. With one approval, or from any other account, the call fails. The Safe has no guard.

The new router in the test is an empty stand-in, not a post-quantum router.

Run it with an archive node: `RPC=<node> forge test -vv --threads 1`. `run.log` is our output.
