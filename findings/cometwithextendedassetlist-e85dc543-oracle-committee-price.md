---
id: cometwithextendedassetlist-e85dc543-oracle-committee-price
format: 2
title: "Compound's WBTC market lends on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged low BTC price inflates USDC collateral and lets a borrower take the WBTC; governance can switch feeds."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe85dc543813b8c2cfeaac371517b925a166a9293"
  name: "CometWithExtendedAssetList"
  project: compound
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe85dc543813b8c2cfeaac371517b925a166a9293#code
  proxy_of: "0xb7f86b94e5c302e66fafd5b61b909a9ddd573ed6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1ec63b5883c3481134fd50d5daebc83ecd2e8779"
value:
  usd: 810955
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Switch the collateral price feeds to feeds verified with post-quantum signatures once Chainlink offers them."
evidence_level: source
checks:
- id: get-price
  source: "0xb7f86b94e5c302e66fafd5b61b909a9ddd573ed6"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 345
  has: "(, int price, , , ) = IPriceFeed(priceFeed).latestRoundData();"
  says: "the market's price is the feed's latest answer"
  for: [what, evidence-1]
- id: collateral-price
  source: "0xb7f86b94e5c302e66fafd5b61b909a9ddd573ed6"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 399
  has: "getPrice(asset.priceFeed),"
  says: "a borrower's collateral is valued at its asset's feed price"
  for: [what, evidence-1, notes]
- id: borrow-gate
  source: "0xb7f86b94e5c302e66fafd5b61b909a9ddd573ed6"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 993
  has: "if (!isBorrowCollateralized(src)) revert NotCollateralized();"
  says: "withdrawing the base asset into a borrow is allowed when that valuation covers it"
  for: [what, notes]
- id: project
  source: "0xb7f86b94e5c302e66fafd5b61b909a9ddd573ed6"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 14
  has: "* @author Compound"
  says: "the verified source names Compound"
  for: [project]
- id: coll-feed
  call: "0xe85dc543813b8c2cfeaac371517b925a166a9293"
  data: "0x3b3bec2e000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000040fcee8cdda01522846d197df9d9c1199b1cb1d300000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000b1a2bc2ec5000000000000000000000000000000000000000000000000000000bcbce7f1b1500000000000000000000000000000000000000000000000000000c7d713b49da0000000000000000000000000000000000000000000000000000000009184e72a000"
  says: "USDC collateral is priced by the USDC / BTC feed 0x40fcee8c, with a borrow factor of 0.8"
  for: [evidence-2, notes]
- id: usdc-btc-b
  call: "0x40fcee8cdda01522846d197df9d9c1199b1cb1d3"
  fn: "priceFeedB()(address)"
  is: "0x8ade2c8d55f7ee2c9234ad868d44a60eb9c07f8c"
  says: "that feed divides by the Chainlink BTC / USD proxy 0x8ade2c8d"
  for: [what, evidence-2, notes]
- id: usdc-btc-div
  source: "0x40fcee8cdda01522846d197df9d9c1199b1cb1d3"
  file: "contracts/pricefeeds/ReverseMultiplicativePriceFeed.sol"
  line: 79
  has: "int256 price = priceA * priceFeedBScale * priceFeedScale / priceB / priceFeedAScale;"
  says: "a lower BTC / USD answer gives a higher USDC price"
  for: [what, notes]
- id: coll-agg
  call: "0x8ade2c8d55f7ee2c9234ad868d44a60eb9c07f8c"
  fn: "aggregator()(address)"
  is: "0x6f3f8d82694d52e6b6171a7b26a88c9554e7999b"
  says: "the BTC / USD proxy reads the aggregator 0x6f3f8d82"
  for: [evidence-2, notes]
- id: feed-owner
  call: "0x8ade2c8d55f7ee2c9234ad868d44a60eb9c07f8c"
  fn: "owner()(address)"
  is: "0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca"
  says: "the Chainlink proxy's owner 0x21f73d42 can point it at another aggregator"
  for: [justification, action]
- id: agg-sig
  source: "0x6f3f8d82694d52e6b6171a7b26a88c9554e7999b"
  file: "src/DualAggregator.sol"
  line: 842
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: agg-quorum
  source: "0x6f3f8d82694d52e6b6171a7b26a88c9554e7999b"
  file: "src/DualAggregator.sol"
  line: 813
  has: "if (rsLength != s_hotVars.f + 1) {"
  says: "a report carries f + 1 node signatures"
  for: [evidence-2, notes]
