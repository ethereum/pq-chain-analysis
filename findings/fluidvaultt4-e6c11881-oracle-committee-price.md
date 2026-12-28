---
id: fluidvaultt4-e6c11881-oracle-committee-price
format: 2
title: "Fluid's cbBTC / USDT vault lends on reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "The pause also stops withdrawals of the positions inside, so it is no fix; a governance vote can replace the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe6c11881fa562e1553ac3877d3a2306e84c237ef"
  name: "FluidVaultT4"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe6c11881fa562e1553ac3877d3a2306e84c237ef#code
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
action: "Before unpausing, switch the vault's oracle to one that no ECDSA-signed report can override, through a governance vote."
evidence_level: source
checks:
- id: vault-oracle-derive
  source: "0xa87c5bc0c948389148867bdf089792eb31e6f8c4"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 400
  has: "AddressCalcs.addressCalc(DEPLOYER_CONTRACT, ((o_.vaultVariables2 >> 92) & X30))"
  says: "a borrow reads the price from the oracle derived from the deployer and the vault's 30-bit nonce"
  for: [what, evidence-1, notes]
- id: vault-cf
  source: "0xa87c5bc0c948389148867bdf089792eb31e6f8c4"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 434
  has: "revert FluidVaultError(ErrorTypes.Vault__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0xa87c5bc0c948389148867bdf089792eb31e6f8c4"
  file: "contracts/protocols/vault/vaultT4/coreModule/mainOperate.sol"
  line: 59
  has: "BORROW.borrow(uint(newDebtToken0_)"
  says: "the borrowed tokens are paid out of the debt pool"
  for: [what, notes]
