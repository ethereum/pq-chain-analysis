---
id: fluidvaultt4-af861f04-oracle-committee-price
format: 2
title: "Fluid's USDC / ETH vault lends on reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "The pause also stops withdrawals of the positions inside, so it is no fix; a governance vote can replace the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  name: "FluidVaultT4"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaf861f04304216a0ceea709d87556c826109e7f3#code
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
  source: "0x43a55004029f83f46a2850965502519b2c948c81"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 400
  has: "AddressCalcs.addressCalc(DEPLOYER_CONTRACT, ((o_.vaultVariables2 >> 92) & X30))"
  says: "a borrow reads the price from the oracle derived from the deployer and the vault's 30-bit nonce"
  for: [what, evidence-1, notes]
- id: vault-cf
  source: "0x43a55004029f83f46a2850965502519b2c948c81"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 434
  has: "revert FluidVaultError(ErrorTypes.Vault__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x43a55004029f83f46a2850965502519b2c948c81"
  file: "contracts/protocols/vault/vaultT4/coreModule/mainOperate.sol"
  line: 59
  has: "BORROW.borrow(uint(newDebtToken0_)"
  says: "the borrowed tokens are paid out of the debt pool"
  for: [what, notes]
- id: project
  source: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  file: "contracts/protocols/vault/vaultT4/coreModule/main.sol"
  line: 7
  has: "Fluid \"VaultT4\" (Vault Type 4). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-config
  call: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  fn: "constantsView()(address,address,address,address,address,address,address,address,address,address,address,address,uint256,uint256,bytes32,bytes32,bytes32,bytes32)"
  is: ["0x52aa899454998be5b000ad077a46bbe360f4e497", "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d", "0x43a55004029f83f46a2850965502519b2c948c81", "0x644e0b92ef00847184acb0679d2f116d1fa66659", "0xf38478d055020bbc173734dc62d88b749eb99b59", "0x4ec7b668baf70d4a4b0fc7941a7708a07b6d45be", "0x2886a01a0645390872a9eb99dae1283664b0c524", "0x2886a01a0645390872a9eb99dae1283664b0c524", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", 62, 40000, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x4c1773669a805d69f15e8f0158ecf3c5a60f0b6c7d3f9a70f0394513020b8ee2", "0x6008dfbf76381f956d4d997b8697dac2d89733adff4319f3a2a71a163404ac63"]
  says: "the vault's deployer is FluidContractFactory 0x4ec7b668 and its operate implementation is 0x43a55004"
  for: [what, evidence-1, notes]
- id: vault-slot1
  call: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 9218264754883710326772488410876029022127587329
  says: "the configuration word holds oracle nonce 60 in bits 92-121"
  for: [what, evidence-1, notes]
- id: oracle-name
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "infoName()(string)"
  is: "USDC/ETH dbtSh. per 1 colSh."
  says: "the derived oracle names this vault's pair"
  for: [what, evidence-1, notes]
- id: oracle-cl
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "chainlinkOracleData()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [677328446135702000000000000000000000, "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4", false, 677328446135702000000000000000000000, "0x0000000000000000000000000000000000000000", false, 0, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the oracle's conversion price comes from these Chainlink proxies"
  for: [what, evidence-2, notes]
- id: feed1-desc
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "description()(string)"
  is: "USDC / ETH"
  says: "the proxy names itself USDC / ETH"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "aggregator()(address)"
  is: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  says: "the proxy reads the OCR aggregator 0x26ae9b95"
  for: [evidence-2]
- id: agg1-sig
  source: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: agg1-count
  source: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report needs f + 1 signatures"
  for: [notes]
- id: oracle-read
  source: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData()"
  says: "the oracle reads each feed with latestRoundData and no bound of its own"
  for: [what, notes]
- id: vault-auth
  source: "0xaf861f04304216a0ceea709d87556c826109e7f3"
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
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "latestRoundData()(uint80,int256,uint256,uint256,uint80)"
  is: [92233720368547766109, 677328446135702, 1796906500, 1796906531, 92233720368547766109]
  says: "the USDC / ETH proxy's latest answer is 677,328,446,135,702 at the block"
  for: [notes]
- id: rate-real
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  is: 288375625196267683603084914
  says: "the oracle's operate rate is 0.2884 at the block (1e27 scale)"
  for: [what, notes]
