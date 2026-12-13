---
id: poolinstance-4e033931-oracle-committee-price
format: 2
title: "Aave's Lido pool lends on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged ETH price report lets a borrower take the reserves; Aave governance or Chainlink can switch the feed."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x4e033931ad43597d96d6bcc25c280717730b58b1"
  name: "PoolInstance"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4e033931ad43597d96d6bcc25c280717730b58b1#code
  proxy_of: "0x13fa6017a1d0479ad3117e7e80b785cc1372d0f3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xcfbf336fe147d643b9cb705648500e101504b16d"
value:
  usd: 77642865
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
  call: "0xcfbf336fe147d643b9cb705648500e101504b16d"
  fn: "getPriceOracle()(address)"
  is: "0xe3c061981870c0c7b1f3c4f4bb36b95f1f260be6"
  says: "the pool's price oracle is AaveOracle 0xe3c06198"
  for: [what, evidence-1]
- id: borrow
  source: "0x13fa6017a1d0479ad3117e7e80b785cc1372d0f3"
  file: "lib/aave-v3-origin-private/src/contracts/protocol/pool/Pool.sol"
  line: 239
  has: "oracle: ADDRESSES_PROVIDER.getPriceOracle(),"
  says: "borrow passes that oracle to the borrow logic"
  for: [what]
- id: price
  source: "0x13fa6017a1d0479ad3117e7e80b785cc1372d0f3"
  file: "lib/aave-v3-origin-private/src/contracts/protocol/libraries/logic/GenericLogic.sol"
  line: 101
  has: "vars.assetPrice = IPriceOracleGetter(params.oracle).getAssetPrice("
  says: "a position's collateral and debt are valued at the oracle's prices"
  for: [what, notes]
- id: hf
  source: "0x13fa6017a1d0479ad3117e7e80b785cc1372d0f3"
  file: "lib/aave-v3-origin-private/src/contracts/protocol/libraries/logic/ValidationLogic.sol"
  line: 327
  has: "healthFactor >= HEALTH_FACTOR_LIQUIDATION_THRESHOLD,"
  says: "the health factor computed from those prices is what allows a borrow or withdrawal"
  for: [what, notes]
- id: latest
  source: "0xe3c061981870c0c7b1f3c4f4bb36b95f1f260be6"
  file: "src/core/contracts/misc/AaveOracle.sol"
  line: 109
  has: "int256 price = source.latestAnswer();"
  says: "AaveOracle returns the source's latest answer as the price"
  for: [what, evidence-1]
- id: project
  source: "0xe3c061981870c0c7b1f3c4f4bb36b95f1f260be6"
  file: "src/core/contracts/misc/AaveOracle.sol"
  line: 13
  has: "@author Aave"
  says: "the oracle's verified source names Aave"
  for: [project]
- id: coll-source
  call: "0xe3c061981870c0c7b1f3c4f4bb36b95f1f260be6"
  fn: "getSourceOfAsset(address)(address)"
  args: ["0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"]
  is: "0xe1d97bf61901b075e9626c8a2340a7de385861ef"
  says: "wstETH is priced by the adapter 0xe1d97bf6 (Capped wstETH / stETH(ETH) / USD)"
  for: [evidence-2, notes]
- id: base-feed
  call: "0xe1d97bf61901b075e9626c8a2340a7de385861ef"
  fn: "BASE_TO_USD_AGGREGATOR()(address)"
  is: "0x5424384b256154046e9667ddfaaa5e550145215e"
  says: "the adapter's ETH price comes from the Chainlink ETH / USD proxy 0x5424384b"
  for: [evidence-2, notes]
- id: base-uncapped
  source: "0xe1d97bf61901b075e9626c8a2340a7de385861ef"
  file: "src/contracts/PriceCapAdapterBase.sol"
  line: 127
  has: "int256 basePrice = BASE_TO_USD_AGGREGATOR.latestAnswer();"
  says: "the adapter takes the ETH price as reported"
  for: [what, notes]
- id: ratio-cap
  source: "0xe1d97bf61901b075e9626c8a2340a7de385861ef"
  file: "src/contracts/PriceCapAdapterBase.sol"
  line: 137
  has: "currentRatio = maxRatio;"
  says: "the cap limits only the staking ratio, not the ETH price"
  for: [notes]
- id: eth-agg
  call: "0x5424384b256154046e9667ddfaaa5e550145215e"
  fn: "aggregator()(address)"
  is: "0x7c7fdfca295a787ded12bb5c1a49a8d2cc20e3f8"
  says: "the ETH / USD proxy reads the OCR aggregator 0x7c7fdfca"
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
  source: "0xe3c061981870c0c7b1f3c4f4bb36b95f1f260be6"
  file: "src/core/contracts/misc/AaveOracle.sol"
  line: 64
  has: "function setAssetSources("
  says: "a pool or asset-listing admin can replace an asset's price source"
  for: [justification, action]