- id: project
  source: "0xe6c11881fa562e1553ac3877d3a2306e84c237ef"
  file: "contracts/protocols/vault/vaultT4/coreModule/main.sol"
  line: 7
  has: "Fluid \"VaultT4\" (Vault Type 4). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-config
  call: "0xe6c11881fa562e1553ac3877d3a2306e84c237ef"
  fn: "constantsView()(address,address,address,address,address,address,address,address,address,address,address,address,uint256,uint256,bytes32,bytes32,bytes32,bytes32)"
  is: ["0x52aa899454998be5b000ad077a46bbe360f4e497", "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d", "0xa87c5bc0c948389148867bdf089792eb31e6f8c4", "0x644e0b92ef00847184acb0679d2f116d1fa66659", "0xb6ff36e7d04e6017e0323f1f92a8184370d48907", "0x4ec7b668baf70d4a4b0fc7941a7708a07b6d45be", "0xd0810e5cf08dcde266ecebef40cad806c7768d72", "0xd0810e5cf08dcde266ecebef40cad806c7768d72", "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf", "0xdac17f958d2ee523a2206206994597c13d831ec7", "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf", "0xdac17f958d2ee523a2206206994597c13d831ec7", 105, 40000, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x340002154be4a6a31000a403ef6300d115671760c70e69baa7494e70bacee1f3", "0xd79f09b4bb1422f94868e09ab0cfdf97adeef50b818547c142d32e62d8b58f8c"]
  says: "the vault's deployer is FluidContractFactory 0x4ec7b668 and its operate implementation is 0xa87c5bc0"
  for: [what, evidence-1, notes]
- id: vault-slot1
  call: "0xe6c11881fa562e1553ac3877d3a2306e84c237ef"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 9253540062647625867452169727574132241947754497
  says: "the configuration word holds oracle nonce 111 in bits 92-121"
  for: [what, evidence-1, notes]
- id: oracle-name
  call: "0x612d2e3198a5ce0c25094ddba59c95b770d5da86"
  fn: "infoName()(string)"
  is: "CBBTC/USDT dbtSh. per 1 colSh."
  says: "the derived oracle names this vault's pair"
  for: [what, evidence-1, notes]
- id: oracle-cl
  call: "0x612d2e3198a5ce0c25094ddba59c95b770d5da86"
  fn: "chainlinkOracleData()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [483544732961339398266393119346, "0xf4030086522a5beea4988f8ca5b36dbc97bee88c", false, 48332470560150000000000000000000, "0x3e7d1eab13ad0104d2750b8863b489d65364e32d", true, 10004552371465587986501497, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the oracle's conversion price comes from these Chainlink proxies"
  for: [what, evidence-2, notes]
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
- id: agg1-count
  source: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report needs f + 1 signatures"
  for: [notes]
- id: feed2-desc
  call: "0x3e7d1eab13ad0104d2750b8863b489d65364e32d"
  fn: "description()(string)"
  is: "USDT / USD"
  says: "the proxy names itself USDT / USD"
  for: [evidence-2, notes]
- id: feed2-agg
  call: "0x3e7d1eab13ad0104d2750b8863b489d65364e32d"
  fn: "aggregator()(address)"
  is: "0x9c41663bb8d6800c8050e2fbf98e86ad01c973e3"
  says: "the proxy reads the OCR aggregator 0x9c41663b"
  for: [evidence-2]
- id: agg2-sig
  source: "0x9c41663bb8d6800c8050e2fbf98e86ad01c973e3"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: agg2-count
  source: "0x9c41663bb8d6800c8050e2fbf98e86ad01c973e3"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report needs f + 1 signatures"
  for: [notes]
- id: oracle-read
  source: "0x612d2e3198a5ce0c25094ddba59c95b770d5da86"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData()"
  says: "the oracle reads each feed with latestRoundData and no bound of its own"
  for: [what, notes]
- id: vault-auth
  source: "0xe6c11881fa562e1553ac3877d3a2306e84c237ef"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/main.sol"
  line: 805
  has: "isVaultAuth(address(this), msg.sender)"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: update-oracle
  source: "0x644e0b92ef00847184acb0679d2f116d1fa66659"
  file: "contracts/protocols/vault/vaultTypesCommon/adminModule/main.sol"
  line: 162
  has: "function updateOracle(uint newOracleNonce_)"
  says: "the admin module replaces the vault's oracle with another derived one"
  for: [justification, action, notes, upgradeable]
- id: factory-auth
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x2386dc45added673317ef068992f19421b481f4c"]
  is: true
  says: "Fluid's governance timelock is a global auth of the vault factory"
  for: [justification, action, notes, admin]
- id: tl-gov
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002386dc45added673317ef068992f19421b481f4c"
  says: "the Liquidity proxy's admin is that timelock"
  for: [notes]

- id: feed1-round
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "latestRoundData()(uint80,int256,uint256,uint256,uint80)"
  is: [129127208515966888994, 4833247056015, 1796908004, 1796908019, 129127208515966888994]
  says: "the BTC / USD proxy's latest answer is 4,833,247,056,015 at the block"
  for: [notes]
- id: rate-real
  call: "0x612d2e3198a5ce0c25094ddba59c95b770d5da86"
  fn: "getExchangeRateOperate()(uint256)"
  is: 265265867508663490617342211
  says: "the oracle's operate rate is 0.2653 at the block (1e27 scale)"
  for: [what, notes]
- id: rate-tenth
  call: "0x612d2e3198a5ce0c25094ddba59c95b770d5da86"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0xf4030086522a5beea4988f8ca5b36dbc97bee88c": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000070000000000006c22000000000000000000000000000000000000000000000000000000708865bb41000000000000000000000000000000000000000000000000000000006b1aa3e4000000000000000000000000000000000000000000000000000000006b1aa3f30000000000000000000000000000000000000000000000070000000000006c22"}}
  is: 26526586573740114112143391
  says: "with the BTC / USD proxy stubbed to answer a tenth of the real answer, the operate rate is 0.0265"
  for: [what, justification, notes]
- id: rate-half
  call: "0x612d2e3198a5ce0c25094ddba59c95b770d5da86"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0xf4030086522a5beea4988f8ca5b36dbc97bee88c": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000070000000000006c2200000000000000000000000000000000000000000000000000000232a9fca847000000000000000000000000000000000000000000000000000000006b1aa3e4000000000000000000000000000000000000000000000000000000006b1aa3f30000000000000000000000000000000000000000000000070000000000006c22"}}
  is: 132632933754331745308671105
  says: "with the BTC / USD proxy stubbed to answer half the real answer, the operate rate is 0.1326"
  for: [what, justification, notes]
- id: rate-double
  call: "0x612d2e3198a5ce0c25094ddba59c95b770d5da86"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0xf4030086522a5beea4988f8ca5b36dbc97bee88c": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000070000000000006c22000000000000000000000000000000000000000000000000000008caa7f2a11e000000000000000000000000000000000000000000000000000000006b1aa3e4000000000000000000000000000000000000000000000000000000006b1aa3f30000000000000000000000000000000000000000000000070000000000006c22"}}
  is: 530531735017326981234684423
  says: "with the BTC / USD proxy stubbed to answer twice the real answer, the operate rate is 0.5305"
  for: [what, justification, notes]
