---
id: fluidvaultt1-e6214008-oracle-committee-price
format: 2
title: "Fluid's sUSDai / GHO vault lends on reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "Forged low Chainlink reports pass uncapped, letting liquidators take healthy positions; a governance vote can fix it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe6214008ab48e27c7289c7a8a9844ca49314d05c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: config-only
  admin: "0x2386dc45added673317ef068992f19421b481f4c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Switch the vault's oracle to one that no ECDSA-signed report can override, through a governance vote."
evidence_level: source
checks:
- id: vault-oracle-read
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.Vault__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "/// @notice Fluid \"VaultT1\" (Vault Type 1). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 1427251703963272847165755529526698386039566650056610125699596327181561636624
  says: "the vault's configuration word holds the oracle 0x0327cbbb above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/protocols/vault/vaultT1/coreModule/constantVariables.sol"
  line: 31
  has: "address internal immutable ADMIN_IMPLEMENTATION;"
  says: "the admin module the vault delegates to is fixed in its code; only its settings change"
  for: [upgradeable]
- id: update-oracle
  source: "0x5ddf07980add152d518ae463269e1a97e93ee1a9"
  file: "contracts/protocols/vault/vaultT1/adminModule/main.sol"
  line: 237
  has: "function updateOracle(address newOracle_) public _updateExchangePrice _verifyCaller {"
  says: "the admin module replaces the vault's oracle"
  for: [justification, action, notes, upgradeable]
- id: tl-auth
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x2386dc45added673317ef068992f19421b481f4c"]
  is: true
  says: "Fluid's governance timelock 0x2386dc45 is a global auth of the vault factory"
  for: [justification, action, notes, admin]
- id: tl-gov
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002386dc45added673317ef068992f19421b481f4c"
  says: "the Liquidity proxy's admin is that timelock"
  for: [notes]
