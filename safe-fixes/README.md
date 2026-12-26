# Four fixes, each carried out by its Safe with a real execTransaction

A call sent from a Safe's address can pass where the Safe itself could not send it, because a guard may refuse. So each test sends the fix through the Safe's own `execTransaction`, on a fork of block 26,717,100, with the threshold's number of owners approving the hash.

| Safe | Signatures | The fix | Result |
|---|---|---|---|
| `0xd2c37fc6` (Immutable) | 4 of 6 | Upgrade the root bridge `0xba5e35e2` through its proxy admin | The bridge runs the new code |
| `0xd2c37fc6` (Immutable) | 4 of 6 | Upgrade the Axelar adaptor `0x4f49b539` | The adaptor runs the new code |
| `0x69cfa6d0` (Carbon) | 3 of 5 | Upgrade the gateway `0x4ab44c7e` | The gateway runs the new code |
| `0xe9b4a352` (Q) | 2 of 3 | Order the token manager `0x50885ed2` through its owner contract | The manager obeys |

One approval short, the bridge's and the gateway's transactions fail. None of the three Safes has a guard, a module guard or a module at the block. The new code in the tests is a stand-in, not a post-quantum bridge.

Run it with an archive node: `RPC=<node> forge test -vv --threads 1`. `run.log` is our output.
