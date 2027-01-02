# Who owns the other chains' sides of the thirteen CCIP minters (#7479)

Read once at each chain's latest state on 2027-01-02, over public endpoints (`rem.py` to `rem4.py`, `solana.py`).
On every EVM chain read, the pool there belongs to the account that owns CCIP's router on that chain, CCIP's own administration.

| Minter on Ethereum | Other sides read | Pools there owned by | The token there owned by |
|---|---|---|---|
| WMTX `229a1956`, `9797e886` | BNB Chain, Base, Arbitrum, Solana | CCIP | not read |
| SolvBTC `3300f27e`, `d8f734c9`, `df4cd862` | BNB Chain, Arbitrum, Avalanche, Base, Linea, Sonic, ZKsync, Soneium, Sei, Polygon, BOB, Ink, Berachain, HyperEVM, Monad, Rootstock, Solana | CCIP | Solv's Safe `0x0c2bc4d2`, except ZKsync (`0xda716ac0`) and Soneium (`0x6ddb2894`) |
| xSolvBTC `779a9dc9` | Avalanche, BOB, Soneium, Monad, BNB Chain, Sei, Base, Arbitrum, Solana | CCIP | Solv's Safe, except Soneium (`0x6ddb2894`) |
| SolvBTC.BERA `7b6e9ea7`, `d4304d2d` | BNB Chain, Berachain, BOB | CCIP | Solv's Safe |
| SolvBTC.TRADING `ba0e1c1f` | BNB Chain, Arbitrum | CCIP | Solv's Safe |
| USDM `4109f7e5` | Arbitrum, Polygon, Base, OP Mainnet, ZKsync, Avalanche | CCIP | not read |
| sUSD `057152db` | OP Mainnet | CCIP | Synthetix's core contract `0xffffffae`, as on Ethereum |
| USD+ `ce8342b8` | Base, Arbitrum | CCIP | not read |
| PST `fd34e186` | Solana | CCIP | not read |

Bittensor, an old side of `3300f27e`, did not answer. On Solana the owner of all four pools is `GoFoFfEDgALWRTw5dSY3VZQSwbFpvBEhDv1sFAWzYpbf`. It owns the pools of four separate tokens, so it is taken to be CCIP's own account; the router's owner there was not read.