- id: oracle-hops
  call: "0x0327cbbbfd3bff6f32eb0a832f00c7b382b863b4"
  fn: "getOracleHopSources()((address,bool,uint256,uint256,uint8)[])"
  is: 
  - ["0xc5d27c5d356479b681328351f1583c63051e76a0", false, 1, 1, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  says: "the oracle's configured hops, in the order it multiplies them"
  for: [what, evidence-2, notes]
- id: hop-capped
  source: "0xc5d27c5d356479b681328351f1583c63051e76a0"
  file: "contracts/oracleV2/cappedRates/implementations/chainlinkCappedRate.sol"
  line: 12
  has: "return ChainlinkRateRead.positiveRateFromLatestRound(_RATE_SOURCE);"
  says: "the capped rate's new rate is the Chainlink answer"
  for: [what, evidence-2]
- id: capped-operate
  source: "0xc5d27c5d356479b681328351f1583c63051e76a0"
  file: "contracts/oracleV2/cappedRates/fluidCappedRate.sol"
  line: 550
  has: "// for col -> up APR capped (avoid overpricing exploit), down no cap"
  says: "on the operate path the cap limits increases only, so a low answer passes"
  for: [what, notes]
- id: capped-read
  source: "0xc5d27c5d356479b681328351f1583c63051e76a0"
  file: "contracts/oracleV2/cappedRates/chainlinkRateRead.sol"
  line: 12
  has: "(, answer_, , , ) = IChainlinkAggregatorV3(feed_).latestRoundData();"
  says: "the capped rate reads its feed with no age or bound check"
  for: [what, notes]
- id: capped-config
  call: "0xc5d27c5d356479b681328351f1583c63051e76a0"
  fn: "configData()(address,uint16,uint24,uint40,address,bool,bool,bool,uint256,uint24,uint24,uint256)"
  is: ["0x52aa899454998be5b000ad077a46bbe360f4e497", 5, 90000, 1796879711, "0x0fbe44b96320ebd455ff9cce0781fa9a83ddee7a", false, false, false, 400000, 1000000, 10000, 10000]
  says: "the capped rate reads the SUSDAI / USDAI feed and refreshes at most every 25 hours"
  for: [what, evidence-2, notes]
- id: liq-oracle
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 637
  has: "temp_ = IFluidOracle(address(uint160(memoryVars_.vaultVariables2 >> 96))).getExchangeRateLiquidate(); // Price in 27 decimals"
  says: "a liquidation reads the oracle's liquidate rate"
  for: [what, justification, notes]
- id: liq-colperdebt
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 654
  has: "temp2_ = 1e54 / temp_;"
  says: "the collateral a liquidator gets per unit of debt is the inverse of that rate: a lower rate pays more collateral"
  for: [what, justification, notes]
- id: capped-liq-down
  source: "0xc5d27c5d356479b681328351f1583c63051e76a0"
  file: "contracts/oracleV2/cappedRates/fluidCappedRate.sol"
  line: 602
  has: "(slot0_.flags & _FLAG_BITMASK_AVOID_FORCED_LIQUIDATIONS_COL == _FLAG_BITMASK_AVOID_FORCED_LIQUIDATIONS_COL)"
  says: "the liquidate rate is capped downwards only when the avoid-forced-liquidations flag is set"
  for: [what, justification, notes]
- id: capped-up
  source: "0xc5d27c5d356479b681328351f1583c63051e76a0"
  file: "contracts/oracleV2/cappedRates/fluidCappedRate.sol"
  line: 312
  has: "return maxRate_;"
  says: "a rise beyond the APR limit is capped at the limit"
  for: [notes]
- id: capped-rebalance
  source: "0xc5d27c5d356479b681328351f1583c63051e76a0"
  file: "contracts/oracleV2/cappedRates/fluidCappedRate.sol"
  line: 737
  has: "function rebalance() external {"
  says: "anyone can store a new answer"
  for: [notes]
- id: capped-guard
  source: "0xc5d27c5d356479b681328351f1583c63051e76a0"
  file: "contracts/oracleV2/cappedRates/fluidCappedRate.sol"
  line: 372
  has: "function updateAvoidForcedLiquidationsCol(bool avoid_) external onlyGuardians {"
  says: "the Liquidity layer's guardians or governance set the down cap flag"
  for: [notes]
- id: feed1-desc
  call: "0x0fbe44b96320ebd455ff9cce0781fa9a83ddee7a"
  fn: "description()(string)"
  is: "SUSDAI / USDAI Exchange Rate"
  says: "the proxy names itself SUSDAI / USDAI Exchange Rate"
  for: [evidence-2, evidence-3, notes]
- id: feed1-agg
  call: "0x0fbe44b96320ebd455ff9cce0781fa9a83ddee7a"
  fn: "aggregator()(address)"
  is: "0x718681ac045c42f1839f914b7afe9cac93f50de0"
  says: "the proxy reads the OCR aggregator 0x718681ac"
  for: [evidence-3]
- id: agg1-sig
  source: "0x718681ac045c42f1839f914b7afe9cac93f50de0"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-3]
- id: agg1-quorum
  source: "0x718681ac045c42f1839f914b7afe9cac93f50de0"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report needs exactly f + 1 signatures"
  for: [evidence-3]
- id: oracle-combine
  source: "0x0327cbbbfd3bff6f32eb0a832f00c7b382b863b4"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 168
  has: "rate_ = (curHopsRate_ * rate_) / (10 ** OracleUtils.RATE_OUTPUT_DECIMALS); // combine with current hops rate"
  says: "the hop's answer is the rate"
  for: [what, notes]
- id: oracle-operate
  source: "0x0327cbbbfd3bff6f32eb0a832f00c7b382b863b4"
  file: "contracts/oracle/oracles/genericOracle.sol"
  line: 21
  has: "exchangeRate_ = _getHopsExchangeRate(true);"
  says: "the operate rate is the combined hops"
  for: [what]
- id: fx-owner
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "owner()(address)"
  is: "0xb031913cb7ad81b8a4ba412b471c2da69bea410b"
  says: "the vault factory's owner is the VaultFactoryOwner wrapper 0xb031913c"
  for: [notes]