- id: agg-bound
  call: "0x6f3f8d82694d52e6b6171a7b26a88c9554e7999b"
  fn: "minAnswer()(int256)"
  is: 1
  says: "the aggregator accepts any answer down to 1"
  for: [what, notes]
- id: governor
  call: "0xe85dc543813b8c2cfeaac371517b925a166a9293"
  fn: "governor()(address)"
  is: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  says: "the market's governor is Compound's timelock 0x6d903f60"
  for: [justification]
- id: admin-owner
  call: "0x1ec63b5883c3481134fd50d5daebc83ecd2e8779"
  fn: "owner()(address)"
  is: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  says: "the proxy admin, which installs an implementation with new feeds, is owned by the timelock"
  for: [justification, action]
- id: v-base
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe85dc543813b8c2cfeaac371517b925a166a9293"]
  is: 1052427130
  says: "the market holds 10.52 WBTC"
  for: [notes]
sources:
- who: "skylenet:T-01a260f8-5500-71c1-baba-a6a338031058"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawBase gates borrows on isBorrowCollateralized (line 993) at getPrice; USDC feed 0x40fcee8c divides by BTC/USD (line 79) over a DualAggregator checking f+1 ecrecover signatures"
  claims: "4e8d28aa53cdf789964004fb6268efc8b227e4687fdf0cb793b22c984ed44dd7"
related: []
---

## What happens

Compound's WBTC market lends WBTC against collateral it values at Chainlink prices. USDC's price divides by BTC / USD, a report that a committee of node keys signs with ECDSA. A forged low BTC price inflates USDC collateral and lets a borrower withdraw the market's WBTC.

## Evidence

- [getPrice](https://etherscan.io/address/0xb7f86b94e5c302e66fafd5b61b909a9ddd573ed6#code) takes each feed's latest answer, and a borrow is allowed when collateral valued at those prices covers it.
- USDC's price divides by the [BTC / USD aggregator](https://etherscan.io/address/0x6f3f8d82694d52e6b6171a7b26a88c9554e7999b#code)'s answer, a report carrying f + 1 node signatures checked with ECDSA recovery.

## Reviewer notes

### Mechanism

withdraw (line 930) reaches withdrawBase, which lets the base balance go negative (a borrow) only if isBorrowCollateralized passes (line 993). That function values each collateral at getPrice(asset.priceFeed) (line 399); getPrice returns latestRoundData's answer (line 345). USDC's feed 0x40fcee8c returns USDC / USD divided by the Chainlink BTC / USD proxy 0x8ade2c8d's answer (line 79), over the DualAggregator 0x6f3f8d82: a transmitted report needs exactly f + 1 signatures (line 813), each recovered with ecrecover and matched to an active signer (line 842). Its minAnswer is 1, so a forged BTC / USD answer near 1 multiplies USDC's price in WBTC. USDC's supply cap of 10,000,000 bounds the collateral deposited, not its forged value. LBTC and pumpBTC have supply caps of 0 and were not used.

### Checks

- Value basis held: what the market holds at block 26,600,000, including 10.52 WBTC (check v-base) and its users' collateral, priced by the scaffold.
- Who can fix it: the feed addresses sit in the implementation's asset configuration, so Compound's timelock 0x6d903f60, which owns the proxy admin, installs an implementation with other feeds; the Chainlink proxy's owner 0x21f73d42 can point its proxy at another aggregator. Either needs a feed whose reports carry post-quantum signatures, which does not exist yet.
- Only USDC's feed was followed to its aggregator; USDT's feed (USDT / USD over the same BTC / USD proxy) was not followed further.
- isSupplyPaused and isWithdrawPaused were false at block 26,600,000 (read, not a check).
- eth_getCode at block 26,600,000: 1,878 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xb7f86b94e5c302e66fafd5b61b909a9ddd573ed6
- EIP-1967 admin slot at block 26,600,000: 0x1ec63b5883c3481134fd50d5daebc83ecd2e8779
- Sourcify/Blockscout for 0xe85dc543813b8c2cfeaac371517b925a166a9293: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xb7f86b94e5c302e66fafd5b61b909a9ddd573ed6: verified, name CometWithExtendedAssetList
- value at block 26,600,000: 0.00 ETH + 4 priced tokens = $810,955

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
