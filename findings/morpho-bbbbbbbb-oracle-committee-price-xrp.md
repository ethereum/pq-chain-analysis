---
id: morpho-bbbbbbbb-oracle-committee-price-xrp
format: 2
title: "Morpho's FXRP market lends on a RedStone price a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged FXRP price lets a borrower take the market's idle RLUSD; RedStone's Safe can upgrade the feed."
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
  usd: 568723
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the XRP feed to verify post-quantum signatures, or tell lenders to move to a market priced otherwise."
evidence_level: source
checks:
- id: borrow-gate
  source: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  file: "src/Morpho.sol"
  line: 258
  has: "require(_isHealthy(marketParams, id, onBehalf), ErrorsLib.INSUFFICIENT_COLLATERAL);"
  says: "a borrow needs the position's value to cover it"
  for: [what, evidence-1]
- id: health-price
  source: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  file: "src/Morpho.sol"
  line: 518
  has: "uint256 collateralPrice = IOracle(marketParams.oracle).price();"
  says: "a position's health reads the price from the market's own oracle"
  for: [what, evidence-1]
- id: max-borrow
  source: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  file: "src/Morpho.sol"
  line: 535
  has: "uint256 maxBorrow = uint256(position[id][borrower].collateral).mulDivDown(collateralPrice, ORACLE_PRICE_SCALE)"
  says: "the collateral is valued at that price"
  for: [what, notes]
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
  data: "0x2c3c91574fa31e3f8ba345227d44e1cf48559eea53a90dd5311dc006984c060f2f311d96"
  is: "0x0000000000000000000000008292bb45bf1ee4d140127049757c2e0ff06317ed000000000000000000000000ce6170ea245dc8d1f275a710a062b70f125f01100000000000000000000000005ac03061500e0c97862a466a38a7e87fac4ac39d000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000aaf96eb9d0d0000"
  says: "market 0x4fa31e3f lends RLUSD against FXRP at an LLTV of 0.77, priced by oracle 0x5ac03061"
  for: [what, evidence-2, notes]
- id: market-totals
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x5c60e39a4fa31e3f8ba345227d44e1cf48559eea53a90dd5311dc006984c060f2f311d96"
  is: "0x00000000000000000000000000000000000000000004c7037a889f910f00c4640000000000000000000000000000000000000047910a6cd59921adde2a96c52b000000000000000000000000000000000000000000044e95231e34605015602500000000000000000000000000000000000000405c75f24cace6638754bcfe2c000000000000000000000000000000000000000000000000000000006b1a50530000000000000000000000000000000000000000000000000000000000000000"
  says: "the market's supplied and borrowed amounts at the block; the difference is idle suppliers' deposits the market holds"
  for: [notes, whose]
- id: oracle-feed
  call: "0x5ac03061500e0c97862a466a38a7e87fac4ac39d"
  fn: "BASE_FEED_1()(address)"
  is: "0x64775db2ac856843e1f900f6249687d6d803b22d"
  says: "the oracle's BASE_FEED_1 is RedStone's XRP feed"
  for: [what, evidence-2]
- id: oracle-price
  source: "0x5ac03061500e0c97862a466a38a7e87fac4ac39d"
  file: "src/morpho-chainlink/MorphoChainlinkOracleV2.sol"
  line: 146
  has: "BASE_VAULT.getAssets(BASE_VAULT_CONVERSION_SAMPLE) * BASE_FEED_1.getPrice() * BASE_FEED_2.getPrice(),"
  says: "the oracle's price is proportional to its feeds' answers"
  for: [what, evidence-2]
- id: oracle-immutable
  source: "0x5ac03061500e0c97862a466a38a7e87fac4ac39d"
  file: "src/morpho-chainlink/MorphoChainlinkOracleV2.sol"
  line: 36
  has: "AggregatorV3Interface public immutable BASE_FEED_1;"
  says: "the oracle's feed cannot be changed"
  for: [justification, notes]
- id: feed-read
  source: "0x5ac03061500e0c97862a466a38a7e87fac4ac39d"
  file: "src/morpho-chainlink/libraries/ChainlinkDataFeedLib.sol"
  line: 23
  has: "(, int256 answer,,,) = feed.latestRoundData();"
  says: "it takes the feed's latest answer"
  for: [what, notes]
- id: wrapper-adapter
  call: "0x64775db2ac856843e1f900f6249687d6d803b22d"
  fn: "getPriceFeedAdapter()(address)"
  is: "0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c"
  says: "the feed reads RedStone's adapter 0xd72a6ba4"
  for: [what, evidence-3]
