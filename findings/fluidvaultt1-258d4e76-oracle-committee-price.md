---
id: fluidvaultt1-258d4e76-oracle-committee-price
format: 2
title: "Fluid's cbBTC / sUSDS vault lends on reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "Forged Chainlink reports set the price for a paused vault guardians can reopen; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5#code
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
  source: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.VaultT1__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "/// @notice Fluid \"VaultT1\" (Vault Type 1). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 69440222751202613980861745075050855829386684435327436629028129508839891412752
  says: "the vault's configuration word holds the oracle 0x9985c5f5 above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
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
  call: "0x9985c5f556b1fee39359417b6d071416d2f908d8"
  fn: "getOracleHopSources()((address,bool,uint256,uint256,uint8)[])"
  is: 
  - ["0xf4030086522a5beea4988f8ca5b36dbc97bee88c", false, 100000000000000000000000000000, 1, 2]
  - ["0x23f966de6c008601972a8057b5767f70e91cf66f", true, 1, 1, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  says: "the oracle's configured hops, in the order it multiplies them"
  for: [what, evidence-2, notes]
- id: oracle-read-cl
  source: "0x9985c5f556b1fee39359417b6d071416d2f908d8"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 138
  has: "rate_ = _readChainlinkSource(source_);"
  says: "a Chainlink hop is read through the Chainlink source reader"
  for: [what, evidence-2]
- id: oracle-combine
  source: "0x9985c5f556b1fee39359417b6d071416d2f908d8"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 162
  has: "rate_ = (curHopsRate_ * rate_) / (10 ** OracleUtils.RATE_OUTPUT_DECIMALS); // combine with current hops rate"
  says: "the hop's answer is multiplied into the rate"
  for: [what, notes]
- id: oracle-operate
  source: "0x9985c5f556b1fee39359417b6d071416d2f908d8"
  file: "contracts/oracle/oracles/genericOracle.sol"
  line: 20
  has: "exchangeRate_ = _getHopsExchangeRate(true);"
  says: "the operate rate is the combined hops"
  for: [what]
- id: feed-read
  source: "0x9985c5f556b1fee39359417b6d071416d2f908d8"
  file: "contracts/oracle/sourceReaders/chainlinkSourceReader.sol"
  line: 8
  has: "try IChainlinkAggregatorV3(feed_).latestRoundData() returns ("
  says: "the Chainlink answer is read with no bound or age check"
  for: [what, notes]
- id: feed1-desc
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "description()(string)"
  is: "BTC / USD"
  says: "the proxy names itself BTC / USD"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "aggregator()(address)"
  is: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  says: "the proxy reads the OCR aggregator 0x4a3411ac"
  for: [evidence-2]
- id: agg1-sig
  source: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: hop-23f9
  source: "0x23f966de6c008601972a8057b5767f70e91cf66f"
  file: "contracts/oracle/contractRates/susds/main.sol"
  line: 10
  has: "contract SUSDSContractRate is FluidContractRate {"
  says: "the hop contract is sUSDS's share price"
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
  args: ["0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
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
  call: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  data: "0xb7791bf2"
  is: "0x00000000000000000000000052aa899454998be5b000ad077a46bbe360f4e497000000000000000000000000324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d0000000000000000000000005ddf07980add152d518ae463269e1a97e93ee1a9000000000000000000000000bd6c8ee7cb9a13333e043c4d5fcf3ac125f7f890000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd00000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000005665712334a6cd5c4420e4fbfbf777a12bad4b6cb599c88eddb329888a71aba44628e5024de98b800deddc6c8fed08100372277551494fb432a9670410e41744d69e1d3400272d2b2bdc6581daf086336c59a3feedd0c2d4d6b062da4573205c8e82228ca79193ee6ac80987de9c307f1f2130bc8be928a553906afbb276a29808"
  says: "the vault's constants name its user borrow slot at the Liquidity layer, 0x82228ca7…"
  for: [notes]
- id: ub-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x82228ca79193ee6ac80987de9c307f1f2130bc8be928a553906afbb276a29808"
  is: "0x80000050000a00ffffff0004d1eba3f7038000000000003a419f00ae049b9401"
  says: "this vault's user borrow word has pause mode 2 (top bits 10): borrows and paybacks are paused"
  for: [notes]
- id: liq-operate-impl
  call: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  data: "0xa5fcc8bcad967e1500000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000babdde2060797e135b79616920ca350ad7c88e94"
  says: "the Liquidity layer routes operate to the user module 0xbabdde20"
  for: [notes]
- id: liq-borrow-pause
  source: "0xbabdde2060797e135b79616920ca350ad7c88e94"
  file: "contracts/liquidity/userModule/main.sol"
  line: 405
  has: "if (user_ == address(0) && _isUserBorrowOperationPaused(userBorrowData_, amount_ > 0)) {"
  says: "a vault's borrow or payback is refused when its borrow side is paused"
  for: [notes]
- id: liq-supply-pause
  source: "0xbabdde2060797e135b79616920ca350ad7c88e94"
  file: "contracts/liquidity/userModule/main.sol"
  line: 165
  has: "if (user_ == address(0) && _isUserSupplyOperationPaused(userSupplyData_, amount_ > 0)) {"
  says: "a vault's deposit or withdrawal is refused when its supply side is paused"
  for: [notes]
- id: liq-pause-bits
  source: "0xbabdde2060797e135b79616920ca350ad7c88e94"
  file: "contracts/libraries/liquiditySlotsLink.sol"
  line: 104
  has: "uint256 internal constant BITS_USER_BORROW_PAUSE_MODE = 254;"
  says: "bits 254-255 of a user word hold its pause mode"
  for: [notes]
- id: liq-pause-all
  source: "0xbabdde2060797e135b79616920ca350ad7c88e94"
  file: "contracts/libraries/liquiditySlotsLink.sol"
  line: 92
  has: "uint256 internal constant USER_PAUSE_MODE_ALL = 2;"
  says: "pause mode 2 (top bits 10) pauses both directions"
  for: [notes]
- id: liq-payback
  source: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1206
  has: "// payback at liquidity"
  says: "a liquidation pays back debt at the Liquidity layer"
  for: [notes]
- id: liq-withdraw
  source: "0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1216
  has: "LIQUIDITY.operate(SUPPLY_TOKEN, -int(actualColAmt_), 0, to_, address(0), new bytes(0));"
  says: "and then withdraws the collateral it pays the liquidator"
  for: [notes]
- id: us-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x9e1d3400272d2b2bdc6581daf086336c59a3feedd0c2d4d6b062da4573205c8e"
  is: "0x80000000000a00ffffff0004d1eba3f600000000000000000000000000002201"
  says: "this vault's user supply word has pause mode 2 (top bits 10): deposits and withdrawals are paused"
  for: [notes]
- id: liq-unpause-impl
  call: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  data: "0xa5fcc8bc5344919e00000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009a6a7b532041765f83b7421c19430be5865e5252"
  says: "unpauseUserBorrow runs in the admin module 0x9a6a7b53"
  for: [notes]
- id: liq-unpause
  source: "0x9a6a7b532041765f83b7421c19430be5865e5252"
  file: "contracts/liquidity/adminModule/main.sol"
  line: 1290
  has: ") public onlyGuardians returns (bool[] memory actedBorrow_, bool[] memory actedPayback_) {"
  says: "guardians or governance unpause a vault's borrow side; unpauseUserSupply is the same for the supply side"
  for: [notes]
- id: liq-guardians
  source: "0x9a6a7b532041765f83b7421c19430be5865e5252"
  file: "contracts/liquidity/adminModule/main.sol"
  line: 1075
  has: "if (_isGuardian[msg.sender] & 1 != 1 && _getGovernanceAddr() != msg.sender) {"
  says: "a guardian is a flagged address or governance"
  for: [notes]
- id: team-guardian
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x033caf23a4a11372bfd069fd377b6f65f67febf18d6814afeb2cd8d538b22b33"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "Fluid's team multisig 0x4f6f977a is a Liquidity guardian"
  for: [notes]
- id: held-susds
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5'
  is: 0
  says: The vault holds 0 sUSDS at the block
  for: [notes]
- id: held-cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5'
  is: 0
  says: The vault holds 0 cbBTC at the block
  for: [notes]
- id: rescue-funds
  source: '0x5ddf07980add152d518ae463269e1a97e93ee1a9'
  file: contracts/protocols/vault/vaultT1/adminModule/main.sol
  line: 257
  has: 'function rescueFunds(address token_) external _verifyCaller {'
  says: The only admin-module function that moves tokens sends them to the Liquidity layer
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
  note: "tools/verify_card.py, another model, from --prepare: oracle read per borrow and liquidation (main.sol 422, 637); OCR ecrecover f+1; both user words pause mode ALL, so the path is dormant and guardians can reopen it; no team auth on the oracle"
  claims: "61c03d6c6d6e64ab57f738e8cb3e0cefd763eb69fb17921727c9de5859a1bc02"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Oracle and ecrecover source checks pass; card states path dormant: ub-word and us-word pause mode 2 with source lines liq-borrow-pause/liq-pause-all; admin module has only rescueFunds moving tokens."
  claims: "e64c3a9ec3fc7e84d6380fa08872dbea37589aa16d6ae82b981645b9a04f66c0"
related: []
---

## What happens

Fluid's cbBTC / sUSDS vault lends sUSDS against cbBTC at its oracle's price. The oracle multiplies Chainlink's ECDSA-signed BTC / USD report and sUSDS's share price. A forged report would let a borrower take sUSDS; the vault is paused, and its guardians can reopen it.

## Evidence

- The [vault](https://etherscan.io/address/0x258d4e760b08a6929ef23ab0dce5ce2837fe61a5#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x9985c5f556b1fee39359417b6d071416d2f908d8#code) reads the [BTC / USD](https://etherscan.io/address/0xf4030086522a5beea4988f8ca5b36dbc97bee88c#code) report.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0x4a3411ac2948b33c69666b35cc6d055b27ea84f1#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault's operate path reads the oracle stored in vaultVariables2 (main.sol line 422), refuses a position above the collateral factor at that rate (line 455) and pays the borrow from the Liquidity layer (line 558). The FluidGenericOracle 0x9985c5f556b1fee39359417b6d071416d2f908d8 combines a Chainlink hop on BTC / USD and sUSDS's share price (0x23f966de6c008601972a8057b5767f70e91cf66f) (genericOracleBase line 162); each Chainlink answer is read with latestRoundData and no bound or age check (chainlinkSourceReader line 8). The feeds are BTC / USD 0xf4030086522a5beea4988f8ca5b36dbc97bee88c (aggregator 0x4a3411ac2948b33c69666b35cc6d055b27ea84f1); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged report sets that rate: a borrower can take more sUSDS than the collateral is worth, and an answer the other way lets liquidations take healthy positions.

### Checks

- Value basis held: the vault holds no sUSDS, no cbBTC and (value.usd 0) no ETH or priced token itself at block 26,600,000 (checks held-susds, held-cbbtc); deposits and loans sit in the Liquidity layer 0x52aa8994, where the vault owed about 0 sUSDS against a borrow limit of about 19,661,095 that expands with use (user borrow slot, not a check). Exits: the vault's only token-moving admin function, rescueFunds, sends stray funds to the Liquidity layer (check rescue-funds), callable by the same auths as updateOracle.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- No team key can switch the oracle: Fluid's team multisig 0x4f6f977a holds no global auth and no auth on this vault; the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch; the factory owner, VaultFactoryOwner 0xb031913c, grants auths and runs spells only for governance.
- Path dormant: the Liquidity layer pauses both sides of this vault (checks ub-word, us-word), so a borrow, a payback, a withdrawal and a liquidation (payback then withdrawal, vault lines 1206, 1216) all revert; no path that reads the oracle moves tokens. Reopening: guardians or governance unpause it (adminModule 1290); the team multisig is a guardian.
- Bounded: nothing else checks the price; the vault's collateral factor is applied to the forged rate itself.


### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-11: checked by casparschwa (Claude): the open question answered as in #1458 (no team multisig holds an auth that can switch the oracle), MEDIUM kept; the path's state is narrowed to a question.
- 2026-12-11: settled by casparschwa (Claude) for #1669: path state read from both user words and the Liquidity modules' source; MEDIUM kept.
