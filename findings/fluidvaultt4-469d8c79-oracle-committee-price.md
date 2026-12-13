---
id: fluidvaultt4-469d8c79-oracle-committee-price
format: 2
title: "Fluid's USDC / ETH vault lends on reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged USDC / ETH report moves the price (down 90%, up 4% in a stubbed run); a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x469d8c7990b9072eef05d6349224621a71176213"
  name: "FluidVaultT4"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0x469d8c7990b9072eef05d6349224621a71176213#code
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
- id: vault-oracle-derive
  source: "0x5d37e6556837a99a0a319088f028e97a3e53d6ef"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 400
  has: "AddressCalcs.addressCalc(DEPLOYER_CONTRACT, ((o_.vaultVariables2 >> 92) & X30))"
  says: "a borrow reads the price from the oracle derived from the deployer and the vault's 30-bit nonce"
  for: [what, evidence-1, notes]
- id: vault-cf
  source: "0x5d37e6556837a99a0a319088f028e97a3e53d6ef"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 434
  has: "revert FluidVaultError(ErrorTypes.Vault__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x5d37e6556837a99a0a319088f028e97a3e53d6ef"
  file: "contracts/protocols/vault/vaultT4/coreModule/mainOperate.sol"
  line: 59
  has: "BORROW.borrow(uint(newDebtToken0_)"
  says: "the borrowed tokens are paid out of the debt pool"
  for: [what, notes]
- id: project
  source: "0x469d8c7990b9072eef05d6349224621a71176213"
  file: "contracts/protocols/vault/vaultT4/coreModule/main.sol"
  line: 7
  has: "Fluid \"VaultT4\" (Vault Type 4). Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-config
  call: "0x469d8c7990b9072eef05d6349224621a71176213"
  fn: "constantsView()(address,address,address,address,address,address,address,address,address,address,address,address,uint256,uint256,bytes32,bytes32,bytes32,bytes32)"
  is: ["0x52aa899454998be5b000ad077a46bbe360f4e497", "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d", "0x5d37e6556837a99a0a319088f028e97a3e53d6ef", "0x644e0b92ef00847184acb0679d2f116d1fa66659", "0xf38478d055020bbc173734dc62d88b749eb99b59", "0x4ec7b668baf70d4a4b0fc7941a7708a07b6d45be", "0x836951eb21f3df98273517b7249dceff270d34bf", "0x836951eb21f3df98273517b7249dceff270d34bf", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", 77, 40000, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x44e95af1a4b80e1d0a41945b4164bfd12931b0aedd85fff5741a218060df10e2", "0x629925fe56d781484b8bd1bcdd221b1ac6971f8ce2bbf1b574d486128e8558bb"]
  says: "the vault's deployer is FluidContractFactory 0x4ec7b668 and its operate implementation is 0x5d37e655"
  for: [what, evidence-1, notes]
- id: vault-slot1
  call: "0x469d8c7990b9072eef05d6349224621a71176213"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 9548951456804551114503406384363387731591626753
  says: "the configuration word holds oracle nonce 410 in bits 92-121"
  for: [what, evidence-1, notes]
- id: oracle-name
  call: "0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d"
  fn: "infoName()(string)"
  is: "USDC/ETH dbtSh. per 1 colSh."
  says: "the derived oracle names this vault's pair"
  for: [what, evidence-1, notes]
- id: oracle-cl
  call: "0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d"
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
  source: "0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d"
  file: "contracts/oracleV1_DEPRECATED/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData()"
  says: "the oracle reads each feed with latestRoundData and no bound of its own"
  for: [what, notes]
- id: vault-auth
  source: "0x469d8c7990b9072eef05d6349224621a71176213"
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
  call: "0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d"
  fn: "getExchangeRateOperate()(uint256)"
  is: 288762340001055094235068368
  says: "the oracle's operate rate is 0.2888 at the block (1e27 scale)"
  for: [what, notes]
- id: rate-tenth
  call: "0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d00000000000000000000000000000000000000000000000000003d9a48248fc2000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 38300773587304273613715255
  says: "with the USDC / ETH proxy stubbed to answer a tenth of the real answer, the operate rate is 0.0383"
  for: [what, justification, notes]
- id: rate-half
  call: "0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d0000000000000000000000000000000000000000000000000001340368b6cecb000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 191503867936524398447756977
  says: "with the USDC / ETH proxy stubbed to answer half the real answer, the operate rate is 0.1915"
  for: [what, justification, notes]
- id: rate-double
  call: "0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d0000000000000000000000000000000000000000000000000004d00da2db3b2c000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 147103145645032732899638892
  says: "with the USDC / ETH proxy stubbed to answer twice the real answer, the operate rate is 0.1471"
  for: [what, justification, notes]
