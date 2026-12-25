---
id: contract-537dfc2d-batch-signer-code
format: 2
title: Batch settlements revert whole when a settlement signer takes code
status: candidate
severity: LOW
justification: One failed ECDSA recovery reverts the whole batch; the settlement admin and credential manager can change the keys.
category: voided-by-migration
pattern: PQ-23
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x537dfc2d44f045db5a5a6d20073467d176a17a4a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x537dfc2d44f045db5a5a6d20073467d176a17a4a#code
  proxy_of: "0xa73adf342374c8d913ba644d7d082a628773b7bf"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace the administrator keys through the credential manager before a current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a73adf342374c8d913ba644d7d082a628773b7bf'
  says: "the EIP-1967 slot names the logic 0xa73adf34"
  for: [what, evidence-1]
- id: batch-selector
  selector: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  fn: "executeBatchSettlements(((address,uint256,address,uint256,uint8,bytes32,uint64,uint64,uint256),bytes)[],bytes[],bytes32)"
  says: "the dispatcher matches executeBatchSettlements (selector 0x379577eb)"
  for: [what, evidence-1]
- id: add-settler-selector
  selector: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  fn: "addSettlerExecutor(bytes32,address)"
  says: "the dispatcher matches addSettlerExecutor (selector 0xad9fa8bc)"
  for: [what, evidence-2, action]
- id: snapshot-selector
  selector: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  fn: "setGovernanceSnapshot((uint64,uint16,uint16,uint16,(address,address)[],address[]))"
  says: "the dispatcher matches setGovernanceSnapshot (selector 0x34c414ba)"
  for: [what, evidence-2]
- id: upgrade-selector
  selector: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  fn: "upgradeToAndCall(address,bytes)"
  says: "the implementation carries an upgradeToAndCall path (selector 0x4f1ef286)"
  for: [notes]
- id: plain-recover
  bytecode: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  has: "5f526020604060805f60015afa50"
  says: "the recovery helper is a bare ecrecover call with no code-size test"
  for: [what, evidence-1, justification]
- id: governance-1271
  bytecode: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  has: "630b135d3f60e11b"
  says: "the shifted ERC-1271 selector in the code belongs to the governance checker, not the settlement recovery"
  for: [notes]
- id: settler-error
  bytecode: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  has: "be4ab3c7"
  says: "the runtime carries the SettlerNotApproved error selector of the batch settlement path"
  for: [what, evidence-1]
- id: settler-guard
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 897
  has: "if (!settlerExecutorMap[settler].isExecutor[caller]) revert NotExecutor();"
  says: "the verified DepositVault requires an executor of the approved settler, who sends and pays"
  for: [what, notes]
- id: approved-0
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: approvedSettlers(uint256)(bytes32)
  args: [0]
  reverts: true
  says: "no settler is approved at the block"
  for: [what, evidence-2]
- id: settlement-admin
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: settlementAdmin()(address)
  is: '0xde2AE72a89008aCf0f0919D0df40bb080Af64B5f'
  says: "the settlement admin is 0xde2ae72a"
  for: [what, evidence-2, action]
- id: cm
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: credentialManager()(address)
  is: '0x5108FcBdd62b56d6b383Ed9145b9594C0539d23e'
  says: "the credential manager that delivers snapshots"
  for: [evidence-2, action]
- id: admin-0
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: administrators(uint256)(address)
  args: [0]
  is: '0xBD6612750b9cB4ebc8dB191881C83aC07c6E9084'
  says: "the first stored administrator key"
  for: [what, evidence-1]
- id: admin-1
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: administrators(uint256)(address)
  args: [1]
  is: '0x371315E7d56DF7B557a5aDEeBdA533b768b0c1bA'
  says: "the second stored administrator key"
  for: [what, evidence-1]
- id: admin-0-code
  code: '0xbd6612750b9cb4ebc8db191881c83ac07c6e9084'
  is: empty
  says: "the first key's account has no code at the block"
  for: [justification, evidence-1]
- id: admin-1-code
  code: '0x371315e7d56df7b557a5adeebda533b768b0c1ba'
  is: empty
  says: "the second key's account has no code at the block"
  for: [justification, evidence-1]
- id: quorum
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: withdrawalQuorum()(uint256)
  is: 2
  says: "a withdrawal needs two administrator signatures"
  for: [what]
