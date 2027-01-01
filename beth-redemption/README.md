# Does any contract pay out ETH or tokens it holds for BETH?

Asked by the census on #7302 for WORM's two verifier cards. Read on 2027-01-01 at block 26,750,000.

**No contract that we found holds a reserve that BETH redeems.** BETH (`0x5624344235607940d4d4ee76bf8817d403eb9cf8`) has 2,997 transfers up to that block, between 159 addresses. 22 of them are contracts (`contracts.txt`: address, code size, name, ETH held):

- **WORM** (`0xfc9d98cd`, and its test copy `0x0d2e09d2`): `participate` takes BETH and keeps it. `claim` mints new WORM for it.
- **WORM's Staking** (`0x03d4702b`): whoever locks WORM gets a share of the BETH that was deposited as the week's reward. It held 0.197 BETH at the block. This is the one pot that a forger could reach, by turning forged BETH into WORM and locking it. It pays only BETH, which the forger can mint anyway.
- **BETHToETH** (`0xba5a2858`): sells BETH in a market pool and forwards the ETH. It holds none.
- **Uniswap v4, Uniswap's position manager, an Algebra pool with its vault and adapters, LiFi, Relay, Magpie, 0x's settler, a fee collector:** market pools and routers. They trade BETH at the market's price. The ETH that they hold is not for BETH holders.
- **A Safe** that holds 7 BETH.
- **Four contracts without published source** (`0x63242a4e`, `0x8bb510a3`, `0xbadc0ffe`, `0xbde253d7`): between one and seven BETH transfers each. They hold at most 1 wei of BETH and 1 wei of ETH.

The list covers contracts that BETH has reached. A contract that would pay for BETH but never received any is not on it.
