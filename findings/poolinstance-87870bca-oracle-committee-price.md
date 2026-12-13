---
id: poolinstance-87870bca-oracle-committee-price
format: 2
title: "Aave lends its reserves on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged price report lets a borrower take the reserves; Aave governance or Chainlink can switch the feed."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  name: "PoolInstance"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2#code
  proxy_of: "0x4295fe69b3e978eb511e4558b4407ad871612fcb"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2f39d218133afab8f2b819b1066c7e434ad94e9e"
value:
  usd: 10009173606
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Switch the price sources to feeds verified with post-quantum signatures once Chainlink offers them."
evidence_level: source
checks:
- id: oracle
  call: "0x2f39d218133afab8f2b819b1066c7e434ad94e9e"
  fn: "getPriceOracle()(address)"
  is: "0x54586be62e3c3580375ae3723c145253060ca0c2"
  says: "the pool's price oracle is AaveOracle 0x54586be6"
  for: [what, evidence-1]
- id: borrow
  source: "0x4295fe69b3e978eb511e4558b4407ad871612fcb"
  file: "lib/aave-v3-origin-private/src/contracts/protocol/pool/Pool.sol"
  line: 239
  has: "oracle: ADDRESSES_PROVIDER.getPriceOracle(),"
  says: "borrow passes that oracle to the borrow logic"
  for: [what]
- id: price
  source: "0x4295fe69b3e978eb511e4558b4407ad871612fcb"
  file: "lib/aave-v3-origin-private/src/contracts/protocol/libraries/logic/GenericLogic.sol"
  line: 101
  has: "vars.assetPrice = IPriceOracleGetter(params.oracle).getAssetPrice("
  says: "a position's collateral and debt are valued at the oracle's prices"
  for: [what, notes]
- id: hf
  source: "0x4295fe69b3e978eb511e4558b4407ad871612fcb"
  file: "lib/aave-v3-origin-private/src/contracts/protocol/libraries/logic/ValidationLogic.sol"
  line: 327
  has: "healthFactor >= HEALTH_FACTOR_LIQUIDATION_THRESHOLD,"
  says: "the health factor computed from those prices is what allows a borrow or withdrawal"
  for: [what, notes]
- id: latest
  source: "0x54586be62e3c3580375ae3723c145253060ca0c2"
  file: "@aave/core-v3/contracts/misc/AaveOracle.sol"
  line: 112
  has: "int256 price = source.latestAnswer();"
  says: "AaveOracle returns the source feed's latest answer as the price"
  for: [what, evidence-1]
- id: project
  source: "0x54586be62e3c3580375ae3723c145253060ca0c2"
  file: "@aave/core-v3/contracts/misc/AaveOracle.sol"
  line: 13
  has: "@author Aave"
  says: "the oracle's verified source names Aave"
  for: [project]
- id: weth-source
  call: "0x54586be62e3c3580375ae3723c145253060ca0c2"
  fn: "getSourceOfAsset(address)(address)"
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: "0x5424384b256154046e9667ddfaaa5e550145215e"
  says: "WETH is priced by the Chainlink ETH / USD proxy 0x5424384b"
  for: [evidence-2, notes]
- id: weth-agg
  call: "0x5424384b256154046e9667ddfaaa5e550145215e"
  fn: "aggregator()(address)"
  is: "0x7c7fdfca295a787ded12bb5c1a49a8d2cc20e3f8"
  says: "the proxy reads the DualAggregator 0x7c7fdfca"
  for: [evidence-2, notes]
- id: ocr-sig
  source: "0x7c7fdfca295a787ded12bb5c1a49a8d2cc20e3f8"
  file: "src/DualAggregator.sol"
  line: 842
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: ocr-quorum
  source: "0x7c7fdfca295a787ded12bb5c1a49a8d2cc20e3f8"
  file: "src/DualAggregator.sol"
  line: 813
  has: "if (rsLength != s_hotVars.f + 1) {"
  says: "a report carries f + 1 node signatures"
  for: [evidence-2, notes]
- id: ocr-transmitter
  source: "0x7c7fdfca295a787ded12bb5c1a49a8d2cc20e3f8"
  file: "src/DualAggregator.sol"
  line: 803
  has: "if (!s_transmitters[msg.sender].active) {"
  says: "only a registered transmitter may submit a report"
  for: [notes]
- id: ocr-max
  call: "0x7c7fdfca295a787ded12bb5c1a49a8d2cc20e3f8"
  fn: "maxAnswer()(int256)"
  is: 95780971304118053647396689196894323976171195136475135
  says: "the aggregator's upper bound on an answer is far above any real price"
  for: [notes]
- id: feed-owner
  call: "0x5424384b256154046e9667ddfaaa5e550145215e"
  fn: "owner()(address)"
  is: "0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca"
  says: "the Chainlink proxy's owner 0x21f73d42 can point it at another aggregator"
  for: [justification, action]
- id: set-sources
  source: "0x54586be62e3c3580375ae3723c145253060ca0c2"
  file: "@aave/core-v3/contracts/misc/AaveOracle.sol"
  line: 64
  has: "function setAssetSources(address[] calldata assets, address[] calldata sources)"
  says: "a pool or asset-listing admin can replace an asset's price source"
  for: [justification, action]
- id: gov-admin
  call: "0xc2aacf6553d20d1e9d78e365aaba8032af9c85b0"
  fn: "isPoolAdmin(address)(bool)"
  args: ["0x5300a1a15135ea4dc7ad5a167152c01efc9b192a"]
  is: true
  says: "Aave's governance executor 0x5300a1a1 is a pool admin"
  for: [justification]
