---
id: morpho-bbbbbbbb-oracle-committee-price-trusd
format: 2
title: "Morpho's PT-trUSD market lends on a forgeable RedStone price"
status: confirmed
severity: MEDIUM
justification: "A forged trUSD price lets a borrower take the market's idle USDC; RedStone's Safe can upgrade the feed."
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
  usd: 59970
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the trUSD_FUNDAMENTAL feed to verify post-quantum signatures, or tell lenders to move to a market priced otherwise."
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
  data: "0x2c3c91574c958cf6158f5209d40da1eaf68957527b3b8ec08cfeaee3a20366dcd8734103"
  is: "0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000093d246c13d880702ea1fe6c47bd022a1027fc7fb0000000000000000000000008c0b878379174a69d14fea6c1528c735ba3c8392000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000d1d507e40be8000"
  says: "market 0x4c958cf6 lends USDC against PT-trUSD-25FEB2027 at an LLTV of 0.945, priced by oracle 0x8c0b8783"
  for: [what, evidence-2, notes]
- id: market-totals
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x5c60e39a4c958cf6158f5209d40da1eaf68957527b3b8ec08cfeaee3a20366dcd8734103"
  is: "0x000000000000000000000000000000000000000000000000000000c792204f6b0000000000000000000000000000000000000000000000000bd72e233bc9d258000000000000000000000000000000000000000000000000000000b99b615d1d0000000000000000000000000000000000000000000000000b0252d799dd43b3000000000000000000000000000000000000000000000000000000006b1a8eb70000000000000000000000000000000000000000000000000000000000000000"
  says: "the market's supplied and borrowed amounts at the block; the difference is idle suppliers' deposits the market holds"
  for: [notes, whose]
- id: oracle-feed
  call: "0x8c0b878379174a69d14fea6c1528c735ba3c8392"
  fn: "BASE_FEED_2()(address)"
  is: "0x33c6f75916db4267e52209a8e6b270b22d983b53"
  says: "the oracle's BASE_FEED_2 is RedStone's trUSD_FUNDAMENTAL feed"
  for: [what, evidence-2]
- id: oracle-price
  source: "0x8c0b878379174a69d14fea6c1528c735ba3c8392"
  file: "src/morpho-chainlink/MorphoChainlinkOracleV2.sol"
  line: 146
  has: "BASE_VAULT.getAssets(BASE_VAULT_CONVERSION_SAMPLE) * BASE_FEED_1.getPrice() * BASE_FEED_2.getPrice(),"
  says: "the oracle's price is proportional to its feeds' answers"
  for: [what, evidence-2]
- id: oracle-immutable
  source: "0x8c0b878379174a69d14fea6c1528c735ba3c8392"
  file: "src/morpho-chainlink/MorphoChainlinkOracleV2.sol"
  line: 36
  has: "AggregatorV3Interface public immutable BASE_FEED_1;"
  says: "the oracle's feed cannot be changed"
  for: [justification, notes]
- id: feed-read
  source: "0x8c0b878379174a69d14fea6c1528c735ba3c8392"
  file: "src/morpho-chainlink/libraries/ChainlinkDataFeedLib.sol"
  line: 23
  has: "(, int256 answer,,,) = feed.latestRoundData();"
  says: "it takes the feed's latest answer"
  for: [what, notes]
- id: wrapper-adapter
  call: "0x33c6f75916db4267e52209a8e6b270b22d983b53"
  fn: "getPriceFeedAdapter()(address)"
  is: "0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c"
  says: "the feed reads RedStone's adapter 0xd72a6ba4"
  for: [what, evidence-3]
- id: wrapper-src
  source: "0x7219bebd4929dc52961ffe8bd41a6be22b6060d6"
  file: "contracts/ethereumMultiFeed/EthereumPriceFeedTrusdFundamentalWithoutRoundsV1.sol"
  line: 18
  has: "return IRedstoneAdapter(0xd72a6BA4a87DDB33e801b3f1c7750b2d0911fC6C);"
  says: "the feed's code names the adapter"
  for: [evidence-3]
- id: wrapper-round
  source: "0x7219bebd4929dc52961ffe8bd41a6be22b6060d6"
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
  storage: "0x33c6f75916db4267e52209a8e6b270b22d983b53"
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
  source: "0x7219bebd4929dc52961ffe8bd41a6be22b6060d6"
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
  note: "tools/verify_card.py, another model, from --prepare: All 27 checks re-ran ok at block 26,600,000, no open questions. The chain holds: market 0x4c958cf6 (USDC/PT-trUSD-25FEB2027, LLTV 0.945) is priced by MorphoChainlinkOracleV2 0x8c0b8783, which multiplies Pendle's PT linear-discount oracle by RedStone's trUSD_FUNDAMENTAL feed and divides by USDC's; the trUSD feed 0x33c6f759 is hard-wired to adapter 0xd72a6ba4 (3-of-5 ecrecover signers, 30-hour staleness, five updaters), and its proxy owner is the 2-of-3 Safe - a contract upgrade path, MEDIUM on the quantum-exposure rubric. A forged high trUSD price inflates the PT collateral and lets a borrower draw the market's idle USDC; a forged low one lets liquidators seize healthy collateral. Idle 59,918 USDC is suppliers' deposits (whose users); value.usd 59,974 is the priced sum and the what's 59,974 the raw token count, consistent. PQ-5 fits; the Pendle leg is time-discount maths, not a signature path, so the forgeable leg is the RedStone feed."
  claims: "9e5608015baa4807998003c67ed4f10c989c1a314ff5ff3f2a5e82781405f0bc"
