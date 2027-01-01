# What the other side of a mint-only bridge does with a coin

Read on 2027-01-01 for the minter rating on #7302: a forged mint on Ethereum is CRITICAL only when the minted coins can redeem something that is locked elsewhere.

## Pangea: nothing is locked, on Solana or on the chains that were read

**Solana.** The bridge program is `8K7DTNE4bqPwZiueTPn8wD3NULAt3PxCMPA9nkFc2LK3`. It has no upgrade authority, so it can't change. `solana_burns.py` lists every LayerZero message of its address `73FxfL4gYMYnWXPvmdi9ARL95qxDq8pdR3Yv8kNiShP2` that carries an amount, and reads the Solana transaction behind each (`solana_burns.txt`):

- 71 transfers out (44 to BNB Chain, 25 to Robinhood Chain, 2 to Base): each burns the coins on Solana.
- 33 transfers in (23 from Robinhood Chain, 10 from BNB Chain): each mints the coins on Solana.
- 1 transfer in from Ethereum failed on arrival.

Transfers over Hyperlane were not listed. They run through the same program.

**Ethereum, Base, BNB Chain, Robinhood Chain.** The bridge is at `0x52a4b40fa6d72f44fbaadb0e38cbc087b3af0880` on each. The code has the same length, 23,589 bytes, and differs from Ethereum's in 14, 7 and 14 bytes, the size of the chain's own settings. Its `send` burns (line 182 of `PangeaBridgeV4.sol`) and its arrivals mint (line 476).

**Elysium** was not read: no public node answered.

Each coin also has a trading pool on its chains. Someone with forged coins can sell into it, like anyone who sells a coin. The bridge doesn't pay from it.

## PORT3: the same code on each chain that was found

`0xb4357054c3da8d46ed642383f03139ac7f090343` has the same bytecode on Ethereum, BNB Chain, Arbitrum and Polygon (MD5 of `eth_getCode` equal). Its `bridgeOut` burns and its `bridgeIn` mints, so none of the four locks tokens. Base has no code at that address.