- id: fx-gov-auth
  source: "0xb031913cb7ad81b8a4ba412b471c2da69bea410b"
  file: "ownerWrapper.sol"
  line: 137
  has: "function setGlobalAuth(address globalAuth_, bool allowed_) external onlyGovernance {"
  says: "the wrapper grants factory auths only for governance"
  for: [notes, justification]
- id: fx-gov-spell
  source: "0xb031913cb7ad81b8a4ba412b471c2da69bea410b"
  file: "ownerWrapper.sol"
  line: 152
  has: "function spell(address target_, bytes memory data_) external onlyGovernance returns (bytes memory) {"
  says: "and runs arbitrary calls only for governance"
  for: [notes]
- id: fx-team-global
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "Fluid's team multisig 0x4f6f977a holds no global auth"
  for: [notes, justification]
- id: fx-team-vault
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isVaultAuth(address,address)(bool)"
  args: ["0xe6214008ab48e27c7289c7a8a9844ca49314d05c", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "nor an auth on this vault"
  for: [notes, justification]
- id: fx-fee-auth
  selector: "0xef363ba369bd2140c5371c973da9542c08ba9f9f"
  fn: "updateOracle(address)"
  absent: true
  says: "the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch"
  for: [notes]
- id: ub-slot
  call: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  data: "0xb7791bf2"
  is: "0x00000000000000000000000052aa899454998be5b000ad077a46bbe360f4e497000000000000000000000000324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d0000000000000000000000005ddf07980add152d518ae463269e1a97e93ee1a900000000000000000000000098711192e2be92302cb6263e6fcf99169146b9fb0000000000000000000000000b2b2b2076d95dda7817e785989fe353fe955ef900000000000000000000000040d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000b3d3e35df78608e147497ebd901feaf8702514126f42f094e3b7bf672929887b750ddd0a1faca9fe65b00c7ddd2626a1f25bf1f1e7f2f7a3e465a43e3fc77db9276a64af4dbe164d34a6f906f60ae0a2563861f07287f3d31b43d84dd1189060a647fcc7d524c799da87d2997dc9ce91aebf59e740f15dc2bb972c990e4402a3d3"
  says: "the vault's constants name its user borrow slot at the Liquidity layer, 0x47fcc7d5…"
  for: [notes]
- id: ub-paused-bit
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/libraries/liquiditySlotsLink.sol"
  line: 86
  has: "uint256 internal constant BITS_USER_BORROW_IS_PAUSED = 255;"
  says: "bit 255 of a user borrow word is the Liquidity layer's pause flag"
  for: [notes]
- id: ub-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x47fcc7d524c799da87d2997dc9ce91aebf59e740f15dc2bb972c990e4402a3d3"
  is: "0x00000af52aeb490054604e20d5fc1faf7580000000000037e99c20c35ab1480f"
  says: "this vault's user borrow word has bit 255 clear and its borrow limits set: the Liquidity layer has not paused its borrowing"
  for: [notes]
- id: held-susdai
  call: "0x0b2b2b2076d95dda7817e785989fe353fe955ef9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe6214008ab48e27c7289c7a8a9844ca49314d05c"]
  is: 0
  says: "The vault holds 0 sUSDai at the block"
  for: [notes]
- id: held-gho
  call: "0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe6214008ab48e27c7289c7a8a9844ca49314d05c"]
  is: 0
  says: "The vault holds 0 GHO at the block"
  for: [notes]
- id: exit-liq-withdraw
  source: "0xe6214008ab48e27c7289c7a8a9844ca49314d05c"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1216
  has: "LIQUIDITY.operate(SUPPLY_TOKEN, -int(actualColAmt_), 0, to_, address(0), new bytes(0));"
  says: "the core module pays collateral out only through the Liquidity layer"
  for: [notes]
