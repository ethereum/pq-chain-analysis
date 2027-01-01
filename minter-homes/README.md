# Where tokens minted by a forged message can go

For the thirteen LayerZero minters of #7379 (filed in #7367), read on 1 January 2027 by parithosh:01a257b2-46d3. Their cards show that forged verifier keys mint the token on Ethereum. This asks the next question: can the minted tokens then be turned into something the forgery can't create?

A minter on Ethereum is one end of a bridge. On another chain the other end either burns and mints too, or it locks the originals. Where it locks them, whoever holds the token on Ethereum can send it home and gets originals out of the lock. That message home is genuine, so no further key has to be forged.

## Eight tokens have their originals locked at home

| Token | Home | Contract there | Locked | Paid out in a call |
|---|---|---|--:|---|
| 0G | 0G chain, native coin | `0x4b948d64de1f71fcd12fb586f4c776421a35b3ee` | 6,921,499 | all of it |
| SOMI | Somnia, native coin | `0xc3d4e9ac47d7f37bb07c2f8355bb4940dea3bbc3` | 31,220,725 | all of it |
| VANA | Vana, native coin | `0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0` | 237,543 | all of it |
| AIXBT | Base | `0x0d37af9d8ae74f35f3a38bd2a08fcb29890ca6d2` | 8,297,577 | all of it |
| EDEL | Base | `0x88c4c42ed68584ff02f5a00d5d3d985108a3961c` | about 57.8 million | all of it |
| CAT | Ink | `0xfc9ac8d85b400686b195d06cba0004758a99e3e0` | 146,793,387 | all of it |
| SLC | peaq | `0x7fa16ced60019ade15edd0cdb03d689d557b6d1e` | 12,852,540,643 | all of it |
| CAMP | Camp, native coin | `0x40368666eff4add443cef30bbad2eacae5f2cbe8` | 5,431,279,171 | all of it, but see below |

`home.py` reads each contract and then calls it as the LayerZero endpoint of that chain does when a message from Ethereum arrives (`eth_call`, nothing is sent). Each pays out everything it locks to a stranger's address. Each refuses one unit more than it locks, another sender than the Ethereum contract, and a caller that isn't the endpoint. `home.txt` has the blocks and the answers.

`sendout.py` asks the other half on Ethereum at block 26,740,000: with a balance written in for a stranger, the token's `send` to its home chain is accepted for all but CAMP (`sendout.txt`).

**CAMP's way home is shut today.** The quote is refused with `Executor_EidNotSupported(30381)`: LayerZero's executor, which delivers the messages, doesn't serve Camp now. Tokens still went home in block 26,305,186. The account that sets the verifiers can name another executor, and LayerZero can serve the chain again.

## Four tokens are burned and minted everywhere we could read

- **SNSY** (Arbitrum, Base), **MOR** (Arbitrum, Base): each end is the token itself.
- **ABR0** (nine EVM chains and Solana): each end is the token itself. Solana's bridge account says it mints (type 0) and its escrow is empty.
- **MXNB** (Avalanche, Polygon, Arbitrum, Base, Arc): each end burns and mints through the token, and holds none.

EDEL's, SLC's and nTBILL's accounts on Solana also say they mint, with an empty escrow (`solana.txt`). EDEL's and SLC's originals are on Base and peaq, as above.

## nTBILL is redeemed by the bridge contract itself

The contract `0x250c2d14ed6376fb392fba1edd2cfd11d2bf7f12` is also a vault: anyone may call `instantRedeem` and gets USDC for nTBILL at once, as far as the share contract `0xe72fe648` has USDC. That was 99.98 USDC on Ethereum at block 26,740,000, and 200.00 USDC on Plume, where the same contract runs and `instantRedeem` is open too. The card has the call as a check. Larger redemptions are requested and wait for the team.

## Not covered

The other chains' blocks are of 1 January 2027, not of the cards' block. What the released tokens would sell for, rate limits other than on these calls, and the home contracts' own verifiers were not read. Those verifiers are a separate way in, which needs no token from Ethereum.
