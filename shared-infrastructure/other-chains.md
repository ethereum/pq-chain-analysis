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

Three more, read the same way on 2027-01-02 (`rem5.py`, `rem6.py`):

| Minter on Ethereum | Other sides | Pools there owned by | The token there |
|---|---|---|---|
| STABLE `06f9817a` (router `0x581ced74`) | BNB Chain `0x7169054a`, Arbitrum `0xd5b44d00` | CCIP | the Ethereum admin Safe `0x08d71c2f` is not the default admin there; who is was not read |
| USDFI `44622f46` (router `0xe727f797`) | BNB Chain `0xdb96110a`, Arbitrum `0x28b57510` | CCIP | the same: that Safe is not the default admin there |
| ANIMA `d4c6184d` | Ronin `0xd27f8850` | CCIP | owned by `0x0d637543`, the key that owns it on Ethereum |

The Ronin pool has the same address as LUA's pool on Ethereum. They are two contracts on two chains.
