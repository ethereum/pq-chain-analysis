---
id: fluidvaultt1-b24ebfe4-oracle-committee-price
format: 2
title: "Fluid's weETH / sUSDS vault lends on reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "Forged Chainlink reports set the price for a paused vault guardians can reopen; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f#code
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
  source: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.VaultT1__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "/// @notice Fluid \"VaultT1\" (Vault Type 1). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 87010919481572681382658432908561346436228043082341513375442717786148114016016
  says: "the vault's configuration word holds the oracle 0xc05e6f69 above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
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
  call: "0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6"
  fn: "getOracleHopSources()((address,bool,uint256,uint256,uint8)[])"
  is: 
  - ["0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22", false, 1000000000, 1, 2]
  - ["0x0000000000000000000000000000000000000000", false, 1, 1, 3]
  - ["0x8fffffd4afb6115b954bd326cbe7b4ba576818f6", false, 10000000000000000000000000000000, 1, 2]
  - ["0x23f966de6c008601972a8057b5767f70e91cf66f", true, 1, 1, 0]
  - ["0x0000000000000000000000000000000000000000", false, 0, 0, 0]
  says: "the oracle's configured hops, in the order it multiplies them"
  for: [what, evidence-2, notes]
- id: oracle-read-cl
  source: "0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 138
  has: "rate_ = _readChainlinkSource(source_);"
  says: "a Chainlink hop is read through the Chainlink source reader"
  for: [what, evidence-2]
- id: oracle-combine
  source: "0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6"
  file: "contracts/oracle/oracles/genericOracleBase.sol"
  line: 162
  has: "rate_ = (curHopsRate_ * rate_) / (10 ** OracleUtils.RATE_OUTPUT_DECIMALS); // combine with current hops rate"
  says: "the hop's answer is multiplied into the rate"
  for: [what, notes]
- id: oracle-operate
  source: "0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6"
  file: "contracts/oracle/oracles/genericUniV3CheckedOracle.sol"
  line: 66
  has: "exchangeRate_ = _getHopsExchangeRate(true);"
  says: "the operate rate is the combined hops"
  for: [what]
- id: feed-read
  source: "0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6"
  file: "contracts/oracle/sourceReaders/chainlinkSourceReader.sol"
  line: 8
  has: "try IChainlinkAggregatorV3(feed_).latestRoundData() returns ("
  says: "the Chainlink answer is read with no bound or age check"
  for: [what, notes]
- id: oracle-u3data
  call: "0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6"
  fn: "uniV3CheckOracleData()(uint256,uint256,uint256)"
  is: [300, 2, 1]
  says: "the Uniswap rate is the main source with Chainlink as its check"
  for: [what, notes]
- id: oracle-u3check
  source: "0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 188
  has: "if (OracleUtils.isRateOutsideDelta(exchangeRate_, checkRate_, _RATE_CHECK_MAX_DELTA_PERCENT)) {"
  says: "the oracle compares the Uniswap rate with the Chainlink rate"
  for: [what, notes]
- id: oracle-u3clwins
  source: "0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 207
  has: "return checkRate_;"
  says: "when they differ by more than the tolerance, the oracle returns the Chainlink rate"
  for: [what, evidence-2]
- id: oracle-cl-data
  call: "0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6"
  fn: "chainlinkOracleData()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [1476388605417660420, "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4", true, 1476388605417660420, "0x0000000000000000000000000000000000000000", false, 0, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the Uniswap check reads the USDC / ETH Chainlink proxy"
  for: [what, evidence-2, notes]
- id: feed1-desc
  call: "0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22"
  fn: "description()(string)"
  is: "weETH / ETH"
  says: "the proxy names itself weETH / ETH"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22"
  fn: "aggregator()(address)"
  is: "0x0f316f6b0c2e2ebe3c3a8b23f6c61009238d51fd"
  says: "the proxy reads the OCR aggregator 0x0f316f6b"
  for: [evidence-2]
- id: agg1-sig
  source: "0x0f316f6b0c2e2ebe3c3a8b23f6c61009238d51fd"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: feed2-desc
  call: "0x8fffffd4afb6115b954bd326cbe7b4ba576818f6"
  fn: "description()(string)"
  is: "USDC / USD"
  says: "the proxy names itself USDC / USD"
  for: [evidence-2, notes]
- id: feed2-agg
  call: "0x8fffffd4afb6115b954bd326cbe7b4ba576818f6"
  fn: "aggregator()(address)"
  is: "0x54bcc589d9743e521c64233706fc8cb36d275b07"
  says: "the proxy reads the OCR aggregator 0x54bcc589"
  for: [evidence-2]
- id: agg2-sig
  source: "0x54bcc589d9743e521c64233706fc8cb36d275b07"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: feed3-desc
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "description()(string)"
  is: "USDC / ETH"
  says: "the proxy names itself USDC / ETH"
  for: [evidence-2, notes]
- id: feed3-agg
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "aggregator()(address)"
  is: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  says: "the proxy reads the OCR aggregator 0x26ae9b95"
  for: [evidence-2]
