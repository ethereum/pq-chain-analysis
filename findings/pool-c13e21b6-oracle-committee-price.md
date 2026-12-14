---
id: pool-c13e21b6-oracle-committee-price
format: 2
title: "Spark lends its reserves on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "Forging two of three oracle networks' reports lets a borrower take the reserves; Spark governance can switch the feed."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xc13e21b648a5ee794902342038ff3adab66be987"
  name: "Pool"
  project: spark
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc13e21b648a5ee794902342038ff3adab66be987#code
  proxy_of: "0x5ae329203e00f76891094dcfedd5aca082a50e1b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x02c3ea4e34c0cbd694d2adfa2c690eecbc1793ee"
value:
  usd: 2736030382
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Switch the price sources to feeds verified with post-quantum signatures once the oracle networks offer them."
evidence_level: source
checks:
- id: oracle
  call: "0x02c3ea4e34c0cbd694d2adfa2c690eecbc1793ee"
  fn: "getPriceOracle()(address)"
  is: "0x8105f69d9c41644c6a0803fda7d03aa70996cfd9"
  says: "the pool's price oracle is AaveOracle 0x8105f69d"
  for: [what, evidence-1]
- id: borrow
  source: "0x5ae329203e00f76891094dcfedd5aca082a50e1b"
  file: "lib/sparklend-v1-core/contracts/protocol/pool/Pool.sol"
  line: 241
  has: "oracle: ADDRESSES_PROVIDER.getPriceOracle(),"
  says: "borrow passes that oracle to the borrow logic"
  for: [what]
- id: price
  source: "0x5ae329203e00f76891094dcfedd5aca082a50e1b"
  file: "lib/sparklend-v1-core/contracts/protocol/libraries/logic/GenericLogic.sol"
  line: 119
  has: "IPriceOracleGetter(params.oracle).getAssetPrice(vars.currentReserveAddress);"
  says: "a position's collateral and debt are valued at the oracle's prices"
  for: [what, notes]
- id: hf
  source: "0x5ae329203e00f76891094dcfedd5aca082a50e1b"
  file: "lib/sparklend-v1-core/contracts/protocol/libraries/logic/ValidationLogic.sol"
  line: 572
  has: "healthFactor >= HEALTH_FACTOR_LIQUIDATION_THRESHOLD,"
  says: "the health factor computed from those prices is what allows a borrow or withdrawal"
  for: [what, notes]
- id: latest
  source: "0x8105f69d9c41644c6a0803fda7d03aa70996cfd9"
  file: "lib/aave-v3-core/contracts/misc/AaveOracle.sol"
  line: 112
  has: "int256 price = source.latestAnswer();"
  says: "the oracle returns the source's latest answer as the price"
  for: [what, evidence-1]
- id: weth-source
  call: "0x8105f69d9c41644c6a0803fda7d03aa70996cfd9"
  fn: "getSourceOfAsset(address)(address)"
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"
  says: "WETH is priced by the aggregated ETH / USD feed 0x2750e4cb"
  for: [evidence-1, evidence-2, notes]
- id: wsteth-src
  call: "0x8105f69d9c41644c6a0803fda7d03aa70996cfd9"
  fn: "getSourceOfAsset(address)(address)"
  args: ["0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"]
  is: "0xe98d51fa014c7ed68018dbfe6347de9c3f39ca39"
  says: "wstETH is priced by 0xe98d51fa"
  for: [notes]
- id: wsteth-eth
  call: "0xe98d51fa014c7ed68018dbfe6347de9c3f39ca39"
  fn: "ethSource()(address)"
  is: "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"
  says: "wstETH's source takes its ETH price from the same aggregated feed"
  for: [notes]
- id: median
  source: "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"
  file: "contracts/OracleAggregator.sol"
  line: 71
  has: "value = NumericArrayLib.pickMedian(values);"
  says: "the feed returns the median of the networks that answer"
  for: [what, evidence-2, justification]
- id: legs
  source: "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"
  file: "contracts/OracleAggregator.sol"
  lines: [57, 59]
  has: "_safeLatestRoundData(redstone());"
  says: "the three legs are Chronicle, Chainlink and RedStone"
  for: [evidence-2, notes]
- id: immutable
  source: "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"
  file: "contracts/OracleAggregator.sol"
  line: 19
  has: "There are no in-contract authorization mechanisms for admin wallets."
  says: "the feed has no admin; a change is a new feed"
  for: [notes]
- id: chronicle
  call: "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"
  fn: "chronicle()(address)"
  is: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  says: "the Chronicle leg is Chronicle_ETH_USD_3"
  for: [evidence-2, notes]
- id: chronicle-sig
  source: "0x46ef0071b1e2ff6b42d36e5a177ea43ae5917f4e"
  file: "src/Scribe.sol"
  line: 212
  has: "bool ok = aggPubKey.toAffine().verifySignature("
  says: "Chronicle checks an aggregated secp256k1 Schnorr signature of its feeds"
  for: [evidence-2, notes]