- id: rate-ten
  call: "0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d000000000000000000000000000000000000000000000000001810442e4827dc000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 29420629129006533126351364
  says: "with the USDC / ETH proxy stubbed to answer ten times the real answer, the operate rate is 0.0294"
  for: [what, justification, notes]
- id: rate-up
  call: "0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d"
  fn: "getExchangeRateOperate()(uint256)"
  override: {"0x986b5e1e1755e3c2440e960477f25201b0a8bbd4": {"code": "0x60a0600c60003960a06000f30000000000000000000000000000000000000000000000050000000000001f5d00000000000000000000000000000000000000000000000000022a6c89490dd3000000000000000000000000000000000000000000000000000000006b1a9e04000000000000000000000000000000000000000000000000000000006b1a9e230000000000000000000000000000000000000000000000050000000000001f5d"}}
  is: 299770787103391949949272380
  says: "with the USDC / ETH proxy stubbed to answer 90% of the real answer, the operate rate is 0.2998"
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
  args: ["0x469d8c7990b9072eef05d6349224621a71176213", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "nor an auth on this vault"
  for: [notes]
- id: operate-open
  source: "0x469d8c7990b9072eef05d6349224621a71176213"
  file: "contracts/protocols/vault/vaultT4/coreModule/main.sol"
  lines: [117, 129]
  has: "external"
  says: "operate is an external entry with no auth gate: any user can move the vault's position"
  for: [notes]
- id: t4-liquidity-skip
  source: "0x5d37e6556837a99a0a319088f028e97a3e53d6ef"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  lines: [512, 534]
  has: "VAULT_T4_SMART_COL_SMART_DEBT_TYPE"
  says: "a T4 operate skips the Liquidity layer's deposit and payback calls; its positions live in its DEX pool"
  for: [notes]
- id: pool-perfect-calls
  source: "0x5d37e6556837a99a0a319088f028e97a3e53d6ef"
  file: "contracts/protocols/vault/vaultT4/coreModule/mainOperate.sol"
  lines: [93, 190]
  has: "depositPerfect"
  says: "the T4 operate path moves positions through the pool's perfect functions"
  for: [notes]
- id: pool-word-schema
  source: "0x836951eb21f3df98273517b7249dceff270d34bf"
  file: "contracts/protocols/dex/poolT1/common/variables.sol"
  lines: [49, 57]
  has: "is user allowed to supply? 0 = not allowed, 1 = allowed"
  says: "the pool's per-user word: an allowed flag at bit 0, a last process at 129-161, and bits 218-255 empty: no pause flag"
  for: [notes]
- id: pool-word-reads
  source: "0x5d37e6556837a99a0a319088f028e97a3e53d6ef"
  file: "contracts/protocols/vault/vaultTypesCommon/coreModule/mainOperate.sol"
  line: 471
  has: "SUPPLY.readFromStorage(USER_SUPPLY_SLOT)"
  says: "on a withdrawal the path reads the vault's pool word for the withdrawal limit"
  for: [notes]
- id: pool-pause-swap
  source: "0x836951eb21f3df98273517b7249dceff270d34bf"
  file: "contracts/protocols/dex/poolT1/coreModule/core/main.sol"
  line: 57
  has: "DexT1__SwapAndArbitragePaused"
  says: "the pool's dex-level pause reverts swaps and arbitrage only"
  for: [notes]
- id: pool-supply-word
  storage: "0x836951eb21f3df98273517b7249dceff270d34bf"
  slot: "0x44e95af1a4b80e1d0a41945b4164bfd12931b0aedd85fff5741a218060df10e2"
  is: "0x0000000002114a00546036b0d630934e0000000000000001653eb25b5dc91431"
  says: "the vault's pool supply word at the block: allowed flag 1, its last process the same day as the last operate"
  for: [notes]
- id: pool-borrow-word
  storage: "0x836951eb21f3df98273517b7249dceff270d34bf"
  slot: "0x629925fe56d781484b8bd1bcdd221b1ac6971f8ce2bbf1b574d486128e8558bb"
  is: "0x000008452e114a0054602ee0d63094e708800000000000399eb14a983341d02b"
  says: "the vault's pool borrow word at the block: allowed flag 1, its last process the same day as the last operate"
  for: [notes]
- id: pool-pause-word
  storage: "0x836951eb21f3df98273517b7249dceff270d34bf"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00fa3e8d8d7231cecb945000000000000000007e90320c8186a0186a00000fa3"
  says: "the pool's dexVariables2 word at the block: the swap pause, bit 255, is clear"
  for: [notes]
- id: op-recent
  logs: "0x469d8c7990b9072eef05d6349224621a71176213"
  topic: "0xfef64760e30a41b9d5ba7dd65ff7236a61d89ed8b44c67a29e84db1a67513a1c"
  from: 26587222
  to: 26587222
  min: 1
  says: "the vault's last LogOperate: block 26,587,222, 12,778 blocks before the card's block"
  for: [what, notes]
- id: op-tx
  tx: "0xb3012802e0c1798e93819721f923d376f5accf6d705263ee6401f016722344dc"
  ok: true
  says: "the vault's last operate transaction"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26,600,000. The card's one open question (Is the path live?) is answered by the new checks: operate is an external entry with no auth (operate-open), the T4 path skips the Liquidity layer and works through the pool's perfect functions (t4-liquidity-skip, pool-perfect-calls), the pool's per-user supply and borrow words both carry allowed flag 1 with last-process times matching the last operate (pool-supply-word, pool-borrow-word), the dex-level swap-pause bit is clear (pool-pause-word), and the last LogOperate is block 26,587,222, 12,778 blocks before the card's (op-recent, op-tx). The What happens section now states the vault is live, backed by op-recent; the earlier stub-rate sentence moved to the justification and checks, which still carry it. MEDIUM stands: the fix remains a governance vote (updateOracle through the factory's global auth)."
  claims: "d7ef9967e05b63fe78d287748c589aff32e63995bd73aa4a0339c0b0a34125f5"
related: []
---

## What happens

Fluid's USDC / ETH vault lends a debt position against a USDC / ETH collateral position at its oracle's price. The oracle converts the pool's reserves with Chainlink's USDC / ETH report, signed by node keys with ECDSA. The vault is live: it operated two days before the block.

## Evidence

- The [vault](https://etherscan.io/address/0x469d8c7990b9072eef05d6349224621a71176213#code) derives its oracle from the factory and a nonce, and refuses a position above its collateral factor.
- The [oracle](https://etherscan.io/address/0x317155c3eddb9ae57097d98b2954cb6cc7f38f6d#code) converts the pool's reserves with Chainlink's USDC / ETH report.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0x26ae9b951f84e6c28f58a92133c30e312d42e0fe#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

The vault is a FluidVaultT4: its collateral and debt are both positions in the USDC / ETH DEX pool (0x836951eb…). The oracle is not stored: vaultVariables2 bits 92-121 hold a 30-bit nonce , and the operate implementation 0x5d37e655… computes the oracle with AddressCalcs.addressCalc(DEPLOYER_CONTRACT, nonce) at mainOperate.sol line 400. The deployer is FluidContractFactory 0x4ec7b668…; nonce 410 gives 0x317155c3…, whose infoName is USDC/ETH dbtSh. per 1 colSh. The collateral-factor check is line 434; the borrow is paid out of the debt pool at vaultT4/mainOperate.sol line 59. The oracle is DexSmartT4CLOracle: its conversion price is _getChainlinkExchangeRate() (conversionPriceCL.sol line 33) over USDC / ETH 0x986b5e1e… (aggregator 0x26ae9b95…), each read with latestRoundData and no bound of its own (chainlinkOracleImpl.sol line 150). Each aggregator needs f + 1 signatures (OCR2Aggregator.sol line 665), recovered with ecrecover (line 677). The admin module 0x644e0b92… can set another nonce through updateOracle (adminModule line 162), reached only through the factory's global auth, the InstaTimelock 0x2386dc45… (isGlobalAuth true).

Stubbed run: each stubbed check replaces the feed proxy's code (state override) with a stub answering the real round times a factor. The rate does not cancel and is not monotone: up to +4%, down to -90%. The operate path is live: a T4 operate moves positions through the pool's perfect functions, gated by the pool's per-user word; at the block both allowed flags are 1, their last processes match the last operate, and the dex-level swap-pause bit is clear.

### Checks

- The path is live: the last LogOperate is 12,778 blocks before the card's; both pool words carry allowed flag 1; operate is open to any user.
- The oracle address is derived from the deployer and the nonce; its infoName names this vault's pair. No check binds the vault to it directly.
- The vault holds $0 at block 26,600,000; deposits sit in the DEX and the Liquidity layer, so the exposure is what it has lent out.
- Rated MEDIUM: the fix is a governance vote (updateOracle, factory global auth). The team multisig 0x4f6f977a holds no global auth and no auth on this vault.
- Not a proxy: fixed operate and admin implementations; config-only rests on the updateOracle and factory-auth checks.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM (a governance timelock changes the oracle).
- 2026-12-11: checked by casparschwa (Claude): kept a candidate; whether a forged price moves the rate is narrowed to a question.
- 2026-12-11: #1669: forged-price rates read (casparschwa, Claude).
- 2026-12-11: #1730: stubbed rates re-run with `override`; team auth read (CPerezz, Claude).
- 2026-12-11: checked by parithosh:01a25fd0-9680 (Zhipu GLM): the path is live (last LogOperate 12,778 blocks before the card's); MEDIUM kept; confirmed.