- id: rate-tenth
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d00000000000000000000000000000000000000000000000000003d9a48248fc2000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 25608283229098660727991142
  says: "with the USDC / ETH proxy stubbed to answer a tenth of the real answer, the operate rate is 0.0256"
  for: [what, justification, notes]
- id: rate-half
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d0000000000000000000000000000000000000000000000000001340368b6cecb000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 128041416145495329782017153
  says: "with the USDC / ETH proxy stubbed to answer half the real answer, the operate rate is 0.1280"
  for: [what, justification, notes]
- id: rate-double
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d0000000000000000000000000000000000000000000000000004d00da2db3b2c000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 132413334037411317714361937
  says: "with the USDC / ETH proxy stubbed to answer twice the real answer, the operate rate is 0.1324"
  for: [what, justification, notes]
- id: rate-ten
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d000000000000000000000000000000000000000000000000001810442e4827dc000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 26482666807482219939782796
  says: "with the USDC / ETH proxy stubbed to answer ten times the real answer, the operate rate is 0.0265"
  for: [what, justification, notes]
- id: rate-up
  call: "0x9c9cad6dd23fbdcda3348726c306baf20c428c4c"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d00000000000000000000000000000000000000000000000000022a6c89490dd3000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 302297252987828905185512172
  says: "with the USDC / ETH proxy stubbed to answer 90% of the real answer, the operate rate is 0.3023"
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
  args: ["0xaf861f04304216a0ceea709d87556c826109e7f3", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "nor an auth on this vault"
  for: [notes]
- id: operate-open
  source: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  file: "contracts/protocols/vault/vaultT4/coreModule/main.sol"
  lines: [117, 129]
  has: "external"
  says: "operate is an external entry with no auth gate: any user can move the vault's position"
  for: [notes]
- id: t4-liquidity-skip
  source: "0x43a55004029f83f46a2850965502519b2c948c81"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  lines: [512, 534]
  has: "VAULT_T4_SMART_COL_SMART_DEBT_TYPE"
  says: "a T4 operate skips the Liquidity layer's deposit and payback calls; its positions live in its DEX pool"
  for: [notes]
- id: pool-perfect-calls
  source: "0x43a55004029f83f46a2850965502519b2c948c81"
  file: "contracts/protocols/vault/vaultT4/coreModule/mainOperate.sol"
  lines: [93, 190]
  has: "depositPerfect"
  says: "the T4 operate path moves positions through the pool's perfect functions"
  for: [notes]
- id: pool-word-schema
  source: "0x2886a01a0645390872a9eb99dae1283664b0c524"
  file: "contracts/protocols/dex/poolT1/common/variables.sol"
  lines: [49, 57]
  has: "is user allowed to supply? 0 = not allowed, 1 = allowed"
  says: "the pool's per-user word: an allowed flag at bit 0, a last process at 129-161, and bits 218-255 empty: no pause flag"
  for: [notes]
- id: pool-word-reads
  source: "0x43a55004029f83f46a2850965502519b2c948c81"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 471
  has: "SUPPLY.readFromStorage(USER_SUPPLY_SLOT)"
  says: "on a withdrawal the path reads the vault's pool word for the withdrawal limit"
  for: [notes]
- id: pool-pause-swap
  source: "0x2886a01a0645390872a9eb99dae1283664b0c524"
  file: "contracts/protocols/dex/poolT1/coreModule/core/main.sol"
  line: 57
  has: "DexT1__SwapAndArbitragePaused"
  says: "the pool's dex-level pause reverts swaps and arbitrage only"
  for: [notes]
- id: pool-supply-word
  storage: "0x2886a01a0645390872a9eb99dae1283664b0c524"
  slot: "0x4c1773669a805d69f15e8f0158ecf3c5a60f0b6c7d3f9a70f0394513020b8ee2"
  is: "0x00000000031a4800a8c02710ceafe18e00000000000000015e07f0a8d33ff00a"
  says: "the vault's pool supply word at the block: allowed flag 0, the pool's supply gate shut"
  for: [justification, notes]
- id: pool-borrow-word
  storage: "0x2886a01a0645390872a9eb99dae1283664b0c524"
  slot: "0x6008dfbf76381f956d4d997b8697dac2d89733adff4319f3a2a71a163404ac63"
  is: "0x00000050000a00ffffff0004ceafdcf78d000000000000357f1772ad0bc7fa04"
  says: "the vault's pool borrow word at the block: allowed flag 0, the pool's borrow gate shut"
  for: [notes]
- id: pool-pause-word
  storage: "0x2886a01a0645390872a9eb99dae1283664b0c524"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x80fa3e8d8d7231cecb945000000000000000002a307d1f40c3500c35000007d3"
  says: "the pool's dexVariables2 word at the block: the swap pause, bit 255, is set (swaps and arbitrage only)"
  for: [notes]
- id: op-recent
  logs: "0xaf861f04304216a0ceea709d87556c826109e7f3"
  topic: "0xfef64760e30a41b9d5ba7dd65ff7236a61d89ed8b44c67a29e84db1a67513a1c"
  from: 21370681
  to: 21370681
  min: 1
  says: "the vault's last LogOperate: block 21,370,681, 5,229,319 blocks before the card's block"
  for: [notes]
- id: pool-gate-supply
  source: "0x45316860c990de706a87ca25106ea45ffd10b146"
  file: "contracts/protocols/dex/poolT1/coreModule/core/perfectOperationsAndSwapOut.sol"
  lines: [417, 496]
  has: "DexT1__UserSupplyInNotOn"
  says: "the pool reverts a paused user's depositPerfect and withdrawPerfect"
  for: [justification, notes]
- id: pool-gate-borrow
  source: "0x45316860c990de706a87ca25106ea45ffd10b146"
  file: "contracts/protocols/dex/poolT1/coreModule/core/perfectOperationsAndSwapOut.sol"
  lines: [581, 663]
  has: "DexT1__UserDebtInNotOn"
  says: "the pool reverts a paused user's borrowPerfect and paybackPerfect"
  for: [notes]
- id: fallback-auth
  source: "0x2886a01a0645390872a9eb99dae1283664b0c524"
  file: "contracts/protocols/dex/poolT1/coreModule/core/main.sol"
  lines: [780, 781]
  has: "DEX_FACTORY.isGlobalAuth(msg.sender)"
  says: "the pool's fallback, which routes pauseUser and unpauseUser, accepts only a DEX factory global or per-dex auth"
  for: [notes]
- id: pause-events
  logs: "0x2886a01a0645390872a9eb99dae1283664b0c524"
  topic: "0xe785e6d4f9f1321c6c8d597385ff4ebcff4a597d59ac3911b5052fbf805eb6c9"
  from: 21374547
  to: 21374547
  has: "000000000000000000000000af861f04304216a0ceea709d87556c826109e7f300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  says: "the pool's admin paused the vault's supply and borrow in one transaction at block 21,374,547"
  for: [what, notes]
- id: pause-tx
  tx: "0x56eed072615c5d47beb9ca02ee2c6953048fd88133c23d659d4742f3b5cf5f35"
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
- id: pause-event-2
  logs: "0x2886a01a0645390872a9eb99dae1283664b0c524"
  topic: "0xe785e6d4f9f1321c6c8d597385ff4ebcff4a597d59ac3911b5052fbf805eb6c9"
  from: 26371133
  to: 26371133
  has: "000000000000000000000000af861f04304216a0ceea709d87556c826109e7f300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001"
  says: "the pool's admin paused the vault's borrow again at block 26,371,133, leaving its supply side unchanged (still shut at the card's block)"
  for: [notes]

- id: pool-word-shares
  source: "0x2886a01a0645390872a9eb99dae1283664b0c524"
  file: "contracts/protocols/dex/poolT1/common/variables.sol"
  line: 50
  has: "user supply amount/shares; BigMath: 56 | 8"
  says: "bits 1-64 of that word are the vault's supply shares"
  for: [justification, notes]
- id: pool-word-debt
  source: "0x2886a01a0645390872a9eb99dae1283664b0c524"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26,600,000. The card's one open question (Is the path live?) is answered: the operate path exists but the pool's admin has paused the vault's user operations on both sides. The pool's per-user supply and borrow words carry allowed flag 0 at the block; LogPauseUser events pin the pauses to block 21,374,547 (both sides) and block 26,371,133 (borrow set again, supply unchanged); the perfect-operation gates revert for a paused user; the last LogOperate (21,370,681) predates the pauses. Unpausing routes through the pool's fallback, which accepts only a DEX-factory global or per-dex auth, and Fluid's InstaTimelock holds a global auth on the DEX factory. The forged-report exposure is therefore held shut by one known operator's setting, so the card re-rates MEDIUM to LOW by rubric step 3 (#1838)."
  claims: "1b85d3a7debd5f41fb56aadd9070e4f2497b9086b13471ae5c66fe5cf9992706"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pause also refuses withdrawals while positions are inside, so the path counts as open; the oracle changes by a governance vote: MEDIUM."
  claims: "56d63a9432ee86a1dd43f5dab95e2bae939c0baace869c19ebd07e7284a8f58d"
related: []
---

## What happens

Fluid's USDC / ETH vault lends a debt position against a USDC / ETH collateral position at its oracle's price. The oracle converts the pool's reserves with Chainlink's USDC / ETH report, signed by node keys with ECDSA. The pool's admin has paused the vault; unpausing restores the exposure.

## Evidence

- The [vault](https://etherscan.io/address/0xaf861f04304216a0ceea709d87556c826109e7f3#code) derives its oracle from the factory and a nonce, and refuses a position above its collateral factor.
- The [oracle](https://etherscan.io/address/0x9c9cad6dd23fbdcda3348726c306baf20c428c4c#code) converts the pool's reserves with Chainlink's USDC / ETH report.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0x26ae9b951f84e6c28f58a92133c30e312d42e0fe#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault is a FluidVaultT4: its collateral and debt are both positions in the USDC / ETH DEX pool (0x2886a01a…). The oracle is not stored: vaultVariables2 bits 92-121 hold a 30-bit nonce , and the operate implementation 0x43a55004… computes the oracle with AddressCalcs.addressCalc(DEPLOYER_CONTRACT, nonce) at mainOperate.sol line 400. The deployer is FluidContractFactory 0x4ec7b668…; nonce 60 gives 0x9c9cad6d…, whose infoName is USDC/ETH dbtSh. per 1 colSh. The collateral-factor check is line 434; the borrow is paid out of the debt pool at vaultT4/mainOperate.sol line 59. The oracle is DexSmartT4CLOracle: its conversion price is _getChainlinkExchangeRate() over USDC / ETH 0x986b5e1e…, each read with latestRoundData and no bound of its own (chainlinkOracleImpl.sol line 150). Each aggregator needs f + 1 signatures (OCR2Aggregator.sol line 665), recovered with ecrecover (line 677). The admin module can set another nonce through updateOracle (adminModule line 162), reached only through the factory's global auth, the InstaTimelock (isGlobalAuth true).

Stubbed run: each stubbed check replaces the feed proxy's code (state override) with a stub answering the real round times a factor. The rate does not cancel and is not monotone: up to +5%, down to -91%. The operate path is paused: the pool's admin paused the vault's supply and borrow (LogPauseUser at 21,374,547; the borrow side again at 26,371,133); the last operate predates it, and unpausing needs a DEX-factory global or per-dex auth, which the InstaTimelock holds.

### Checks

- Both pool words carry allowed flag 0, so the vault is paused. Bits 1-64 of the same words still record 1.58 supply shares and 0.216 debt shares, and the paused pool refuses withdrawPerfect and paybackPerfect (pool-gate-supply, pool-gate-borrow): the pause holds users' positions. Rated as if open (census on #5908, 2026-12-28), MEDIUM by the fix, a governance vote, as fluidvaultt4-469d8c79.
- The oracle's fix is a governance vote (updateOracle, factory global auth). The team multisig 0x4f6f977a holds no global auth and no auth on this vault.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM (a governance timelock changes the oracle).
- 2026-12-11: checked by casparschwa (Claude): kept a candidate; whether a forged price moves the rate is narrowed to a question.
- 2026-12-11: #1669: forged-price rates read (casparschwa, Claude).
- 2026-12-11: #1730: stubbed rates re-run with `override`; team auth read (CPerezz, Claude).
- 2026-12-11: checked by parithosh:01a25fd0-9680 (Zhipu GLM): the path is paused by the pool's admin; re-rated MEDIUM to LOW by step 3 (#1838: one known operator's setting); confirmed; flagged for the lead on #1852.
- 2026-12-28: LOW to MEDIUM (#5908), step 3: the pause leaves users' positions inside, so it is rated as if open; the pool words read again for the shares they hold.
