---
id: cometwithextendedassetlist-5d409e56-oracle-committee-price
format: 2
title: "Compound's USDS market lends on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged ETH price lets a borrower take the market's USDS; Compound governance or Chainlink can switch feeds."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5d409e56d886231adaf00c8775665ad0f9897b56"
  name: "CometWithExtendedAssetList"
  project: compound
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d409e56d886231adaf00c8775665ad0f9897b56#code
  proxy_of: "0x9f12a1e87987941daa709297317fc33052fe1830"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0"
value:
  usd: 1830618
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
  source: "0x9f12a1e87987941daa709297317fc33052fe1830"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 345
  has: "(, int price, , , ) = IPriceFeed(priceFeed).latestRoundData();"
  says: "the market's price is the feed's latest answer"
  for: [what, evidence-1]
- id: collateral-price
  source: "0x9f12a1e87987941daa709297317fc33052fe1830"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 399
  has: "getPrice(asset.priceFeed),"
  says: "a borrower's collateral is valued at its asset's feed price"
  for: [what, evidence-1, notes]
- id: borrow-gate
  source: "0x9f12a1e87987941daa709297317fc33052fe1830"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 993
  has: "if (!isBorrowCollateralized(src)) revert NotCollateralized();"
  says: "withdrawing the base asset into a borrow is allowed when that valuation covers it"
  for: [what, notes]
- id: project
  source: "0x9f12a1e87987941daa709297317fc33052fe1830"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 14
  has: "* @author Compound"
  says: "the verified source names Compound"
  for: [project]
- id: coll-feed
  call: "0x5d409e56d886231adaf00c8775665ad0f9897b56"
  data: "0x3b3bec2e000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000c0053f3fbccd593758258334dfce24c2a9a673ad0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000b84c09a3b9300000000000000000000000000000000000000000000000000000c3663566a5800000000000000000000000000000000000000000000000000000ce80612991d0000000000000000000000000000000000000000000000000a968163f0a57b400000"
  says: "WETH collateral is priced by the Chainlink ETH / USD proxy 0xc0053f3f, with a borrow factor of 0.83"
  for: [evidence-2, notes]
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
  fn: "maxAnswer()(int256)"
  is: 95780971304118053647396689196894323976171195136475135
  says: "the aggregator's upper bound on an answer is far above any real price"
  for: [notes]
- id: governor
  call: "0x5d409e56d886231adaf00c8775665ad0f9897b56"
  fn: "governor()(address)"
  is: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  says: "the market's governor is Compound's timelock 0x6d903f60"
  for: [justification]
- id: admin-owner
  call: "0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0"
  fn: "owner()(address)"
  is: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  says: "the proxy admin, which installs an implementation with new feeds, is owned by the timelock"
  for: [justification, action]
- id: v-base
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5d409e56d886231adaf00c8775665ad0f9897b56"]
  is: 1065159840013828995190061
  says: "the market holds 1,065,160 USDS"
  for: [notes]
- id: timelock-admin
  call: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  fn: admin()(address)
  is: "0xefed08b791423c7d7937507cf840e86a7ddc11c1"
  says: "the timelock acts for its admin, Compound's governor 0xefed08b7"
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawBase borrows only if isBorrowCollateralized (line 993) values WETH via getPrice/latestRoundData; feed 0xc0053f3f reads DualAggregator, f+1 ecrecover sigs (813, 842)"
  claims: "eeff506dd57b037b677d79c515fe188fd1de6efbf404bde3626e68ec7a4a34cd"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: forged committee price on a collateral feed; the timelock (owns proxy admin, governor) or the Chainlink proxy owner switches feeds, none PQ yet. Feed-path checks pass; no refusals."
  claims: "6973265b112aafede2afc64a94f630f97a5df2a54c3950848288d2bc81f68c5d"
related: []
---

## What happens

Compound's USDS market lends USDS against collateral it values at Chainlink prices. WETH's price is an ETH / USD report that a committee of node keys signs with ECDSA. A forged report that inflates ETH lets a borrower withdraw the USDS the market holds.

## Evidence

- [getPrice](https://etherscan.io/address/0x9f12a1e87987941daa709297317fc33052fe1830#code) takes each feed's latest answer, and a borrow is allowed when collateral valued at those prices covers it.
- WETH collateral reads the [ETH / USD aggregator](https://etherscan.io/address/0xad88fc1a810379ef4efbf2d97ede57e306178e5a#code), which accepts a report carrying f + 1 node signatures checked with ECDSA recovery.

## Reviewer notes

### Mechanism

withdraw (line 930) reaches withdrawBase, which lets the base balance go negative (a borrow) only if isBorrowCollateralized passes (line 993). That function values each collateral at getPrice(asset.priceFeed) (line 399); getPrice returns latestRoundData's answer (line 345). WETH's feed is the Chainlink ETH / USD proxy 0xc0053f3f itself, over the DualAggregator 0xad88fc1a: a transmitted report needs exactly f + 1 signatures (line 813), each recovered with ecrecover and matched to an active signer (line 842). maxAnswer is about 9.6e52. WETH's supply cap bounds the collateral deposited, not its forged value, so a small deposit at a forged price can borrow the market's USDS.

### Checks

- Value basis held: what the market holds at block 26,738,500, including 1,065,160 USDS (check v-base) and its users' collateral, priced by the scaffold.
- Who can fix it: the feed addresses sit in the implementation's asset configuration, so Compound's timelock 0x6d903f60, which owns the proxy admin, installs an implementation with other feeds; the Chainlink proxy's owner 0x21f73d42 can point its proxy at another aggregator. Either needs a feed whose reports carry post-quantum signatures, which does not exist yet.
- Only WETH's feed was followed to its aggregator; the other collateral feeds were not read.
- isSupplyPaused and isWithdrawPaused were false at block 26,738,500 (read, not a check).
- eth_getCode at block 26,738,500: 1,878 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x9f12a1e87987941daa709297317fc33052fe1830
- EIP-1967 admin slot at block 26,738,500: 0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0
- Sourcify/Blockscout for 0x5d409e56d886231adaf00c8775665ad0f9897b56: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x9f12a1e87987941daa709297317fc33052fe1830: verified, name CometWithExtendedAssetList
- value at block 26,738,500: 0.00 ETH + 9 priced tokens = $1,830,618

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-29: #6541: moved to block 26,738,500. The proxy admin is now 0x6eab7c2e, still owned by the timelock 0x6d903f60, whose admin is now the governor 0xefed08b7. MEDIUM kept, back to candidate.