- id: snapshot-manager
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  data: '0x34c414ba000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001d800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004319530784947b96f95f78e20a25d66729da39ce0000000000000000000000000cee7433bb4b9ecc4929328bbb4d955639ba8bb8000000000000000000000000ed3e8c32551fee5fa2f0b535889e9460327830ae000000000000000000000000be3b0916f6d95a765801961ff87de312fdeae1490000000000000000000000000000000000000000000000000000000000000001000000000000000000000000de2ae72a89008acf0f0919d0df40bb080af64b5f'
  from: '0x5108FcBdd62b56d6b383Ed9145b9594C0539d23e'
  is: 0x
  says: "the credential manager's setGovernanceSnapshot call succeeds at the block"
  for: [evidence-2, justification, action]
- id: snapshot-other
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  data: '0x34c414ba000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001d800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004319530784947b96f95f78e20a25d66729da39ce0000000000000000000000000cee7433bb4b9ecc4929328bbb4d955639ba8bb8000000000000000000000000ed3e8c32551fee5fa2f0b535889e9460327830ae000000000000000000000000be3b0916f6d95a765801961ff87de312fdeae1490000000000000000000000000000000000000000000000000000000000000001000000000000000000000000de2ae72a89008acf0f0919d0df40bb080af64b5f'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x26b672e5'
  says: "the same call from an unrelated address is refused"
  for: [evidence-2]
- id: upgrade-refused
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  data: '0x4f1ef286000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xc8ab00cf'
  says: "upgradeToAndCall from an unrelated address reverts UpgradeNotAuthorized at the block"
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for an account with real code unless the account's own code vouched in that transaction"
  for: [what, justification]
sources:
- who: "skylenet:T-01a2ac77-4389-76f1-ab01-8fcd73a909a8"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-537dfc2d-rotate-signer-before-migrating
---

## What happens

This vault settles balances and pays withdrawals on ECDSA signatures of its administrators. executeBatchSettlements recovers each clearing engine signature with ECDSA and reverts the whole call on the first failure. No settler is approved; the settlement admin can add one, and the executor pays.

## Evidence

- [The implementation](https://etherscan.io/address/0xa73adf342374c8d913ba644d7d082a628773b7bf#code) carries executeBatchSettlements and the bare ecrecover helper; its keys are plain accounts.
- [The vault](https://etherscan.io/address/0x537dfc2d44f045db5a5a6d20073467d176a17a4a#readContract) has two administrators and no approved settler; the credential manager can set a new snapshot.

## Reviewer notes

### Mechanism

The address is a 61-byte ERC-1967 proxy of implementation 0xa73adf34, which is unverified. Its 52 dispatched selectors
match the verified DepositVault 0xb38b5728, including executeBatchSettlements (0x379577eb), addSettlerExecutor
(0xad9fa8bc), setGovernanceSnapshot (0x34c414ba) and upgradeToAndCall (0x4f1ef286). The recovery helper is a bare
ecrecover call with no code-size test, so the settlement signature check does not ask an account with code through
ERC-1271; the shifted ERC-1271 selector in the code belongs to the governance upgrade checker. executeBatchSettlements
requires an approved settler and its executor, loops over requests and reverts the whole call on a failed recovery;
the executor (msg.sender) pays. No settler is approved at the block (approvedSettlers(0) reverts), but the settlement
admin 0xde2AE72a can add one with addSettlerExecutor, and the credential manager 0x5108FcBd can set a new governance
snapshot: its setGovernanceSnapshot call from that address succeeds at the block, while the same call from an
unrelated address reverts NotCredentialManager. The administrator keys are the two stored keys (0xBD661275 and
0x371315E7), both plain accounts. upgradeToAndCall from an unrelated address reverts UpgradeNotAuthorized, so an
upgrade needs a scheduled operation. Rated LOW (protocol-change rubric: a simple setting fixes it). The vault holds
$0 at the block.

### Checks

- eth_getCode at block 26,700,000: proxy 61 bytes; implementation 23,778 bytes.
- EIP-1967 implementation slot: 0xa73adf34; no admin slot; owner() reverts.
- administrators(0/1): 0xBD661275 and 0x371315E7, both accounts have no code; withdrawalQuorum 2.
- approvedSettlers(0) reverts: no settler is approved at the block.
- setGovernanceSnapshot from the credential manager 0x5108FcBd succeeds at the block; from an unrelated address it
  reverts NotCredentialManager (0x26b672e5).
- upgradeToAndCall from an unrelated address reverts UpgradeNotAuthorized (0xc8ab00cf).
- Sourcify and Routescan do not verify the proxy or the implementation.
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0.
- Ruled out: an ERC-1271 path for the settlement recovery (the helper is a bare ecrecover call; the only ERC-1271
  selector is the shifted one in the governance checker) and a skip-on-failure path.
- Related: contract-537dfc2d-rotate-signer-before-migrating (PQ-17, fixed/) on the same address; this entry is the
  batch-revert issue under PQ-23.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: filed from #5299 (creations and first calls after block 26,439,000).
