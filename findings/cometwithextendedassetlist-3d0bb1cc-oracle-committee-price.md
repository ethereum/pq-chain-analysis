---
id: cometwithextendedassetlist-3d0bb1cc-oracle-committee-price
format: 2
title: "Compound's wstETH market lends on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged low ETH price inflates USDC collateral and lets a borrower take the wstETH; governance can switch feeds."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x3d0bb1ccab520a66e607822fc55bc921738fafe3"
  name: "CometWithExtendedAssetList"
  project: compound
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3d0bb1ccab520a66e607822fc55bc921738fafe3#code
  proxy_of: "0x4881f67b54944f0f6ce11409c0a911d4fe6a23f9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1ec63b5883c3481134fd50d5daebc83ecd2e8779"
value:
  usd: 338259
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
  source: "0x4881f67b54944f0f6ce11409c0a911d4fe6a23f9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 345
  has: "(, int price, , , ) = IPriceFeed(priceFeed).latestRoundData();"
  says: "the market's price is the feed's latest answer"
  for: [what, evidence-1]
- id: collateral-price
  source: "0x4881f67b54944f0f6ce11409c0a911d4fe6a23f9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 399
  has: "getPrice(asset.priceFeed),"
  says: "a borrower's collateral is valued at its asset's feed price"
  for: [what, evidence-1, notes]
- id: borrow-gate
  source: "0x4881f67b54944f0f6ce11409c0a911d4fe6a23f9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 993
  has: "if (!isBorrowCollateralized(src)) revert NotCollateralized();"
  says: "withdrawing the base asset into a borrow is allowed when that valuation covers it"
  for: [what, notes]
- id: project
  source: "0x4881f67b54944f0f6ce11409c0a911d4fe6a23f9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 14
  has: "* @author Compound"
  says: "the verified source names Compound"
  for: [project]
- id: coll-feed
  call: "0x3d0bb1ccab520a66e607822fc55bc921738fafe3"
  data: "0x3b3bec2e000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000004eab657b065238aa67c3879f4d71bfdd09c279600000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000b1a2bc2ec5000000000000000000000000000000000000000000000000000000b84c09a3b9300000000000000000000000000000000000000000000000000000c7d713b49da0000000000000000000000000000000000000000000000000000000009184e72a000"
  says: "USDC collateral is priced by the USDC / wstETH feed 0x04eab657, with a borrow factor of 0.8"
  for: [evidence-2, notes]
- id: feed-a
  call: "0x04eab657b065238aa67c3879f4d71bfdd09c2796"
  fn: "priceFeedA()(address)"
  is: "0x77cfa86dd2b09dcb18d50ad85c508ec917e0be2b"
  says: "that feed's numerator is the USDC / ETH feed 0x77cfa86d"
  for: [evidence-2, notes]
- id: feed-a-read
  source: "0x04eab657b065238aa67c3879f4d71bfdd09c2796"
  file: "contracts/pricefeeds/ReverseMultiplicativePriceFeed.sol"
  line: 79
  has: "int256 price = priceA * priceFeedBScale * priceFeedScale / priceB / priceFeedAScale;"
  says: "it returns its first feed's price divided by its second's"
  for: [notes]
- id: usdc-eth-b
  call: "0x77cfa86dd2b09dcb18d50ad85c508ec917e0be2b"
  fn: "priceFeedB()(address)"
  is: "0xc0053f3fbccd593758258334dfce24c2a9a673ad"
  says: "the USDC / ETH feed divides by the Chainlink ETH / USD proxy 0xc0053f3f"
  for: [what, evidence-2, notes]
- id: usdc-eth-div
  source: "0x77cfa86dd2b09dcb18d50ad85c508ec917e0be2b"
  file: "contracts/pricefeeds/ReverseMultiplicativePriceFeed.sol"
  line: 79
  has: "int256 price = priceA * priceFeedBScale * priceFeedScale / priceB / priceFeedAScale;"
  says: "a lower ETH / USD answer gives a higher USDC price"
  for: [what, notes]
- id: coll-agg
  call: "0xc0053f3fbccd593758258334dfce24c2a9a673ad"
  fn: "aggregator()(address)"
  is: "0xad88fc1a810379ef4efbf2d97ede57e306178e5a"
  says: "the ETH / USD proxy reads the aggregator 0xad88fc1a"
  for: [evidence-2, notes]
- id: feed-owner
  call: "0xc0053f3fbccd593758258334dfce24c2a9a673ad"
  fn: "owner()(address)"
  is: "0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca"
  says: "the Chainlink proxy's owner 0x21f73d42 can point it at another aggregator"
  for: [justification, action]