- id: rate-ten
  call: "0x612d2e3198a5ce0c25094ddba59c95b770d5da86"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0xf4030086522a5beea4988f8ca5b36dbc97bee88c": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000070000000000006c2200000000000000000000000000000000000000000000000000002bf547bd2596000000000000000000000000000000000000000000000000000000006b1aa3e4000000000000000000000000000000000000000000000000000000006b1aa3f30000000000000000000000000000000000000000000000070000000000006c22"}}
  is: 135599588616567685617822439
  says: "with the BTC / USD proxy stubbed to answer ten times the real answer, the operate rate is 0.1356"
  for: [what, justification, notes]
- id: fx-team-global
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "Fluid's team multisig 0x4f6f977a holds no global auth"
  for: [notes]
- id: fx-team-vault
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isVaultAuth(address,address)(bool)"
  args: ["0xe6c11881fa562e1553ac3877d3a2306e84c237ef", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "nor an auth on this vault"
  for: [notes]
- id: operate-open
  source: "0xe6c11881fa562e1553ac3877d3a2306e84c237ef"
  file: "contracts/protocols/vault/vaultT4/coreModule/main.sol"
  lines: [117, 129]
  has: "external"
  says: "operate is an external entry with no auth gate: any user can move the vault's position"
  for: [notes]
- id: t4-liquidity-skip
  source: "0xa87c5bc0c948389148867bdf089792eb31e6f8c4"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  lines: [512, 534]
  has: "VAULT_T4_SMART_COL_SMART_DEBT_TYPE"
  says: "a T4 operate skips the Liquidity layer's deposit and payback calls; its positions live in its DEX pool"
  for: [notes]
- id: pool-perfect-calls
  source: "0xa87c5bc0c948389148867bdf089792eb31e6f8c4"
  file: "contracts/protocols/vault/vaultT4/coreModule/mainOperate.sol"
  lines: [93, 190]
  has: "depositPerfect"
  says: "the T4 operate path moves positions through the pool's perfect functions"
  for: [notes]
- id: pool-word-schema
  source: "0xd0810e5cf08dcde266ecebef40cad806c7768d72"
  file: "contracts/protocols/dex/poolT1/common/variables.sol"
  lines: [49, 57]
  has: "is user allowed to supply? 0 = not allowed, 1 = allowed"
  says: "the pool's per-user word: an allowed flag at bit 0, a last process at 129-161, and bits 218-255 empty: no pause flag"
  for: [notes]
- id: pool-word-reads
  source: "0xa87c5bc0c948389148867bdf089792eb31e6f8c4"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 471
  has: "SUPPLY.readFromStorage(USER_SUPPLY_SLOT)"
  says: "on a withdrawal the path reads the vault's pool word for the withdrawal limit"
  for: [notes]
- id: pool-pause-swap
  source: "0xd0810e5cf08dcde266ecebef40cad806c7768d72"
  file: "contracts/protocols/dex/poolT1/coreModule/core/main.sol"
  line: 57
  has: "DexT1__SwapAndArbitragePaused"
  says: "the pool's dex-level pause reverts swaps and arbitrage only"
  for: [notes]
- id: pool-supply-word
  storage: "0xd0810e5cf08dcde266ecebef40cad806c7768d72"
  slot: "0x340002154be4a6a31000a403ef6300d115671760c70e69baa7494e70bacee1f3"
  is: "0x00000000000a00ffffff0004d1eba246000000000000000127c1cd59faa3d61c"
  says: "the vault's pool supply word at the block: allowed flag 0, the pool's supply gate shut"
  for: [justification, notes]
- id: pool-borrow-word
  storage: "0xd0810e5cf08dcde266ecebef40cad806c7768d72"
  slot: "0xd79f09b4bb1422f94868e09ab0cfdf97adeef50b818547c142d32e62d8b58f8c"
  is: "0x00000050000a00ffffff0004d1eba07f3d80000000000037806e51d02824c018"
  says: "the vault's pool borrow word at the block: allowed flag 0, the pool's borrow gate shut"
  for: [notes]
- id: pool-pause-word
  storage: "0xd0810e5cf08dcde266ecebef40cad806c7768d72"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x80fa3e88459540c097d64000000000000000007e903e8fa0c3500c35000007d3"
  says: "the pool's dexVariables2 word at the block: the swap pause, bit 255, is set (swaps and arbitrage only)"
  for: [notes]
- id: op-recent
  logs: "0xe6c11881fa562e1553ac3877d3a2306e84c237ef"
  topic: "0xfef64760e30a41b9d5ba7dd65ff7236a61d89ed8b44c67a29e84db1a67513a1c"
  from: 23616920
  to: 23616920
  min: 1
  says: "the vault's last LogOperate: block 23,616,920, 2,383,080 blocks before the card's block"
  for: [notes]
- id: pool-gate-supply
  source: "0x4a7cbfc1a8d877b2af24d5f5d85e4b14ff333870"
  file: "contracts/protocols/dex/poolT1/coreModule/core/perfectOperationsAndSwapOut.sol"
  lines: [417, 496]
  has: "DexT1__UserSupplyInNotOn"
  says: "the pool reverts a paused user's depositPerfect and withdrawPerfect"
  for: [justification, notes]
- id: pool-gate-borrow
  source: "0x4a7cbfc1a8d877b2af24d5f5d85e4b14ff333870"
  file: "contracts/protocols/dex/poolT1/coreModule/core/perfectOperationsAndSwapOut.sol"
  lines: [581, 663]
  has: "DexT1__UserDebtInNotOn"
  says: "the pool reverts a paused user's borrowPerfect and paybackPerfect"
  for: [notes]
- id: fallback-auth
  source: "0xd0810e5cf08dcde266ecebef40cad806c7768d72"
  file: "contracts/protocols/dex/poolT1/coreModule/core/main.sol"
  lines: [780, 781]
  has: "DEX_FACTORY.isGlobalAuth(msg.sender)"
  says: "the pool's fallback, which routes pauseUser and unpauseUser, accepts only a DEX factory global or per-dex auth"
  for: [notes]
- id: pause-events
  logs: "0xd0810e5cf08dcde266ecebef40cad806c7768d72"
  topic: "0xe785e6d4f9f1321c6c8d597385ff4ebcff4a597d59ac3911b5052fbf805eb6c9"
  from: 23640860
  to: 23640860
  has: "000000000000000000000000e6c11881fa562e1553ac3877d3a2306e84c237ef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  says: "the pool's admin paused the vault's supply and borrow in one transaction at block 23,640,860"
  for: [what, notes]
- id: pause-tx
  tx: "0x23968e927ed69cbba832616d9f2c8155c594565142212a950dde913abac4bfaa"
  ok: true
  says: "the pause transaction"
  for: [notes]
- id: dex-factory-auth
  call: "0x91716c4eda1fb55e84bf8b4c7085f84285c19085"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x2386dc45added673317ef068992f19421b481f4c"]
  is: true
  says: "Fluid's governance timelock is a global auth of the DEX factory, so it can unpause the vault"
  for: [notes]

- id: pool-word-shares
  source: "0xd0810e5cf08dcde266ecebef40cad806c7768d72"
  file: "contracts/protocols/dex/poolT1/common/variables.sol"
  line: 50
  has: "user supply amount/shares; BigMath: 56 | 8"
  says: "bits 1-64 of that word are the vault's supply shares"
  for: [justification, notes]
- id: pool-word-debt
  source: "0xd0810e5cf08dcde266ecebef40cad806c7768d72"
  file: "contracts/protocols/dex/poolT1/common/variables.sol"
  line: 67
  has: "user debt amount/shares; BigMath: 56 | 8"
  says: "and bits 1-64 of the borrow word its debt shares"
  for: [notes]
sources:
- who: "skylenet:T-01a26241-0c96-7246-b52e-e3d612eddbb8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26,600,000. The card's one open question (Is the path live?) is answered: the operate path exists but the pool's admin has paused the vault's user operations on both sides. The pool's per-user supply and borrow words carry allowed flag 0 at the block; the LogPauseUser event pins the pause to block 23,640,860 (both sides in one transaction); the perfect-operation gates revert for a paused user; the last LogOperate (23,616,920) predates the pause. Unpausing routes through the pool's fallback, which accepts only a DEX-factory global or per-dex auth, and Fluid's InstaTimelock holds a global auth on the DEX factory. The forged-report exposure is therefore held shut by one known operator's setting, so the card re-rates MEDIUM to LOW by rubric step 3 (#1838). The card's two-feed oracle (BTC / USD and USDT / USD) keeps both aggregators' signature checks."
  claims: "e05effb7f744d0d3702f5f81d51115287c05bb019970c3b43abc3d671f4b784d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pause also refuses withdrawals while positions are inside, so the path counts as open; the oracle changes by a governance vote: MEDIUM."
  claims: "d6cc0fc5cb3814e2702074848edc9d9e4fc55719ff4683e2c4112852a46ce1aa"
related: []
---

## What happens

Fluid's cbBTC / USDT vault lends a debt position against a cbBTC / USDT collateral position at its oracle's price. Prices come from Chainlink's BTC / USD and USDT / USD reports, signed by node keys with ECDSA. The pool's admin has paused the vault; unpausing restores the exposure.

## Evidence

- The [vault](https://etherscan.io/address/0xe6c11881fa562e1553ac3877d3a2306e84c237ef#code) derives its oracle from the factory and a nonce, and refuses a position above its collateral factor.
- The [oracle](https://etherscan.io/address/0x612d2e3198a5ce0c25094ddba59c95b770d5da86#code) converts the pool's reserves with Chainlink's BTC / USD and USDT / USD report.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0x4a3411ac2948b33c69666b35cc6d055b27ea84f1#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault is a FluidVaultT4: its collateral and debt are both positions in the cbBTC / USDT DEX pool (0xd0810e5c…). The oracle is not stored: vaultVariables2 bits 92-121 hold a 30-bit nonce , and the operate implementation 0xa87c5bc0… computes the oracle with AddressCalcs.addressCalc(DEPLOYER_CONTRACT, nonce) at mainOperate.sol line 400. The deployer is FluidContractFactory 0x4ec7b668…; nonce 111 gives 0x612d2e31…, whose infoName is CBBTC/USDT dbtSh. per 1 colSh. The collateral-factor check is line 434; the borrow is paid out of the debt pool at vaultT4/mainOperate.sol line 59. The oracle is DexSmartT4CLOracle: its conversion price is _getChainlinkExchangeRate() over BTC / USD 0xf4030086…, USDT / USD 0x3e7d1eab…, each read with latestRoundData and no bound of its own (chainlinkOracleImpl.sol line 150). Each aggregator needs f + 1 signatures (OCR2Aggregator.sol line 665), recovered with ecrecover (line 677). The admin module can set another nonce through updateOracle (adminModule line 162), reached only through the factory's global auth, the InstaTimelock (isGlobalAuth true).

Stubbed run: each stubbed check replaces the feed proxy's code (state override) with a stub answering the real round times a factor. The USDT / USD feed stays real. The rate does not cancel and is not monotone: up to +100%, down to -90%. The operate path is paused: the pool's admin paused the vault's supply and borrow (LogPauseUser at 23,640,860); the last operate predates it, and unpausing needs a DEX-factory global or per-dex auth, which the InstaTimelock holds.

### Checks

- Both pool words carry allowed flag 0, so the vault is paused. Bits 1-64 of the same words still record 681.97 supply shares and 221.61 debt shares, and the paused pool refuses withdrawPerfect and paybackPerfect (pool-gate-supply, pool-gate-borrow): the pause holds users' positions. Rated as if open (census on #5908, 2026-12-28), MEDIUM by the fix, a governance vote, as fluidvaultt4-469d8c79.
- The oracle's fix is a governance vote (updateOracle, factory global auth). The team multisig 0x4f6f977a holds no global auth and no auth on this vault.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM (a governance timelock changes the oracle).
- 2026-12-11: checked by casparschwa (Claude): kept a candidate; whether a forged price moves the rate is narrowed to a question.
- 2026-12-11: #1669: forged-price rates read (casparschwa, Claude).
- 2026-12-11: #1730: stubbed rates re-run with `override`; team auth read (CPerezz, Claude).
- 2026-12-11: checked by parithosh:01a25fd0-9680 (Zhipu GLM): the path is paused by the pool's admin; re-rated MEDIUM to LOW by step 3 (#1838: one known operator's setting); confirmed.
- 2026-12-28: LOW to MEDIUM (#5908), step 3: the pause leaves users' positions inside, so it is rated as if open; the pool words read again for the shares they hold.