sources:
- who: "skylenet:T-01a261e4-32ee-770d-bba4-cdab327ffd7d"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26287-60ca-704a-8c10-d31a92fc1703, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: liquidate reads the capped Chainlink rate (main.sol 637, 654); falls pass uncapped with the col flag off (fluidCappedRate 600-602); OCR ecrecover f+1; no team auth; borrow word live"
  claims: "9b5885b1bce7b6a1406479256733b62768b8f0bcec95e21d3d18ee27cc411830"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Liquidate rate reads capped Chainlink hop (main.sol:637,654); cap limits rises only (configData flags false, line 600-602), ECDSA OCR aggregator (line 677); path live, no team switch."
  claims: "892c26d9b864762a85c4024163404f7db6466fc4baf685f1c1f2b52af2d72467"
related: []
---

## What happens

Fluid's sUSDai / GHO vault lends GHO against sUSDai at its oracle's price. The oracle reads a capped Chainlink SUSDAI / USDAI rate signed by node keys with ECDSA. The cap limits rises only, so a forged low report passes in full and lets liquidators take healthy positions.

## Evidence

- The [vault](https://etherscan.io/address/0xe6214008ab48e27c7289c7a8a9844ca49314d05c#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x0327cbbbfd3bff6f32eb0a832f00c7b382b863b4#code) reads the SUSDAI / USDAI Chainlink report through a capped rate.
- The [SUSDAI / USDAI](https://etherscan.io/address/0x0fbe44b96320ebd455ff9cce0781fa9a83ddee7a#code) proxy reads an [OCR aggregator](https://etherscan.io/address/0x718681ac045c42f1839f914b7afe9cac93f50de0#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault's operate path reads the oracle stored in vaultVariables2 (main.sol line 422), refuses a position above the collateral factor at that rate (line 455) and pays the borrow from the Liquidity layer (line 558); liquidate reads the liquidate rate (line 637) and pays collateral per unit of debt from its inverse (line 654). The oracle's only hop is the FluidChainlinkCappedRate 0xc5d27c5d356479b681328351f1583c63051e76a0 on the SUSDAI / USDAI proxy 0x0fbe44b96320ebd455ff9cce0781fa9a83ddee7a (aggregator 0x718681ac045c42f1839f914b7afe9cac93f50de0, f + 1 signatures, line 665, recovered with ecrecover, line 677), read with no age check (chainlinkRateRead line 12); anyone can store a new answer with rebalance (fluidCappedRate line 737). Rises are capped by an APR limit (lines 310-312, 550); falls are capped on the liquidate rate only when avoidForcedLiquidationsCol is set (lines 600-602), and it is not. A forged low answer therefore lets liquidators take healthy positions.

### Checks

- Value basis held: at block 26,600,000 the vault holds 0 ETH, 0 sUSDai and 0 GHO (other tokens not read). Deposits and loans sit in the Liquidity layer 0x52aa8994; the core module moves tokens only through LIQUIDITY.operate (lines 554, 558, 1216) and ETH refunds (534, 1197); the admin module was not read. The vault owed about 10 GHO there against a limit of about 8,236,622 (user borrow slot, not a check). A forged price releases up to that limit.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- No team key can switch the oracle: Fluid's team multisig 0x4f6f977a holds no global auth and no auth on this vault; the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch; the factory owner, VaultFactoryOwner 0xb031913c, grants auths and runs spells only for governance.
- Path live: the vault's user borrow word at the Liquidity layer has the pause bit clear and its borrow limits set (check ub-word).
- Bounded upwards only: a forged high answer moves the operate rate by at most 40% a year for the time since the last update (configData), so a borrower takes little GHO. A forged low answer passes uncapped: avoidForcedLiquidationsCol is off and maxDownFromMaxReachedPercentCol is 100%. Guardians or governance can set that down cap (line 372); it bounds the trust in the report, not removes it.


### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-11: checked by casparschwa (Claude): the open question answered as in #1458 (no team multisig holds an auth that can switch the oracle), MEDIUM kept; path live.
- 2026-12-11: corrected by casparschwa (Claude): the forged report that matters is a low one (liquidations).