- id: chainlink
  call: "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"
  fn: "chainlink()(address)"
  is: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  says: "the Chainlink leg is the ETH / USD proxy"
  for: [evidence-2, notes]
- id: chainlink-agg
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: "aggregator()(address)"
  is: "0x7d4e742018fb52e48b08be73d041c18b21de6fb5"
  says: "it reads the OCR2 aggregator 0x7d4e7420"
  for: [notes]
- id: chainlink-sig
  source: "0x7d4e742018fb52e48b08be73d041c18b21de6fb5"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "Chainlink nodes' report signatures are checked with ECDSA recovery"
  for: [evidence-2, notes]
- id: redstone
  call: "0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6"
  fn: "redstone()(address)"
  is: "0x67f6838e58859d612e4ddf04da396d6dabb66dc4"
  says: "the RedStone leg is the RedStone ETH feed"
  for: [evidence-2, notes]
- id: redstone-adapter
  call: "0x67f6838e58859d612e4ddf04da396d6dabb66dc4"
  fn: "getPriceFeedAdapter()(address)"
  is: "0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c"
  says: "it reads RedStone's multi-feed adapter, which stores prices from ECDSA-signed data packages"
  for: [notes]
- id: set-sources
  source: "0x8105f69d9c41644c6a0803fda7d03aa70996cfd9"
  file: "lib/aave-v3-core/contracts/misc/AaveOracle.sol"
  line: 64
  has: "function setAssetSources(address[] calldata assets, address[] calldata sources)"
  says: "a pool or asset-listing admin can replace an asset's price source"
  for: [justification, action]
- id: gov-admin
  call: "0xda135cd78a086025bcdc87b038a1c462032b510c"
  fn: "isPoolAdmin(address)(bool)"
  args: ["0x3300f198988e4c9c63f75df86de36421f06af8c4"]
  is: true
  says: "the provider's owner 0x3300f198 is a pool admin"
  for: [justification]
- id: proxy-admin
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "admin()(address)"
  from: "0x02c3ea4e34c0cbd694d2adfa2c690eecbc1793ee"
  is: "0x02c3ea4e34c0cbd694d2adfa2c690eecbc1793ee"
  says: "the proxy's immutable admin is the PoolAddressesProvider"
  for: [admin, upgradeable]
- id: provider-owner
  call: "0x02c3ea4e34c0cbd694d2adfa2c690eecbc1793ee"
  fn: "owner()(address)"
  is: "0x3300f198988e4c9c63f75df86de36421f06af8c4"
  says: "the provider, which can set a new pool implementation, is owned by 0x3300f198"
  for: [admin, upgradeable, justification]
- id: upgrade-fn
  source: "0xc13e21b648a5ee794902342038ff3adab66be987"
  file: "lib/aave-v3-core/contracts/protocol/libraries/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol"
  line: 56
  has: "function upgradeTo(address newImplementation) external ifAdmin {"
  says: "the admin can upgrade the proxy"
  for: [upgradeable]
- id: v-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db"]
  is: 136180634668934968411132
  says: "the WETH aToken holds 136,181 WETH"
  for: [notes]
- id: v-wsteth
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x12b54025c112aa61face2cdb7118740875a566e9"]
  is: 1077568289818627436000660
  says: "the wstETH aToken holds 1,077,568 wstETH"
  for: [notes]
- id: usdc-fixed
  call: "0x8105f69d9c41644c6a0803fda7d03aa70996cfd9"
  fn: "getSourceOfAsset(address)(address)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: "0x42a03f81dd8a1cecd746dc262e4d1cd9fd39f777"
  says: "USDC is priced by 0x42a03f81"
  for: [notes]
- id: usdc-price
  call: "0x42a03f81dd8a1cecd746dc262e4d1cd9fd39f777"
  fn: "latestAnswer()(int256)"
  is: 100000000
  says: "which answers a fixed 1.00 (a FixedPriceOracle)"
  for: [notes]
- id: registry
  ref: "https://github.com/sparkdotfi/spark-address-registry/blob/494f592c4522ec6571164416a1f1828f345b1a58/src/SparkLend.sol"
  says: "Spark's own address registry lists this address as SparkLend's POOL, and 0x8105f69d as its AAVE_ORACLE"
  for: [project]
- id: spark-proxy
  ref: "https://github.com/sparkdotfi/spark-address-registry/blob/494f592c4522ec6571164416a1f1828f345b1a58/src/Ethereum.sol"
  says: "Spark's registry lists 0x3300f198 as SPARK_PROXY and 0xbe8e3e36 as Sky's PAUSE_PROXY"
  for: [notes]
- id: pause-ward
  call: "0x3300f198988e4c9c63f75df86de36421f06af8c4"
  fn: "wards(address)(uint256)"
  args: ["0xbe8e3e3618f7474f8cb1d074a26affef007e98fb"]
  is: 1
  says: "Sky's pause proxy, as Spark's registry names it, is a ward of the Spark proxy"
  for: [notes]
