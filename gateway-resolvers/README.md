# Who can move an ENS name off its gateway resolver

Fourteen ENS resolvers answer from an off-chain gateway and accept any answer a listed ECDSA key signed. No setting on them brings another kind of check, so the fix is a new resolver. This run shows who can choose it.

On a fork of block 26,700,000, for each name the test covers:

1. The name's owner points the ENS record at a new resolver, and the registry then names it.
2. The same call from any other account is refused.
3. Where the owner is a Safe, the change goes through the Safe's own `execTransaction` with the threshold's approvals. One approval short, it fails. None of these Safes has a guard.

The names under nlayer.group belong to their users' wallets. There the Safe that owns nlayer.group replaces the resolver of one name, and its user keeps the name.

`nlayer-group-names.csv` lists all 98 names that use the HybridResolver `0x95dea872…9a45` at block 26,700,000, from the registry's NewResolver logs up to that block (Xatu) and reads of the ENS name wrapper. Each sits directly under nlayer.group, each has its own owner, and all 98 carry no fuse. nlayer.group carries none either, and the wrapper lets a parent burn the fuse that protects a name from it (`PARENT_CANNOT_CONTROL`) only after the parent has given up unwrapping itself. So the owner of nlayer.group controls all 98 records.

The new resolver is an empty stand-in, not a post-quantum resolver.

Run it with an archive node: `RPC=<node> forge test -vv --threads 1`. `run.log` is our output.
