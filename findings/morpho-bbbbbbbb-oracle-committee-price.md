---
id: morpho-bbbbbbbb-oracle-committee-price
format: 2
title: "Morpho Blue lends on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged BTC price lets a borrower take a market's USDC; a market's oracle is fixed, so lenders must move."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  name: "Morpho"
  project: morpho
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcba28b38103307ec8da98377fff9816c164f9afa"
value:
  usd: 1878060466
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Tell lenders to move to markets whose oracles read post-quantum signed prices once Chainlink offers them."
evidence_level: source
checks:
- id: health-price
  source: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  file: "src/Morpho.sol"
  line: 518
  has: "uint256 collateralPrice = IOracle(marketParams.oracle).price();"
  says: "a borrower's health reads the price from the market's own oracle"
  for: [what, evidence-1]
- id: max-borrow
  source: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  file: "src/Morpho.sol"
  line: 535
  has: "uint256 maxBorrow = uint256(position[id][borrower].collateral).mulDivDown(collateralPrice, ORACLE_PRICE_SCALE)"
  says: "the collateral is valued at that price"
  for: [what, evidence-1, notes]
- id: borrow-gate
  source: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  file: "src/Morpho.sol"
  line: 258
  has: "require(_isHealthy(marketParams, id, onBehalf), ErrorsLib.INSUFFICIENT_COLLATERAL);"
  says: "a borrow goes through when that value covers it"
  for: [what, evidence-1, notes]
- id: market-fixed
  source: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  file: "src/Morpho.sol"
  lines: [154, 158]
  has: "idToMarketParams[id] = marketParams;"
  says: "a market's parameters, its oracle among them, are written once when it is created"
  for: [what, justification, notes]
- id: project
  source: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  file: "src/Morpho.sol"
  line: 35
  has: "/// @author Morpho Labs"
  says: "the verified source names Morpho Labs"
  for: [project]
- id: market-params
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x2c3c915764d65c9a2d91c36d56fbc42d69e979335320169b3df63bf92789e2c8883fcc64"
  is: "0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf000000000000000000000000a6d6950c9f177f1de7f7757fb33539e3ec60182a000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000bef55718ad60000"
  says: "market 0x64d65c9a lends USDC against cbBTC, priced by the oracle 0xa6d6950c, at an LLTV of 0.86"
  for: [what, evidence-2, notes]
- id: market-totals
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x5c60e39a64d65c9a2d91c36d56fbc42d69e979335320169b3df63bf92789e2c8883fcc64"
  is: "0x0000000000000000000000000000000000000000000000000000e1fca0f358b500000000000000000000000000000000000000000000000c366c9f7bb8ff8cc30000000000000000000000000000000000000000000000000000be9663726f6100000000000000000000000000000000000000000000000a298b2b276e3dbeef000000000000000000000000000000000000000000000000000000006b1aa4230000000000000000000000000000000000000000000000000000000000000000"
  says: "the market has 248,475,148 USDC supplied and 209,553,122 USDC borrowed"
  for: [notes]
- id: oracle-feed
  call: "0xa6d6950c9f177f1de7f7757fb33539e3ec60182a"
  fn: "BASE_FEED_1()(address)"
  is: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  says: "the oracle's base feed is the Chainlink BTC / USD proxy 0xf4030086"
  for: [what, evidence-2, notes]
- id: oracle-quote
  call: "0xa6d6950c9f177f1de7f7757fb33539e3ec60182a"
  fn: "QUOTE_FEED_1()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the oracle has no quote feed: USDC counts as one dollar"
  for: [notes]
- id: oracle-immutable
  source: "0xa6d6950c9f177f1de7f7757fb33539e3ec60182a"
  file: "src/morpho-chainlink/MorphoChainlinkOracleV2.sol"
  line: 36
  has: "AggregatorV3Interface public immutable BASE_FEED_1;"
  says: "the oracle's feed cannot be changed"
  for: [justification, notes]
- id: oracle-price
  source: "0xa6d6950c9f177f1de7f7757fb33539e3ec60182a"
  file: "src/morpho-chainlink/MorphoChainlinkOracleV2.sol"
  line: 146
  has: "BASE_VAULT.getAssets(BASE_VAULT_CONVERSION_SAMPLE) * BASE_FEED_1.getPrice() * BASE_FEED_2.getPrice(),"
  says: "the oracle's price is proportional to the base feed's answer"
  for: [what, evidence-2]
- id: feed-read
  source: "0xa6d6950c9f177f1de7f7757fb33539e3ec60182a"
  file: "src/morpho-chainlink/libraries/ChainlinkDataFeedLib.sol"
  line: 23
  has: "(, int256 answer,,,) = feed.latestRoundData();"
  says: "it takes the feed's latest answer"
  for: [what, notes]
- id: feed-agg
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "aggregator()(address)"
  is: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  says: "the BTC / USD proxy reads the OCR aggregator 0x4a3411ac"
  for: [evidence-2, notes]
- id: agg-sig
  source: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: agg-quorum
  source: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report carries f + 1 node signatures"
  for: [evidence-2, notes]