- id: gov-admin
  call: "0x013e2c7567b6231e865bb9273f8c7656103611c0"
  fn: "isPoolAdmin(address)(bool)"
  args: ["0x5300a1a15135ea4dc7ad5a167152c01efc9b192a"]
  is: true
  says: "Aave's governance executor 0x5300a1a1 is a pool admin"
  for: [justification]
- id: proxy-admin
  call: "0x4e033931ad43597d96d6bcc25c280717730b58b1"
  fn: "admin()(address)"
  from: "0xcfbf336fe147d643b9cb705648500e101504b16d"
  is: "0xcfbf336fe147d643b9cb705648500e101504b16d"
  says: "the proxy's immutable admin is the PoolAddressesProvider"
  for: [admin, upgradeable]
- id: provider-owner
  call: "0xcfbf336fe147d643b9cb705648500e101504b16d"
  fn: "owner()(address)"
  is: "0x5300a1a15135ea4dc7ad5a167152c01efc9b192a"
  says: "the provider, which can set a new pool implementation, is owned by the governance executor"
  for: [admin, upgradeable, justification]
- id: upgrade-fn
  source: "0x4e033931ad43597d96d6bcc25c280717730b58b1"
  file: "src/contracts/misc/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol"
  line: 56
  has: "function upgradeTo(address newImplementation) external ifAdmin {"
  says: "the admin can upgrade the proxy"
  for: [upgradeable]
- id: v-coll
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc035a7cf15375ce2706766804551791ad035e0c2"]
  is: 14569416269568713477871
  says: "the wstETH aToken holds 14,569 wstETH"
  for: [notes]
- id: r-fallback
  call: '0xe3c061981870c0c7b1f3c4f4bb36b95f1f260be6'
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
  claims: "9d8066756c72a12360af9ba808dbd5a76ffffa6e9d2ba1fe2cfe31b202cd3d2e"
related: []
---

## What happens

Aave's Lido pool lends its reserves against collateral it values at Chainlink prices. wstETH's price multiplies a capped staking ratio by Chainlink's ETH / USD, a report a committee of node keys signs with ECDSA. A forged ETH price inflates wstETH collateral and lets a borrower take the reserves.

## Evidence

- [AaveOracle](https://etherscan.io/address/0xe3c061981870c0c7b1f3c4f4bb36b95f1f260be6#code), the pool's oracle, returns each source's latest answer as the price.
- wstETH's [price adapter](https://etherscan.io/address/0xe1d97bf61901b075e9626c8a2340a7de385861ef#code) caps only the staking ratio and takes ETH / USD from an [OCR aggregator](https://etherscan.io/address/0x7c7fdfca295a787ded12bb5c1a49a8d2cc20e3f8#code) that accepts f + 1 ECDSA node signatures.

## Reviewer notes

### Mechanism

Pool.borrow (Pool.sol line 239) passes ADDRESSES_PROVIDER.getPriceOracle(), AaveOracle 0xe3c06198, to BorrowLogic. ValidationLogic.validateHealthFactor (line 327) uses GenericLogic.calculateUserAccountData, which values every reserve with getAssetPrice (GenericLogic.sol line 101). AaveOracle.getAssetPrice returns source.latestAnswer() (line 109). wstETH's source 0xe1d97bf6 multiplies the staking ratio, capped by a growth limit (line 137), by BASE_TO_USD_AGGREGATOR.latestAnswer() (line 127), which is not capped. That proxy, 0x5424384b, reads OCR aggregator 0x7c7fdfca, which accepts a transmitted report with exactly f + 1 signatures (line 813), each recovered with ecrecover and matched to an active signer (line 842). maxAnswer is about 9.6e52. A forged high ETH price overvalues wstETH collateral and lets a borrower draw the stablecoin reserves; a forged low one makes healthy positions liquidatable.

### Checks

- Value basis escrow: the priced underlying tokens held by the aTokens of the pool's reserves at block 26,600,000, read with getReserveData and balanceOf and priced as the scaffold prices a holding: $77,642,865. The largest are GHO ($46.6M) and wstETH (check v-coll). Unpriced reserves are not counted.
- Who can fix it: Aave's governance executor 0x5300a1a1 is a pool admin and can call setAssetSources (AaveOracle line 64); the Chainlink proxy's owner 0x21f73d42 can point the ETH / USD proxy at another aggregator. Either needs a feed whose reports carry post-quantum signatures, which does not exist yet.
- Only wstETH's source was followed to its aggregator; the other reserves' sources were not read one by one.
- The proxy keeps its admin in an immutable: admin() called from the PoolAddressesProvider returns the provider, whose owner is the governance executor.
- EIP-1967 implementation slot at block 26,600,000: 0x13fa6017a1d0479ad3117e7e80b785cc1372d0f3
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Review (#1365): an inflated collateral price lets a borrower draw any reserve up to its liquidity and cap; a deflated one makes positions liquidatable. Nothing bounds it: no fallback oracle (r-fallback), capped LST adapters cap only the exchange rate, not the ETH / USD base, and pauses come after the fact. Governance (0x5300a1a1) or the feed's owner can switch feeds; MEDIUM holds.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-10: confirmed MEDIUM for #1365.
