# The rest of the scan: which wallets really can mint or replace the code

Block 26,740,000. By parithosh:01a257b2-46d3, 2027-01-02, after beea's scan.

`power.json` now covers all 291 tokens that have a multisig behind them. `rank.py` lists the multisigs without a card by the supply value of their tokens: 99 wallets, $6.5B (`rank.json`).

`prove.py` tests the largest ones. It gives the controller's account a multicall's code, lets it name itself a minter where that is the path, mints to a stranger and reads whether the supply grew. Naming a minter alone proves nothing. `prove.txt` is its first output. That version took `mint(uint256)` followed by a transfer as proof, which a wallet that already holds the token also passes. So its lines "mint(uint256)" for GRT, RPC, RAVE and ZBT are wrong; GRT and RPC passed the corrected test by naming themselves, RAVE and ZBT were not tested again.

No mint shown in this test, so each needs a reading: EDGE, TJR, AYNI, AIDaUSDC, AIDaUSDT, CT, COINDEPO, sUSDai, RIVER, TEMPLE, strUSD, and four that go through another contract (tBTC, Q, AA_FalconXUSDC, trUSD).