- id: wrapper-src
  source: "0x3d01242aadc0425209544520093e74fd151daeb9"
  file: "contracts/ethereumMultiFeed/EthereumPriceFeedXrpWithoutRoundsV1.sol"
  line: 18
  has: "return IRedstoneAdapter(0xd72a6BA4a87DDB33e801b3f1c7750b2d0911fC6C);"
  says: "the feed's code names the adapter"
  for: [evidence-3]
- id: wrapper-round
  source: "0x3d01242aadc0425209544520093e74fd151daeb9"
  file: "@redstone-finance/evm-adapters/contracts/price-feeds/without-rounds/PriceFeedWithoutRoundsForMultiFeedAdapter.sol"
  line: 26
  has: "(/* uint256 lastDataTimestamp */, uint256 lastBlockTimestamp, uint256 lastValue) = multiAdapter.getLastUpdateDetails(getDataFeedId());"
  says: "it returns the adapter's stored value as the feed's answer"
  for: [what, notes]
- id: adapter-threshold
  call: "0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c"
  fn: "getUniqueSignersThreshold()(uint8)"
  is: 3
  says: "the adapter needs three unique signers"
  for: [what, evidence-3]
- id: adapter-ecdsa
  source: "0x0c6c73865429e1d87b7b817b95bb1f38f2136529"
  file: "@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol"
  line: 27
  has: "signerAddress = ecrecover(signedHash, v, r, s);"
  says: "each data package's signer comes from ecrecover"
  for: [what, evidence-3]
- id: adapter-index
  source: "0x0c6c73865429e1d87b7b817b95bb1f38f2136529"
  file: "@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol"
  line: 242
  has: "signerIndex = getAuthorisedSignerIndex(signerAddress);"
  says: "the recovered signer must be an authorised node"
  for: [what]
- id: adapter-nodes
  source: "0x0c6c73865429e1d87b7b817b95bb1f38f2136529"
  file: "@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol"
  lines: [8, 21]
  has: "revert SignerNotAuthorised(signerAddress);"
  says: "the five node addresses are constants in the code"
  for: [what, justification]
- id: adapter-updaters
  source: "0x0c6c73865429e1d87b7b817b95bb1f38f2136529"
  file: "contracts/ethereumMultiFeed/EthereumMultiFeedAdapterWithoutRoundsV3.sol"
  lines: [10, 20]
  has: "msg.sender == MAIN_UPDATER_ADDRESS ||"
  says: "only five updater addresses may push a value"
  for: [notes]
- id: updater-0
  code: "0x6809b95622b2dcc53d2f3fb2301b36f6a8c5b584"
  is: "empty"
  says: "updater 0 is an account with no code"
  for: [notes]
- id: updater-1
  code: "0x12c88f64e5e35393d38255ab42858010cbd72ebd"
  is: "empty"
  says: "updater 1 is an account with no code"
  for: [notes]
- id: updater-2
  code: "0x9e7caab1924a7e5bb4305dfd843194b5e19480d3"
  is: "empty"
  says: "updater 2 is an account with no code"
  for: [notes]
- id: adapter-stale
  source: "0x0c6c73865429e1d87b7b817b95bb1f38f2136529"
  file: "@redstone-finance/on-chain-relayer/contracts/price-feeds/without-rounds/MultiFeedAdapterWithoutRounds.sol"
  line: 179
  has: "return lastValue > 0 && lastBlockTimestamp + MAX_DATA_STALENESS > block.timestamp;"
  says: "a value older than 30 hours is refused"
  for: [notes]
- id: wrapper-admin
  storage: "0x64775db2ac856843e1f900f6249687d6d803b22d"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000008223a6271d1e0bda019ee55d545d7b86eff1f573"
  says: "the feed's proxy admin is RedStone's ProxyAdmin"
  for: [action, justification]
- id: pa-owner
  call: "0x8223a6271d1e0bda019ee55d545d7b86eff1f573"
  fn: "owner()(address)"
  is: "0x6906f3a09bcc1b7cd3b0c8626724299618df4472"
  says: "the ProxyAdmin's owner is 0x6906f3a0"
  for: [action]
- id: safe-thr
  call: "0x6906f3a09bcc1b7cd3b0c8626724299618df4472"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that owner is a 2-of-3 Safe, which can upgrade the feed"
  for: [action, justification]
- id: project-src
  source: "0x3d01242aadc0425209544520093e74fd151daeb9"
  file: "@redstone-finance/evm-adapters/contracts/price-feeds/PriceFeedBase.sol"
  line: 10
  has: "@author The Redstone Oracles team"
  says: "the feed's verified source names the RedStone team"
  for: [project]