- id: subproxy
  source: "0x3300f198988e4c9c63f75df86de36421f06af8c4"
  file: "src/SubProxy.sol"
  line: 74
  has: "function exec(address target, bytes calldata args) external payable auth returns (bytes memory out) {"
  says: "the provider's owner is a SubProxy that acts for whoever its wards are"
  for: [notes]
- id: team-provider
  call: '0xc13e21b648a5ee794902342038ff3adab66be987'
  fn: ADDRESSES_PROVIDER()(address)
  is: '0x02c3ea4e34c0cbd694d2adfa2c690eecbc1793ee'
  says: the pool's addresses provider
  for:
  - project
- id: team-market
  call: '0x02c3ea4e34c0cbd694d2adfa2c690eecbc1793ee'
  fn: getMarketId()(string)
  is: Spark Protocol
  says: the addresses provider names its market Spark Protocol on chain
  for:
  - project
sources:
- who: "skylenet:T-01a26074-f93c-7500-b60e-dcbc2f01b310"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26175-2539-760f-a485-88c5929eb6bd, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: the pool values collateral at AaveOracle prices, WETH and wstETH read the immutable median feed of Chronicle, Chainlink and RedStone, each signing with secp256k1 keys, and a pool admin can repoint sources. Team named from Spark's own registry. No other card covers this address."
  claims: "7ded444a83740967c4b0853011b9136002d7de48829b8fb8d5d83ff67c98b3d4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block; the new team checks back contract.project from the verified source or the chain, and the card is otherwise unchanged."
  claims: "e83a2004e3e27b1441d42b1a503313021bafed2b667815aa3f50ce9a46c7b31d"
related: []
---

## What happens

Spark's lending pool values WETH and wstETH collateral at the median ETH price of Chronicle, Chainlink and RedStone, each a report its committee signs with secp256k1 keys. Forging two of the three networks' reports inflates the collateral and lets a borrower take the reserves.

## Evidence

- The pool's [oracle](https://etherscan.io/address/0x8105f69d9c41644c6a0803fda7d03aa70996cfd9#code) returns each source's latest answer; WETH's source is an [aggregated feed](https://etherscan.io/address/0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6#code).
- [pickMedian](https://etherscan.io/address/0x2750e4cb635af1fccfb10c0ea54b5b5bfc2759b6#code) takes the median of Chronicle, Chainlink and RedStone; each checks its nodes' secp256k1 signatures.

## Reviewer notes

### Mechanism

Pool.borrow (Pool.sol line 241) passes AaveOracle 0x8105f69d to the borrow logic; ValidationLogic (line 572) requires the health factor that GenericLogic computes from getAssetPrice (line 119). AaveOracle returns source.latestAnswer() (line 112). WETH's source and wstETH's ethSource are the aggregated feed 0x2750e4cb, which reads Chronicle_ETH_USD_3 (Schnorr over aggregated secp256k1 keys, Scribe.sol line 212), Chainlink's OCR2 aggregator 0x7d4e7420 (ECDSA, line 677) and RedStone's adapter 0xd72a6ba4 (ECDSA data packages), and returns the median of those that answer (line 71). USDC, which can be borrowed against them, is priced at a fixed 1.00. A forged high ETH price from two networks, or from one while another goes stale, overvalues the collateral and lets a borrower draw the stablecoin reserves.

### Checks

- Value basis escrow: the priced underlying tokens held by the aTokens of the pool's reserves at block 26,600,000, read with getReserveData and balanceOf and priced as the scaffold prices a holding: $2,736,030,382. The largest are wstETH and WETH (checks v-wsteth, v-weth).
- The median is the bound: one forged network alone does not move it while the other two answer. The feed has no admin (line 19); the provider's owner 0x3300f198, a SubProxy that Spark's registry names SPARK_PROXY, is a pool admin and can call setAssetSources (AaveOracle line 64); Sky's pause proxy 0xbe8e3e36 is one of its wards. Each network's signers must move to post-quantum keys first.
- Only the ETH feed was followed; the BTC aggregated feed and the other sources were not read one by one. contract.project from Spark's own address registry at a full commit.
- The proxy keeps its admin in an immutable: admin() called from the PoolAddressesProvider returns the provider.
- eth_getCode at block 26,600,000: 2,400 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x5ae329203e00f76891094dcfedd5aca082a50e1b
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0xc13e21b648a5ee794902342038ff3adab66be987: verified, name InitializableImmutableAdminUpgradeabilityProxy
- Sourcify/Blockscout for 0x5ae329203e00f76891094dcfedd5aca082a50e1b: verified, name Pool
- value at block 26,600,000: 0.00 ETH + 1 priced token = $310

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-10: second reading for #1404; MEDIUM kept, since the fix needs the oracle networks' signers and a Spark admin whoever acts through its proxy. Team set from Spark's registry; wstETH's source backed by a read.
- 2026-12-12: team name checked for #2049: spark kept, backed on chain: the pool's addresses provider returns the market id Spark Protocol.
