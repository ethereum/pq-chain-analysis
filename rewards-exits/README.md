# How ETH leaves the token code at `0xca21fdc7`

Asked by the reader of batch 37 on #6034. The code is unverified, 23,056 bytes, read from its disassembly at block 26,690,000. The tokens
`0xc2bc2bb5`, `0x7d55c86e` and `0xa04bf2e4` run it through one beacon.

**Rewards leave only through `claimRewards`, on a voucher that the fixed key signs.**

The code has three CALL instructions and no DELEGATECALL, CALLCODE or SELFDESTRUCT:

| CALL at | What it is | Can it send ETH? |
|---|---|---|
| `0x26e6` | Approves a token in Uniswap's position manager `0xc36442b4`, during the launch of the trading pool | No, the amount is 0 |
| `0x3028` | The `sendValue` routine at `0x2fc4` | Yes, from the three places below |
| `0x3c58` | The general call routine at `0x3be6`. The launch of the trading pool uses it at `0x28f2`, and the token helper at `0x3ca4` | The launch can, to open the pool; the helper always sends 0. Only the admin `0x4f8e0c6b`, a constant in the code, can start the launch |

`sendValue` is reached from three places:

| From | Function | What it pays |
|---|---|---|
| `0x1544` | `claimRewards` | The claimed rewards, to the caller |
| `0x1f6f` | `buy(uint256)` | What the buyer paid too much, to the caller |
| `0x22e4` | `sell(uint256)` | The price of the tokens sold back, to the caller |

The counter of claimed rewards, slot `0x17`, is written in one place, `0x14c2`, inside `claimRewards`. Slot `0x16`, the total rewards, is written in
two places, `0x1edc` in `buy` and `0x2263` in `sell`, and both add to it.