- id: proxy-admin
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "admin()(address)"
  from: "0x2f39d218133afab8f2b819b1066c7e434ad94e9e"
  is: "0x2f39d218133afab8f2b819b1066c7e434ad94e9e"
  says: "the proxy's immutable admin is the PoolAddressesProvider"
  for: [admin, upgradeable]
- id: provider-owner
  call: "0x2f39d218133afab8f2b819b1066c7e434ad94e9e"
  fn: "owner()(address)"
  is: "0x5300a1a15135ea4dc7ad5a167152c01efc9b192a"
  says: "the provider, which can set a new pool implementation, is owned by the governance executor"
  for: [admin, upgradeable, justification]
- id: upgrade-fn
  source: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  file: "@aave/core-v3/contracts/protocol/libraries/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol"
  line: 56
  has: "function upgradeTo(address newImplementation) external ifAdmin {"
  says: "the admin can upgrade the proxy"
  for: [upgradeable]
- id: v-weeth
  call: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbdfa7b7893081b35fb54027489e2bc7a38275129"]
  is: 1327508328186305317827818
  says: "aweETH holds 1,327,508 weETH"
  for: [notes]
- id: v-wsteth
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0b925ed163218f6662a35e0f0371ac234f9e9371"]
  is: 1075657515091559531568258
  says: "awstETH holds 1,075,658 wstETH"
  for: [notes]
- id: v-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"]
  is: 3643914967742
  says: "aWBTC holds 36,439 WBTC"
  for: [notes]
- id: r-fallback
  call: '0x54586be62e3c3580375ae3723c145253060ca0c2'
  fn: getFallbackOracle()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pool's oracle has no fallback oracle
  for:
  - notes
sources:
- who: "skylenet:T-01a26074-f93c-7500-b60e-dcbc2f01b310"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at 26,600,000; the borrow path values collateral at a Chainlink answer accepted on f+1 ECDSA signatures, no guard bounds it, the feed is switchable by governance: MEDIUM"
  claims: "d2faf0d2877c4516d64f39d89d1d899343d6c0ccf460f751aafe74756b78837c"
related: []
---

## What happens

Aave's main pool lends its reserves against collateral it values at Chainlink prices. Each price is a report that a committee of node keys signs with ECDSA. A forged report that inflates a collateral price lets a borrower draw the reserves the aTokens hold.

## Evidence

- [AaveOracle](https://etherscan.io/address/0x54586be62e3c3580375ae3723c145253060ca0c2#code), the pool's oracle, returns each source feed's latest answer as the price.
- WETH's source reads the [ETH / USD aggregator](https://etherscan.io/address/0x7c7fdfca295a787ded12bb5c1a49a8d2cc20e3f8#code), which accepts a report carrying f + 1 node signatures checked with ECDSA recovery.

## Reviewer notes

### Mechanism

Pool.borrow (Pool.sol line 239) passes ADDRESSES_PROVIDER.getPriceOracle(), AaveOracle 0x54586be6, to BorrowLogic. ValidationLogic.validateBorrow and validateHealthFactor (line 327) call GenericLogic.calculateUserAccountData, which values every collateral and debt reserve with getAssetPrice (GenericLogic.sol line 101). AaveOracle.getAssetPrice returns source.latestAnswer() (line 112). WETH's source is the Chainlink EACAggregatorProxy 0x5424384b over DualAggregator 0x7c7fdfca. Its transmit path accepts a report from a registered transmitter (line 803) with exactly f + 1 signatures (line 813), each recovered with ecrecover and matched to an active signer (line 842). The aggregator's maxAnswer is about 9.6e52, so it bounds nothing. A forged report that sets a high collateral price lets one borrower take the reserves; one that sets a low price makes healthy positions liquidatable.

### Checks

- Value basis escrow: the priced underlying tokens held by the aTokens of the pool's reserves at block 26,600,000, read with getReserveData and balanceOf and priced as the scaffold prices a holding: $10,009,173,606. The largest are weETH, wstETH and WBTC (checks v-weeth, v-wsteth, v-wbtc). Unpriced reserves are not counted. Borrow caps limit each reserve's total debt, not one borrower's share.
- Who can fix it: Aave's governance executor 0x5300a1a1 is a pool admin and can call setAssetSources (AaveOracle line 64); the Chainlink proxy's owner 0x21f73d42 can point WETH's proxy at another aggregator. Either needs a feed whose reports carry post-quantum signatures, which does not exist yet.
- Only WETH's source was followed to its aggregator; the other reserves' sources were not read one by one.
- EIP-1967 implementation slot at block 26,600,000: 0x4295fe69b3e978eb511e4558b4407ad871612fcb
- The proxy keeps its admin in an immutable: admin() called from the PoolAddressesProvider returns the provider, whose owner is the governance executor.
- value held at block 26,600,000 by the pool itself: 0.00 ETH + 6 priced tokens = $842
- Review (#1365): an inflated collateral price lets a borrower draw any reserve up to its liquidity and cap; a deflated one makes positions liquidatable. Nothing bounds it: no fallback oracle (r-fallback), capped LST adapters cap only the exchange rate, not the ETH / USD base, and pauses come after the fact. Governance (0x5300a1a1) or the feed's owner can switch feeds; MEDIUM holds.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-10: confirmed MEDIUM for #1365.
