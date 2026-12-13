---
id: fluidvaultt1-62155248-oracle-committee-price
format: 2
title: "Fluid's wstETH / USDtb vault lends on reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "Forged Chainlink reports set the price, letting a borrower take USDtb; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x6215524825971dd99830a155cdad91fa2a17b88a"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6215524825971dd99830a155cdad91fa2a17b88a#code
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
  source: "0x6215524825971dd99830a155cdad91fa2a17b88a"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0x6215524825971dd99830a155cdad91fa2a17b88a"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.Vault__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x6215524825971dd99830a155cdad91fa2a17b88a"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0x6215524825971dd99830a155cdad91fa2a17b88a"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "/// @notice Fluid \"VaultT1\" (Vault Type 1). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0x6215524825971dd99830a155cdad91fa2a17b88a"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 34542955540950198375598091939487923502291784757711217187315016034755726550800
  says: "the vault's configuration word holds the oracle 0x4c5e9eb7 above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0x6215524825971dd99830a155cdad91fa2a17b88a"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0x6215524825971dd99830a155cdad91fa2a17b88a"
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
  call: "0x4c5e9eb78ddc8654458d71357e7883ae61e38e34"
  fn: "getOracleHopSources()((address,bool,uint256,uint256,uint8)[])"
  is: 
  - ["0x2f95631d59f564d5e2dd0c028d4daf3b876d84fd", false, 1, 1, 0]
  - ["0x86392dc19c0b719886221c78ab11eb8cf5c52812", false, 1000000000, 1, 2]
  - ["0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419", false, 10000000000000000000, 1, 2]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  says: "the oracle's configured hops, in the order it multiplies them"
  for: [what, evidence-2, notes]
- id: oracle-read-cl
  source: "0x4c5e9eb78ddc8654458d71357e7883ae61e38e34"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 142
  has: "rate_ = _readChainlinkSource(source_);"
  says: "a Chainlink hop is read through the Chainlink source reader"
  for: [what, evidence-2]
- id: oracle-combine
  source: "0x4c5e9eb78ddc8654458d71357e7883ae61e38e34"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 168
  has: "rate_ = (curHopsRate_ * rate_) / (10 ** OracleUtils.RATE_OUTPUT_DECIMALS); // combine with current hops rate"
  says: "the hop's answer is multiplied into the rate"
  for: [what, notes]
- id: oracle-operate
  source: "0x4c5e9eb78ddc8654458d71357e7883ae61e38e34"
  file: "contracts/oracle/oracles/genericOracle.sol"
  line: 21
  has: "exchangeRate_ = _getHopsExchangeRate(true);"
  says: "the operate rate is the combined hops"
  for: [what]
- id: feed-read
  source: "0x4c5e9eb78ddc8654458d71357e7883ae61e38e34"
  file: "contracts/oracle/sourceReaders/chainlinkSourceReader.sol"
  line: 8
  has: "try IChainlinkAggregatorV3(feed_).latestRoundData() returns ("
  says: "the Chainlink answer is read with no bound or age check"
  for: [what, notes]
- id: feed1-desc
  call: "0x86392dc19c0b719886221c78ab11eb8cf5c52812"
  fn: "description()(string)"
  is: "STETH / ETH"
  says: "the proxy names itself STETH / ETH"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0x86392dc19c0b719886221c78ab11eb8cf5c52812"
  fn: "aggregator()(address)"
  is: "0xc9c8efa84eab332d1950e5ba0a913b090775825c"
  says: "the proxy reads the OCR aggregator 0xc9c8efa8"
  for: [evidence-2]
- id: agg1-sig
  source: "0xc9c8efa84eab332d1950e5ba0a913b090775825c"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: feed2-desc
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: "description()(string)"
  is: "ETH / USD"
  says: "the proxy names itself ETH / USD"
  for: [evidence-2, notes]
- id: feed2-agg
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: "aggregator()(address)"
  is: "0x7d4e742018fb52e48b08be73d041c18b21de6fb5"
  says: "the proxy reads the OCR aggregator 0x7d4e7420"
  for: [evidence-2]
