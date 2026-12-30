# Optics' two token bridges: one forged updater key releases the tokens

Fork of Ethereum at block 26,738,500. `forge test -vv` with `RPC` set to an archive node; `run.txt` is the output.

Optics connected Ethereum with Celo, Polygon and Avalanche. On Ethereum a replica contract accepts a new message root from the other chain when one updater key has signed it. After a wait (30 minutes for `0x4fc16de1`, three hours for `0x6a39909e`) anyone can prove a message against that root, and the bridge pays out the tokens the message names.

The test swaps the updater's address for a test key's, so that a valid test signature stands for a forged one. Nothing else is changed.

- One signature covers four messages. They empty the WETH, USDC, USDT and DAI of each bridge.
- One second before the wait is over, no message is accepted.
- With the real updater address in place, the test key's signature is refused.

Not tested: the other tokens the bridges hold, the replicas for Polygon and Avalanche, and a watcher's signature, which can switch a replica off during the wait.