- id: agg-bound
  call: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  fn: "maxAnswer()(int256)"
  is: 95780971304118053647396689196894323976171195136475135
  says: "the aggregator's upper bound on an answer is far above any real price"
  for: [notes]
- id: feed-owner
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "owner()(address)"
  is: "0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca"
  says: "the Chainlink proxy's owner 0x21f73d42 can point it at another aggregator"
  for: [justification, action, notes]
- id: v-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"]
  is: 131034199221236
  says: "Morpho holds 131,034,199 USDC across its markets"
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
  note: "tools/verify_card.py, another model, from --prepare: borrow needs _isHealthy at oracle price (Morpho.sol:258,518,535); oracle scales immutable BASE_FEED_1, Chainlink BTC/USD, whose OCR aggregator takes f+1 ecrecover sigs (OCR2Aggregator:665,677)"
  claims: "2355b1d500307e7883607b93d783979272ad0a39afd9b8f08cd13559c00bdd3e"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Borrow health reads the market oracle (Morpho.sol:518,535); oracle scales the OCR BTC/USD answer, ecrecover over f+1 signatures (OCR2Aggregator.sol:665,677); $1,878,060,466 and 38.9M idle USDC recomputed."
  claims: "958459592adeabdb42d549299e3eddeb0d293b7bb0cce706e407e1ea0213bcb1"
related:
- morpho-bbbbbbbb-authorization-signature
- morpho-bbbbbbbb-oracle-committee-price-strusd
- morpho-bbbbbbbb-oracle-committee-price-xrp
- morpho-bbbbbbbb-oracle-committee-price-nopal
- morpho-bbbbbbbb-oracle-committee-price-lbtc
- morpho-bbbbbbbb-oracle-committee-price-etrusd
- morpho-bbbbbbbb-oracle-committee-price-nalpha
- morpho-bbbbbbbb-oracle-committee-price-trusd
- morpho-bbbbbbbb-oracle-committee-price-wbtc-lbtc
- morpho-bbbbbbbb-oracle-committee-price-ngi
- morpho-bbbbbbbb-oracle-committee-price-syzusd
---

## What happens

Morpho's cbBTC / USDC market lends USDC against cbBTC valued by an oracle that reads Chainlink's BTC / USD report, which a committee of node keys signs with ECDSA. A forged high BTC price lets a borrower withdraw the market's USDC. A market's oracle is fixed when it is created.

## Evidence

- [_isHealthy](https://etherscan.io/address/0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb#code) values a borrower's collateral at the market oracle's price, and a borrow needs that value to cover it.
- The market's [oracle](https://etherscan.io/address/0xa6d6950c9f177f1de7f7757fb33539e3ec60182a#code) scales the [BTC / USD aggregator](https://etherscan.io/address/0x4a3411ac2948b33c69666b35cc6d055b27ea84f1#code)'s answer, which needs f + 1 node signatures checked with ECDSA.

## Reviewer notes

### Mechanism

borrow (line 235) requires _isHealthy (line 258), which reads IOracle(marketParams.oracle).price() (line 518) and lets a position borrow up to collateral times that price times the LLTV (line 535). Market 0x64d65c9a (USDC lent against cbBTC, LLTV 0.86) uses the MorphoChainlinkOracleV2 0xa6d6950c, whose price is its base feed's answer scaled by an immutable factor (lines 36, 146); its quote feed and vaults are empty, so USDC counts as one dollar. The base feed is Chainlink's BTC / USD proxy 0xf4030086 over OCR aggregator 0x4a3411ac: a transmitted report needs exactly f + 1 signatures (line 665), each recovered with ecrecover and matched to an active signer (line 677); maxAnswer is about 9.6e52. A small cbBTC deposit valued at a forged BTC price borrows the market's idle USDC; a forged low price also lets liquidate (line 361) seize healthy positions' collateral.

### Checks

- Value basis held: what Morpho holds at block 26,600,000 across all its markets, priced by the scaffold, including 131,034,199 USDC (check v-usdc). This market's idle USDC is about 38.9 million (supplied minus borrowed, check market-totals); other markets whose oracles read Chainlink are reached the same way, and only this one was followed.
- Who can fix it: a market's parameters, its oracle among them, are written once in createMarket (lines 154-158) and Morpho's owner cannot change them; the oracle's feeds are immutable. Lenders can withdraw their idle supply and move to a new market with another oracle, and Chainlink's proxy owner 0x21f73d42 can point BTC / USD at another aggregator. Either needs a feed whose reports carry post-quantum signatures, which does not exist yet. Rated MEDIUM as a new deployment users move to; a reviewer may weigh that borrowed supply can leave only as loans are repaid.
- A different issue of this contract, ECDSA-signed authorizations, has its own card under another pattern.
- eth_getCode at block 26,600,000: 15,623 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xcba28b38103307ec8da98377fff9816c164f9afa
- Sourcify/Blockscout for 0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb: verified, name Morpho
- value at block 26,600,000: the priced tokens it holds, EURC and the syrup tokens now among them = $1,878,060,466

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-26: value recounted with the prices of #5500.
