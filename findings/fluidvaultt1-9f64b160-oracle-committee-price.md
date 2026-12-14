---
id: fluidvaultt1-9f64b160-oracle-committee-price
format: 2
title: "Fluid's LBTC / USDT vault lends on reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "Forged Chainlink reports set the price, letting a borrower take USDT; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f64b16071387bcfd63a1ea7a518e22597575f14#code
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
  source: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.Vault__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "/// @notice Fluid \"VaultT1\" (Vault Type 1). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 27376457378057162108448983850259548477891662762213667543784205604191730673424
  says: "the vault's configuration word holds the oracle 0x3c868698 above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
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
  call: "0x3c868698e83f595cbab6f9c2463a6494ae6d8c30"
  fn: "getOracleHopSources()((address,bool,uint256,uint256,uint8)[])"
  is: 
  - ["0x5c29868c58b6e15e2b962943278969ab6a7d3212", false, 10000000000000000000, 1, 2]
  - ["0xf4030086522a5beea4988f8ca5b36dbc97bee88c", false, 10000000000000000000, 100, 2]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  says: "the oracle's configured hops, in the order it multiplies them"
  for: [what, evidence-2, notes]
- id: oracle-read-cl
  source: "0x3c868698e83f595cbab6f9c2463a6494ae6d8c30"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 141
  has: "rate_ = _readChainlinkSource(source_);"
  says: "a Chainlink hop is read through the Chainlink source reader"
  for: [what, evidence-2]
- id: oracle-combine
  source: "0x3c868698e83f595cbab6f9c2463a6494ae6d8c30"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 167
  has: "rate_ = (curHopsRate_ * rate_) / (10 ** OracleUtils.RATE_OUTPUT_DECIMALS); // combine with current hops rate"
  says: "the hop's answer is multiplied into the rate"
  for: [what, notes]
- id: oracle-operate
  source: "0x3c868698e83f595cbab6f9c2463a6494ae6d8c30"
  file: "contracts/oracle/oracles/genericOracle.sol"
  line: 21
  has: "exchangeRate_ = _getHopsExchangeRate(true);"
  says: "the operate rate is the combined hops"
  for: [what]
- id: feed-read
  source: "0x3c868698e83f595cbab6f9c2463a6494ae6d8c30"
  file: "contracts/oracle/sourceReaders/chainlinkSourceReader.sol"
  line: 8
  has: "try IChainlinkAggregatorV3(feed_).latestRoundData() returns ("
  says: "the Chainlink answer is read with no bound or age check"
  for: [what, notes]
- id: feed1-desc
  call: "0x5c29868c58b6e15e2b962943278969ab6a7d3212"
  fn: "description()(string)"
  is: "LBTC / BTC"
  says: "the proxy names itself LBTC / BTC"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0x5c29868c58b6e15e2b962943278969ab6a7d3212"
  fn: "aggregator()(address)"
  is: "0x3f6047b77131ce78ab4775fee2d38b7339471a01"
  says: "the proxy reads the OCR aggregator 0x3f6047b7"
  for: [evidence-2]
- id: agg1-sig
  source: "0x3f6047b77131ce78ab4775fee2d38b7339471a01"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: feed2-desc
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "description()(string)"
  is: "BTC / USD"
  says: "the proxy names itself BTC / USD"
  for: [evidence-2, notes]
- id: feed2-agg
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "aggregator()(address)"
  is: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  says: "the proxy reads the OCR aggregator 0x4a3411ac"
  for: [evidence-2]