- id: agg-sig
  source: "0xad88fc1a810379ef4efbf2d97ede57e306178e5a"
  file: "src/DualAggregator.sol"
  line: 842
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: agg-quorum
  source: "0xad88fc1a810379ef4efbf2d97ede57e306178e5a"
  file: "src/DualAggregator.sol"
  line: 813
  has: "if (rsLength != s_hotVars.f + 1) {"
  says: "a report carries f + 1 node signatures"
  for: [evidence-2, notes]
- id: agg-bound
  call: "0xad88fc1a810379ef4efbf2d97ede57e306178e5a"
  fn: "minAnswer()(int256)"
  is: 1
  says: "the aggregator accepts any answer down to 1"
  for: [what, notes]
- id: governor
  call: "0x3d0bb1ccab520a66e607822fc55bc921738fafe3"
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
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3d0bb1ccab520a66e607822fc55bc921738fafe3"]
  is: 182871724533081337124
  says: "the market holds 182.87 wstETH"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran at block 26600000: getPrice (line 345) feeds isBorrowCollateralized (993); USDC price divides by ETH/USD, an f+1 ecrecover report (842) with minAnswer 1"
  claims: "06a532e0dce3118605e7a817cc60ae6b1afb9cbbf6e9fa8c92b8e7cd1ac6278e"
related: []
---

## What happens

Compound's wstETH market lends wstETH against collateral it values at Chainlink prices. USDC's price divides by ETH / USD, a report that a committee of node keys signs with ECDSA. A forged low ETH price inflates USDC collateral and lets a borrower withdraw the market's wstETH.

## Evidence

- [getPrice](https://etherscan.io/address/0x4881f67b54944f0f6ce11409c0a911d4fe6a23f9#code) takes each feed's latest answer, and a borrow is allowed when collateral valued at those prices covers it.
- USDC's price divides by the [ETH / USD aggregator](https://etherscan.io/address/0xad88fc1a810379ef4efbf2d97ede57e306178e5a#code)'s answer, a report carrying f + 1 node signatures checked with ECDSA recovery.

## Reviewer notes

### Mechanism

withdraw (line 930) reaches withdrawBase, which lets the base balance go negative (a borrow) only if isBorrowCollateralized passes (line 993). That function values each collateral at getPrice(asset.priceFeed) (line 399); getPrice returns latestRoundData's answer (line 345). USDC's feed 0x04eab657 returns the USDC / ETH feed 0x77cfa86d's price divided by a wstETH / ETH feed (line 79). 0x77cfa86d returns USDC / USD divided by the Chainlink ETH / USD proxy 0xc0053f3f's answer (line 79), over the DualAggregator 0xad88fc1a: a transmitted report needs exactly f + 1 signatures (line 813), each recovered with ecrecover and matched to an active signer (line 842). Its minAnswer is 1, so a forged ETH / USD answer near 1 multiplies USDC's price in wstETH. The USDC / USD leg cannot do this: its aggregator caps answers at 1.05. USDC's supply cap of 10,000,000 bounds the collateral deposited, not its forged value.

### Checks

- Value basis held: what the market holds at block 26,600,000, including 182.87 wstETH (check v-base) and its users' collateral, priced by the scaffold.
- Who can fix it: the feed addresses sit in the implementation's asset configuration, so Compound's timelock 0x6d903f60, which owns the proxy admin, installs an implementation with other feeds; the Chainlink proxy's owner 0x21f73d42 can point its proxy at another aggregator. Either needs a feed whose reports carry post-quantum signatures, which does not exist yet.
- Only USDC's feed was followed to its aggregators; the LRT collateral feeds (rsETH, ezETH, tETH, weETH) were not read.
- The value is the scaffold's priced holdings; wstETH held by the market (182.87, check v-base) may be priced lower or not at all there.
- isSupplyPaused and isWithdrawPaused were false at block 26,600,000 (read, not a check).
- eth_getCode at block 26,600,000: 1,878 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x4881f67b54944f0f6ce11409c0a911d4fe6a23f9
- EIP-1967 admin slot at block 26,600,000: 0x1ec63b5883c3481134fd50d5daebc83ecd2e8779
- Sourcify/Blockscout for 0x3d0bb1ccab520a66e607822fc55bc921738fafe3: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x4881f67b54944f0f6ce11409c0a911d4fe6a23f9: verified, name CometWithExtendedAssetList
- value at block 26,600,000: 0.00 ETH + 6 priced tokens = $338,259

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
