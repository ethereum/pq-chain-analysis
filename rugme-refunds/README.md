# RUGME `0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382`: refunds are open and need no signature

The card `rugme-00ff3380-fixed-signer` says refunds never open if the rug signer takes real code, because `rug` needs
its signature and `refund` needs a rug. The rug has happened, so that no longer holds.

| Question | Answer | Where |
|---|---|---|
| Is it rugged? | Yes, since block 26,564,288; `rugged()` is false one block before | [transaction](https://etherscan.io/tx/0x73e045b7c7b6bdd8f698ca4f3d645c3c0497b4d610ae1c4ec01b0334e4fce542) |
| Has a refund been paid? | Yes, in that same transaction: 68.86 WETH went out for 77.7 billion burnt tokens, after the 20.51 WETH for the rug | the same |
| Can a holder get one now? | Yes. Three real holders' plain `refund()` calls pass at block 26,732,540 and pay 0.241, 0.163 and 0.088 WETH; 13.17 WETH is left | `rugme.py` |
| Can anything set it back? | No. RUGME.sol writes `info.rugged` twice: false in the constructor (334) and true in `rug` (466) | verified source |
| Can the signature be needed again? | No. `rug` (408), `initialize` (366) and `burn` (494) refuse to run once rugged, and only `rug` reads a signature (416) | verified source |
| Can the owner stop refunds? | No. The owner has `setOwner` (343) and `collectTradingFees` (347); after both the contract is still rugged | `rugme.py` |
| Can the code change? | No. There is no proxy, no upgrade function and no delegatecall in the source | verified source |

`refund` (469) checks `rugged()`, then pays the caller its share of the WETH. It reads no signature.

Run it with `rugme.py` beside `signer-wallets/cards.py` and `node.py`; it expects a node gateway on port 8546.