- id: agg3-sig
  source: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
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
  args: ["0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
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
  call: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  data: "0xb7791bf2"
  is: "0x00000000000000000000000052aa899454998be5b000ad077a46bbe360f4e497000000000000000000000000324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d0000000000000000000000005ddf07980add152d518ae463269e1a97e93ee1a9000000000000000000000000bd6c8ee7cb9a13333e043c4d5fcf3ac125f7f890000000000000000000000000cd5fe23c85820f7b72d0926fc9b05b43e359b7ee000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000005bd4cf6f2f51dbaea40476315a1484b80d6fd1a75ae966e074cc2e1bbb21e1cd1928e5024de98b800deddc6c8fed08100372277551494fb432a9670410e41744d68cb65cf9f36c4157a0a51d901c0546754506ad93b6cc08e1de314618251f6583f045eb2973533307d5a2b81e0e6c612e58ec6a2294963a9e551da86769eaf002"
  says: "the vault's constants name its user borrow slot at the Liquidity layer, 0xf045eb29…"
  for: [notes]
- id: ub-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0xf045eb2973533307d5a2b81e0e6c612e58ec6a2294963a9e551da86769eaf002"
  is: "0x80000050000a00ffffff0004d48e9616000000000000280046dc17bcf01cd401"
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
  source: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1206
  has: "// payback at liquidity"
  says: "a liquidation pays back debt at the Liquidity layer"
  for: [notes]
- id: liq-withdraw
  source: "0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1216
  has: "LIQUIDITY.operate(SUPPLY_TOKEN, -int(actualColAmt_), 0, to_, address(0), new bytes(0));"
  says: "and then withdraws the collateral it pays the liquidator"
  for: [notes]
- id: us-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x8cb65cf9f36c4157a0a51d901c0546754506ad93b6cc08e1de314618251f6583"
  is: "0x8000000003542c0054602710d48e96160000000000000000000e8d4a51000201"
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
- id: held-weeth
  call: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  fn: balanceOf(address)(uint256)
  args: ["0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"]
  is: 0
  says: "The vault holds 0 weETH at the block"
  for: [notes]
- id: held-susds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: balanceOf(address)(uint256)
  args: ["0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f"]
  is: 0
  says: "The vault holds 0 sUSDS at the block"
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
  claims: "353962d1902632f7b10966cbf23ba995d6320489dcb3a82422fefe635880a4cf"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok: oracle read per borrow; 3 Chainlink OCR ecrecover hops; no team auth; card states path dormant (ub-word/us-word pause mode 2), guardians can reopen (adminModule 1290)."
  claims: "59faedb337d4ce2e9cd8e0125474fa710439b3c49909bec6ece0cbdb477a5791"
related: []
---

## What happens

Fluid's weETH / sUSDS vault lends sUSDS against weETH at its oracle's price. The oracle multiplies 4 rate hops, 3 of them Chainlink reports signed by node keys with ECDSA. A forged report would let a borrower take sUSDS; the vault is paused, and its guardians can reopen it.

## Evidence

- The [vault](https://etherscan.io/address/0xb24ebfe45bf2c6edd12186fd17550527f9cbeb3f#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0xc05e6f692e1fdccc19b5e3253dc9cef2563906d6#code) multiplies three Chainlink reports and a Uniswap rate checked against Chainlink.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0x0f316f6b0c2e2ebe3c3a8b23f6c61009238d51fd#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault's operate path reads the oracle stored in vaultVariables2 (main.sol line 422), refuses a position above the collateral factor at that rate (line 455) and pays the borrow from the Liquidity layer (line 558). The FluidGenericUniV3CheckedOracle 0xc05e6f69 combines a Chainlink hop on weETH / ETH, a UniV3Checked hop, a Chainlink hop on USDC / USD and sUSDS's share price (0x23f966de) (genericOracleBase line 162); each Chainlink answer is read with latestRoundData and no bound or age check (chainlinkSourceReader line 8). The UniV3Checked hop takes the Uniswap rate checked against the USDC / ETH Chainlink proxy (uniV3CheckCLRSOracle lines 188 and 207: Chainlink wins above a 3% gap). The feeds are weETH / ETH 0x5c9c449b (aggregator 0x0f316f6b), USDC / USD 0x8fffffd4 (aggregator 0x54bcc589), USDC / ETH 0x986b5e1e (aggregator 0x26ae9b95); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged report sets that rate: a borrower can take more sUSDS than the collateral is worth, and an answer the other way lets liquidations take healthy positions.

### Checks

- Value basis held: the vault holds no weETH or sUSDS (checks held-weeth, held-susds; ETH 0, other tokens not read). Deposits and loans sit in the Liquidity layer 0x52aa8994, where it owed about 0 sUSDS against a limit of about 0. Its core module has no owner sweep; the admin module was not listed.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- No team key can switch the oracle: Fluid's team multisig 0x4f6f977a holds no global auth and no auth on this vault; the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch; the factory owner, VaultFactoryOwner 0xb031913c, grants auths and runs spells only for governance.
- Path dormant: the Liquidity layer pauses both sides of this vault (checks ub-word, us-word), so a borrow, a payback, a withdrawal and a liquidation (payback then withdrawal, vault lines 1206, 1216) all revert; no path that reads the oracle moves tokens. Reopening: guardians or governance unpause it (adminModule 1290); the team multisig is a guardian.
- Bounded: nothing else checks the price; the vault's collateral factor is applied to the forged rate itself.


### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-11: checked by casparschwa (Claude): the open question answered as in #1458 (no team multisig holds an auth that can switch the oracle), MEDIUM kept; the path's state is narrowed to a question.
- 2026-12-11: settled by casparschwa (Claude) for #1669: path state read from both user words and the Liquidity modules' source; MEDIUM kept.