- id: agg2-sig
  source: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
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
  args: ["0x9f64b16071387bcfd63a1ea7a518e22597575f14", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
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
  call: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
  data: "0xb7791bf2"
  is: "0x00000000000000000000000052aa899454998be5b000ad077a46bbe360f4e497000000000000000000000000324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d0000000000000000000000005ddf07980add152d518ae463269e1a97e93ee1a900000000000000000000000098711192e2be92302cb6263e6fcf99169146b9fb0000000000000000000000008236a87084f8b84306f72007f36f2618a5634494000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000006c333457ddbdbb4cd30b48db3671ce82e838d74216b4beaba81a4d20c4d21dc89b0a7e0e74b40a947daf7b6df34c66be699f819f509940d1bd48c4d99bc5e3353cd89ce6df06d451c1f045e986c9a4126c9b406c96a81865b516f3cb51cf07205a6788b8f57fa91eb8cfae3d5fd386920c17c33291913b4dc061c3feac5a990d6d"
  says: "the vault's constants name its user borrow slot at the Liquidity layer, 0x6788b8f5…"
  for: [notes]
- id: ub-paused-bit
  source: "0x9f64b16071387bcfd63a1ea7a518e22597575f14"
  file: "contracts/libraries/liquiditySlotsLink.sol"
  line: 86
  has: "uint256 internal constant BITS_USER_BORROW_IS_PAUSED = 255;"
  says: "bit 255 of a user borrow word is the Liquidity layer's pause flag"
  for: [notes]
- id: ub-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x6788b8f57fa91eb8cfae3d5fd386920c17c33291913b4dc061c3feac5a990d6d"
  is: "0x00000c0c7b031e002a302710d628f5f6000181800000000000000000b8dc1601"
  says: "this vault's user borrow word has bit 255 clear and its borrow limits set: the Liquidity layer has not paused its borrowing"
  for: [notes]
- id: held-lbtc
  call: "0x8236a87084f8b84306f72007f36f2618a5634494"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9f64b16071387bcfd63a1ea7a518e22597575f14"]
  is: 0
  says: "The vault holds 0 LBTC at the block"
  for: [notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9f64b16071387bcfd63a1ea7a518e22597575f14"]
  is: 0
  says: "The vault holds 0 USDT at the block"
  for: [notes]
- id: rescue-funds
  source: "0x5ddf07980add152d518ae463269e1a97e93ee1a9"
  file: "contracts/protocols/vault/vaultT1/adminModule/main.sol"
  line: 257
  has: "function rescueFunds(address token_) external _verifyCaller {"
  says: "the only sweep sends stray funds to the Liquidity layer, and only for a vault auth"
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
  note: "tools/verify_card.py, another model, from --prepare: vault reads its oracle per borrow (main.sol 422, 455); every Chainlink hop is an OCR aggregator checked with ecrecover (line 677); no team auth can switch it (fx checks); borrow word live"
  claims: "fff725b0ee94f7a62a11f02b409ffc69319afe239b43c8e18d1819204cbec359"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LBTC/BTC and BTC/USD Chainlink reports ecrecover-checked (OCR2Aggregator:677) with no bound; borrow word has pause bit clear so path is live; governance can switch the oracle"
  claims: "30a047203d5693b221ef47440c90cb4cd4800b9bf3a5c5c4753ab14dc96f93e6"
related: []
---

## What happens

Fluid's LBTC / USDT vault lends USDT against LBTC at its oracle's price. The oracle multiplies the Chainlink LBTC / BTC report and the Chainlink BTC / USD report, each Chainlink answer signed by node keys with ECDSA and read with no bound. A forged report lets a borrower take USDT.

## Evidence

- The [vault](https://etherscan.io/address/0x9f64b16071387bcfd63a1ea7a518e22597575f14#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x3c868698e83f595cbab6f9c2463a6494ae6d8c30#code) multiplies the LBTC / BTC and BTC / USD Chainlink reports.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0x3f6047b77131ce78ab4775fee2d38b7339471a01#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault's operate path reads the oracle stored in vaultVariables2 (main.sol line 422), refuses a position above the collateral factor at that rate (line 455) and pays the borrow from the Liquidity layer (line 558). The FluidGenericOracle 0x3c868698e83f595cbab6f9c2463a6494ae6d8c30 combines a Chainlink hop on LBTC / BTC and a Chainlink hop on BTC / USD (genericOracleBase line 167); each Chainlink answer is read with latestRoundData and no bound or age check (chainlinkSourceReader line 8). The feeds are LBTC / BTC 0x5c29868c58b6e15e2b962943278969ab6a7d3212 (aggregator 0x3f6047b77131ce78ab4775fee2d38b7339471a01), BTC / USD 0xf4030086522a5beea4988f8ca5b36dbc97bee88c (aggregator 0x4a3411ac2948b33c69666b35cc6d055b27ea84f1); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged report sets that rate: a borrower can take more USDT than the collateral is worth, and an answer the other way lets liquidations take healthy positions.

### Checks

- Value basis held: the vault holds 0 ETH, 0 LBTC and 0 USDT at block 26,600,000 (checks held-lbtc, held-usdt); deposits and loans sit in the Liquidity layer 0x52aa8994. The vault's only token-moving admin function, rescueFunds (line 257), sends stray funds to the Liquidity layer and is callable only by a vault auth. At that block the vault owed about 7 USDT there against a borrow limit of about 1,018,650 that expands with use (read from the Liquidity layer's user borrow slot, not a check). A forged price releases up to that limit.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- No team key can switch the oracle: Fluid's team multisig 0x4f6f977a holds no global auth and no auth on this vault; the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch; the factory owner, VaultFactoryOwner 0xb031913c, grants auths and runs spells only for governance.
- Path live: the vault's user borrow word at the Liquidity layer has the pause bit clear and its borrow limits set (check ub-word).
- Bounded: nothing else checks the price; the vault's collateral factor is applied to the forged rate itself.
- eth_getCode at block 26,600,000: 23,761 bytes
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0


### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-11: checked by casparschwa (Claude): the open question answered as in #1458 (no team multisig holds an auth that can switch the oracle), MEDIUM kept; path live.