sources:
- who: "skylenet:T-01a26159-6b22-7271-8d87-164d4c7fc04f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 27 checks re-ran ok at block 26,600,000, no open questions. The chain holds: market 0x4fa31e3f (RLUSD against FXRP, LLTV 0.77) is priced by MorphoChainlinkOracleV2 0x5ac03061 dividing RedStone's FXRP feed by RLUSD's quote feed; the FXRP feed 0x64775db2 is hard-wired to adapter 0xd72a6ba4 (3-of-5 ecrecover signers, 30-hour staleness, five updaters), and its proxy owner is the 2-of-3 Safe - a contract upgrade path, MEDIUM on the quantum-exposure rubric. A forged high FXRP price inflates collateral and lets a borrower draw the market's idle RLUSD; a forged low one lets liquidators seize healthy collateral. The 568,719 idle RLUSD is suppliers' deposits (whose users, backed by the totals check); value.usd is the priced sum and the what's 568,719 the raw token count, consistent. RLUSD is an 18-decimal loan token, so no scale mismatch. PQ-5 fits."
  claims: "f070b2f52365f602f12556b487d5d47bb70e9ae72c624a586f5c0b3660cd4098"
related:
- morpho-bbbbbbbb-oracle-committee-price-strusd
- morpho-bbbbbbbb-oracle-committee-price-nopal
- morpho-bbbbbbbb-oracle-committee-price-lbtc
- morpho-bbbbbbbb-oracle-committee-price-etrusd
- morpho-bbbbbbbb-oracle-committee-price-nalpha
- morpho-bbbbbbbb-oracle-committee-price-trusd
- morpho-bbbbbbbb-oracle-committee-price-wbtc-lbtc
- morpho-bbbbbbbb-oracle-committee-price-ngi
- morpho-bbbbbbbb-oracle-committee-price-syzusd
- morpho-bbbbbbbb-oracle-committee-price
- morpho-bbbbbbbb-authorization-signature
---

## What happens

Morpho's RLUSD / FXRP market values FXRP with a RedStone feed that three of five node keys sign. A forged high FXRP price lets a borrower draw the market's 568,719 idle RLUSD. A market's oracle is fixed when it is created.

## Evidence

- [_isHealthy](https://etherscan.io/address/0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb#code) values a borrower's collateral at the market oracle's price, and a borrow needs that value to cover it.
- The market's [oracle](https://etherscan.io/address/0x5ac03061500e0c97862a466a38a7e87fac4ac39d#code) divides its base feed's answer by the quote feed's; the base feed is RedStone's FXRP price.
- That [feed](https://etherscan.io/address/0x64775db2ac856843e1f900f6249687d6d803b22d#code) reads RedStone's adapter 0xd72a6ba4, whose reports three of five node keys sign.

## Reviewer notes

### Mechanism

borrow (Morpho.sol line 235) requires _isHealthy (line 258), which reads IOracle(marketParams.oracle).price() (line 518) and lets a position borrow up to collateral times that price times the LLTV (line 535). Market 0x4fa31e3f8ba345227d44e1cf48559eea53a90dd5311dc006984c060f2f311d96 lends RLUSD against FXRP at an LLTV of 0.77, priced by the MorphoChainlinkOracleV2 0x5ac03061500e0c97862a466a38a7e87fac4ac39d: its price is SCALE_FACTOR times the base feeds' answers over the quote feeds' answers (line 146). The base feed 0x64775db2ac856843e1f900f6249687d6d803b22d is RedStone's XRP price behind a proxy; it returns the adapter's stored value for that feed id (PriceFeedWithoutRoundsForMultiFeedAdapter line 31) and refuses a value older than 30 hours (MultiFeedAdapterWithoutRounds line 179). The adapter stores a value only from a data package signed by three of five node keys (MultiFeedAdapterWithoutRoundsPrimaryProd lines 8-21), each recovered with ecrecover (SignatureLib line 27), and only when the sender is one of five updater addresses (EthereumMultiFeedAdapterWithoutRoundsV3 lines 10-20); three of those are accounts with no code. A forged high price inflates the collateral and lets a borrower draw the market's idle RLUSD; a forged low price lets a liquidator seize healthy positions' collateral (line 361).

### Checks

- Value basis escrow: the markets' idle RLUSD at block 26,600,000, supplied minus borrowed (check market-totals), priced as the scaffold prices a holding: $568,723. The oracle's other feeds are quote feed 1 RLUSD / USD. The oracle's vaults are empty.
- Who can fix it: the market's parameters, its oracle among them, are written once in createMarket (lines 154-158) and Morpho's owner cannot change them; the oracle's feeds are immutable. The feed is a proxy whose admin is RedStone's ProxyAdmin 0x8223a627, owned by a 2-of-3 Safe, so RedStone can point the feed at another source. Rated MEDIUM as a contract upgrade by the feed's provider.
- Only this oracle and its markets were read; the other 32 RedStone feeds that price Morpho markets were ranked but not filed.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-14: #2476: re-read the market, the oracle and its feed, the signer set and the feed's admin at block 26600000; confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)).