related:
- morpho-bbbbbbbb-oracle-committee-price-strusd
- morpho-bbbbbbbb-oracle-committee-price-xrp
- morpho-bbbbbbbb-oracle-committee-price-nopal
- morpho-bbbbbbbb-oracle-committee-price-lbtc
- morpho-bbbbbbbb-oracle-committee-price-etrusd
- morpho-bbbbbbbb-oracle-committee-price-nalpha
- morpho-bbbbbbbb-oracle-committee-price-wbtc-lbtc
- morpho-bbbbbbbb-oracle-committee-price-ngi
- morpho-bbbbbbbb-oracle-committee-price-syzusd
- morpho-bbbbbbbb-oracle-committee-price
- morpho-bbbbbbbb-authorization-signature
---

## What happens

Morpho's PT-trUSD market values the token at Pendle's time discount times a RedStone trUSD price that three of five node keys sign. A forged high trUSD price lets a borrower draw the market's 59,974 idle USDC. A market's oracle is fixed when it is created.

## Evidence

- [_isHealthy](https://etherscan.io/address/0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb#code) values a borrower's collateral at the market oracle's price, and a borrow needs that value to cover it.
- The market's [oracle](https://etherscan.io/address/0x8c0b878379174a69d14fea6c1528c735ba3c8392#code) multiplies two base feeds and divides by the quote feed; one of them is RedStone's trUSD price.
- That [feed](https://etherscan.io/address/0x33c6f75916db4267e52209a8e6b270b22d983b53#code) reads RedStone's adapter 0xd72a6ba4, whose reports three of five node keys sign.

## Reviewer notes

### Mechanism

borrow (Morpho.sol line 235) requires _isHealthy (line 258), which reads IOracle(marketParams.oracle).price() (line 518) and lets a position borrow up to collateral times that price times the LLTV (line 535). Market 0x4c958cf6158f5209d40da1eaf68957527b3b8ec08cfeaee3a20366dcd8734103 lends USDC against PT-trUSD-25FEB2027 at an LLTV of 0.945, priced by the MorphoChainlinkOracleV2 0x8c0b878379174a69d14fea6c1528c735ba3c8392: its price is SCALE_FACTOR times the base feeds' answers over the quote feeds' answers (line 146). The base feed 0x33c6f75916db4267e52209a8e6b270b22d983b53 is RedStone's trUSD_FUNDAMENTAL price behind a proxy; it returns the adapter's stored value for that feed id (PriceFeedWithoutRoundsForMultiFeedAdapter line 31) and refuses a value older than 30 hours (MultiFeedAdapterWithoutRounds line 179). The adapter stores a value only from a data package signed by three of five node keys (MultiFeedAdapterWithoutRoundsPrimaryProd lines 8-21), each recovered with ecrecover (SignatureLib line 27), and only when the sender is one of five updater addresses (EthereumMultiFeedAdapterWithoutRoundsV3 lines 10-20); three of those are accounts with no code. A forged high price inflates the collateral and lets a borrower draw the market's idle USDC; a forged low price lets a liquidator seize healthy positions' collateral (line 361).

### Checks

- Value basis escrow: the markets' idle USDC at block 26,600,000, supplied minus borrowed (check market-totals), priced as the scaffold prices a holding: $59,970. The oracle's other feeds are Pendle's linear discount oracle for the PT; quote feed 1 USDC / USD. The oracle's vaults are empty.
- Who can fix it: the market's parameters, its oracle among them, are written once in createMarket (lines 154-158) and Morpho's owner cannot change them; the oracle's feeds are immutable. The feed is a proxy whose admin is RedStone's ProxyAdmin 0x8223a627, owned by a 2-of-3 Safe, so RedStone can point the feed at another source. Rated MEDIUM as a contract upgrade by the feed's provider.
- Only this oracle and its markets were read; the other 32 RedStone feeds that price Morpho markets were ranked but not filed.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-14: #2476: re-read the market, the oracle and its feed, the signer set and the feed's admin at block 26600000; confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)).
- 2026-12-14: the stamp note above misquotes the idle as 59,918: the priced value is 59,970 (value.usd) and the raw token count 59,974 (what happens).
