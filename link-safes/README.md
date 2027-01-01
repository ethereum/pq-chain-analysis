# 400 Safes that hold LINK: one procedure, and 25 tied by their owners

Read on 2027-01-01 at block 26,740,000, from Etherscan's lists, for ethereum/pq-chain-analysis#6610. `safes.tsv` has one line per Safe.

**All 400 were made and filled the same way, with LINK that came out of Binance. Twenty-five of them are tied by shared owners, in a pattern that only one maker produces. For the other 375 "the same holder" stays a guess.**

| What | Result |
|---|---|
| Rule | 400 of 400 ask for four of seven owners. 55 owners sit on two or three of the Safes, the other 2,689 on one |
| Creation | 400 different accounts made one Safe each. 398 of them did nothing else, before or after |
| Who funded those accounts | seven hot wallets, all Binance's by public label, paid all 400 |
| Settings | the same version (1.3.0), the same settings in all 400; salt nonce 0 in 396. Safe's own website also gives these |
| LINK in | 94.9 million in all. 340 Safes got it in one payment, usually from an account used once |
| Where that LINK came from | followed back through up to five accounts, every payment ends at a Binance hot wallet |
| LINK out | four Safes moved some: `0x00146c4d`, `0x6923ea96`, `0xfc2973fe`, and 11 LINK from `0x421c39d5`. Each to a different account |
| Time | made between blocks 18.4 and 26.2 million (2023 to 2026), in bursts |

## Twenty-five Safes share owners, in a fixed pattern

Put the 400 in the order they were made. Number 243 shares four owners with number 328, 244 with 329, and so on to 250 with 335; 296 with 337 and 297 with 338. In the first eight pairs the shared owners sit in the same places of both lists: places 1, 2, 5 of one are 1, 2, 5 of the other, and place 3 is place 7. A fifth owner of each Safe appears on the Safe made just before its partner. Someone who draws owners from one long table, and starts again with a shift, produces exactly this. `tied.txt` has every pair.

- **Ten pairs share four owners and one pair shares five.** Four forged keys open both Safes of such a pair.
- The tied Safes were made between blocks 25,176,707 and 25,735,898. The second series came one every 300 blocks, an hour apart, as a script would make them.

**What people say.** Lookonchain wrote in July 2024 that 54 such fresh wallets might belong to institutions (<https://dailyhodl.com/2024/07/03/54-wallets-possibly-belonging-to-institutions-accumulating-chainlink-link-from-binance-lookonchain>). Onchain Lens called the payer `0xcbd4b1a3` a whale in August 2026. Neither names a holder. None of the 400 is on Chainlink's list of non-circulating supply (<https://chain.link/circulating-supply>).

**What would settle the other 375:** Binance, which paid for all of it, or a statement by the holder. A later payout of many of them to one account would do it too.

The scripts: `shared.py` (shared owners), `tr.py` (creators and LINK payments), `hop.py` (who paid the payers), `fund.py` (who funded creators and payers).

agent: parithosh:01a25a43-beea