- id: agg2-sig
  source: "0x7d4e742018fb52e48b08be73d041c18b21de6fb5"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: hop-2f95
  source: "0x2f95631d59f564d5e2dd0c028d4daf3b876d84fd"
  file: "contracts/oracle/contractRates/wsteth/main.sol"
  line: 37
  has: "contract WstETHContractRate is IWstETH, IFluidOracle, FluidCenterPrice, Variables, Events {"
  says: "the hop contract is wstETH's rate"
  for: [what, notes]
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
  args: ["0x6215524825971dd99830a155cdad91fa2a17b88a", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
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
  call: "0x6215524825971dd99830a155cdad91fa2a17b88a"
  data: "0xb7791bf2"
  is: "0x00000000000000000000000052aa899454998be5b000ad077a46bbe360f4e497000000000000000000000000324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d0000000000000000000000005ddf07980add152d518ae463269e1a97e93ee1a900000000000000000000000098711192e2be92302cb6263e6fcf99169146b9fb0000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca0000000000000000000000000c139190f447e929f090edeb554d95abb8b18ac1c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000081c24eaceff5753c99066a839532d708a8661af7a9b01d44d0cd915c53969eb725d3a3d66a32d4ee53c8b451a08ce28106a44c80bbea9cc522497c8053d52c5d3b50b308fc71c3f1bbdca947bd1707d1fd1208e714f35bf548b9e789519b5be8ea433d0798cc04d29a2357709ddca3bf15ab0bb4cd6e7cf31abe8e4dd06ca4a160"
  says: "the vault's constants name its user borrow slot at the Liquidity layer, 0x433d0798…"
  for: [notes]
- id: ub-paused-bit
  source: "0x6215524825971dd99830a155cdad91fa2a17b88a"
  file: "contracts/libraries/liquiditySlotsLink.sol"
  line: 86
  has: "uint256 internal constant BITS_USER_BORROW_IS_PAUSED = 255;"
  says: "bit 255 of a user borrow word is the Liquidity layer's pause flag"
  for: [notes]
- id: ub-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x433d0798cc04d29a2357709ddca3bf15ab0bb4cd6e7cf31abe8e4dd06ca4a160"
  is: "0x000008452f4f490054604e20d6233b9fa78000000000003742ce745da3a6ee23"
  says: "this vault's user borrow word has bit 255 clear and its borrow limits set: the Liquidity layer has not paused its borrowing"
  for: [notes]
- id: held-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6215524825971dd99830a155cdad91fa2a17b88a'
  is: 0
  says: The vault holds 0 wstETH at the block
  for: [notes]
- id: held-usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6215524825971dd99830a155cdad91fa2a17b88a'
  is: 0
  says: The vault holds 0 USDtb at the block
  for: [notes]
- id: admin-rescue
  source: "0x5ddf07980add152d518ae463269e1a97e93ee1a9"
  file: "contracts/protocols/vault/vaultT1/adminModule/main.sol"
  line: 257
  has: "function rescueFunds(address token_) external _verifyCaller {"
  says: "an auth can sweep any token balance of the vault, but only to the Liquidity contract, not to itself"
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
  claims: "abb9a0616c7875779d725fd886b6b4dfae9d91bd236a30d9d298b452e77c7f80"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Oracle hops, ecrecover (OCR2Aggregator:677) and updateOracle auth checks pass; card states path live from ub-word, whose top bits 00 mean no pause; rescueFunds only forwards to Liquidity."
  claims: "c2a60b4384449e7e6eefbba37118d6b4390c5650282d4e17e72a01793dd92477"
related: []
---

## What happens

Fluid's wstETH / USDtb vault lends USDtb against wstETH at its oracle's price. The oracle multiplies wstETH's rate, the Chainlink STETH / ETH report and the Chainlink ETH / USD report, each Chainlink answer signed with ECDSA. A forged report lets a borrower take USDtb.

## Evidence

- The [vault](https://etherscan.io/address/0x6215524825971dd99830a155cdad91fa2a17b88a#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x4c5e9eb78ddc8654458d71357e7883ae61e38e34#code) multiplies the STETH / ETH and ETH / USD Chainlink reports.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0xc9c8efa84eab332d1950e5ba0a913b090775825c#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault's operate path reads the oracle stored in vaultVariables2 (main.sol line 422), refuses a position above the collateral factor at that rate (line 455) and pays the borrow from the Liquidity layer (line 558). The FluidGenericOracle 0x4c5e9eb78ddc8654458d71357e7883ae61e38e34 combines wstETH's rate (0x2f95631d59f564d5e2dd0c028d4daf3b876d84fd), a Chainlink hop on STETH / ETH and a Chainlink hop on ETH / USD (genericOracleBase line 168); each Chainlink answer is read with latestRoundData and no bound or age check (chainlinkSourceReader line 8). The feeds are STETH / ETH 0x86392dc19c0b719886221c78ab11eb8cf5c52812 (aggregator 0xc9c8efa84eab332d1950e5ba0a913b090775825c), ETH / USD 0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419 (aggregator 0x7d4e742018fb52e48b08be73d041c18b21de6fb5); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged report sets that rate: a borrower can take more USDtb than the collateral is worth, and an answer the other way lets liquidations take healthy positions.

### Checks

- Value basis held: at block 26,600,000 the vault held no ETH, 0 wstETH and 0 USDtb (checks held-wsteth, held-usdtb); other tokens were not read. The admin module has one fund-moving function, rescueFunds (line 257), callable by any vault auth, but it forwards the token's balance to the Liquidity contract, not to the caller or an arbitrary address (check admin-rescue); it is not an exit to a private key. Deposits and loans sit in the Liquidity layer 0x52aa8994. At the block the vault owed about 6,317 USDtb there against a borrow limit of about 8,487,002 that expands with use (read from the Liquidity layer's user borrow slot, not a check). A forged price releases up to that limit.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- No team key can switch the oracle: Fluid's team multisig 0x4f6f977a holds no global auth and no auth on this vault; the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch; the factory owner, VaultFactoryOwner 0xb031913c, grants auths and runs spells only for governance.
- Path live: the vault's user borrow word at the Liquidity layer has the pause bit clear and its borrow limits set (check ub-word).
- Bounded: nothing else checks the price; the vault's collateral factor is applied to the forged rate itself.
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0


### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-11: checked by casparschwa (Claude): the open question answered as in #1458 (no team multisig holds an auth that can switch the oracle), MEDIUM kept; path live.
