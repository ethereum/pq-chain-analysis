---
id: depositvault-7c509ab4-batch-signer-code
format: 2
title: Batch settlements revert whole when a settlement signer takes code
status: candidate
severity: LOW
justification: One failed ECDSA recovery reverts the whole batch; the credential manager can replace the keys.
category: voided-by-migration
pattern: PQ-23
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7c509ab4ebff0377c91b373a4d165d44db660e4f"
  name: "DepositVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7c509ab4ebff0377c91b373a4d165d44db660e4f#code
  proxy_of: "0xb38b57285a31c92189fa49b714ed8f20e477836d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 55702
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deliver a governance snapshot with fresh administrator keys before a current key's account takes real code.
evidence_level: source
checks:
- id: batch-entry
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 875
  has: "function executeBatchSettlements("
  says: "executeBatchSettlements is the external batch settlement entry point"
  for: [what, evidence-1]
- id: loop-check
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 936
  has: "checkApproval(digest, requests[i].clearingEngineSignature);"
  says: "each settlement's clearing engine signature is checked in the loop"
  for: [what, evidence-1]
- id: recover
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1197
  has: "address signer = ECDSA.tryRecoverCalldata(digest, signature);"
  says: "checkApproval recovers the signer with ECDSA only"
  for: [what, evidence-1, justification]
- id: revert-zero
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1198
  has: "if (signer == address(0)) revert InvalidSignature();"
  says: "a failed recovery reverts the whole call"
  for: [what, evidence-1]
- id: admin-check
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1199
  has: "if (!isAdministrator(signer)) revert InvalidSignature();"
  says: "the recovered signer must be an administrator"
  for: [what, evidence-1]
- id: admins-snapshot
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 507
  has: "if (members[i].key == account) return true;"
  says: "administrators are the member keys of the governance snapshot"
  for: [what, justification]
- id: set-snapshot
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  lines:
  - 540
  - 543
  has: "if (msg.sender != credentialManager) revert NotCredentialManager();"
  says: "only the credential manager replaces the snapshot and its keys"
  for: [justification, action, evidence-2]
- id: settler-guard
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 897
  has: "if (!settlerExecutorMap[settler].isExecutor[caller]) revert NotExecutor();"
  says: "the caller must be an executor of the settler, who sends and pays"
  for: [what]
- id: add-settler
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 576
  has: "if (msg.sender != settlementAdmin) revert NotSettlementAdmin();"
  says: "the settlement admin adds or removes settlers and their executors"
  for: [notes, action]
- id: approved-settlers
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: getApprovedSettlers()(bytes32[])
  is:
  - '0x02b1f82b2833dee788334e03a82fab59e988207fb9c683585353a199bf7c6847'
  - '0x830add59b9ec66dd8c9561b6648c401cf01c33f172a6ffe1b337236020b11a52'
  - '0xbe66f2549b36ae2de61f2452dd197d8f6e8caea5c7d1a8df685882152d4dfadb'
  - '0x54539b86f9ba4469f32275fb8ee6915d429e28757c8dd087677b5f118c344aa9'
  - '0x34e7d8064e74e0db7412a2dd5ccceb83ba60c360fe41de5205fb23889c655338'
  says: "five settlers are approved at the block"
  for: [what, evidence-2]
- id: approved-5
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: approvedSettlers(uint256)(bytes32)
  args: [5]
  reverts: true
  says: "there is no sixth approved settler"
  for: [evidence-2]
- id: cm
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: credentialManager()(address)
  is: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  says: "the credential manager that delivers snapshots"
  for: [evidence-2, action]
- id: settlement-admin
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: settlementAdmin()(address)
  is: '0x01946eDeDeE7606b4c35Ace964EF8A959001D3E8'
  says: "the settlement admin"
  for: [notes, action]
- id: admin-0
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: administrators(uint256)(address)
  args: [0]
  is: '0x712be4dDE8888f123DDCcEE41F6142483901fDCA'
  says: "the first administrator key"
  for: [what, evidence-2]
- id: admin-1
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: administrators(uint256)(address)
  args: [1]
  is: '0xB9AcC2f614d3879aC6e4D0DBab934B48C79237E6'
  says: "the second administrator key"
  for: [what, evidence-2]
- id: quorum
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: withdrawalQuorum()(uint256)
  is: 2
  says: "a withdrawal needs two administrator signatures"
  for: [what]
- id: admin-0-code
  code: '0x712be4dde8888f123ddccee41f6142483901fdca'
  is: empty
  says: "the first key's account has no code at the block"
  for: [justification, notes]
- id: admin-1-code
  code: '0xb9acc2f614d3879ac6e4d0dbab934b48c79237e6'
  is: empty
  says: "the second key's account has no code at the block"
  for: [justification, notes]
- id: impl-slot
  storage: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b38b57285a31c92189fa49b714ed8f20e477836d'
  says: "the proxy runs DepositVault 0xb38b5728"
  for: [what, evidence-1]
- id: cm-impl
  storage: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004d098c7f1e037f102815acc6d5c01b3b3db5faae'
  says: "the credential manager is an ERC-1967 proxy of CredentialManager 0x4d098c7f"
  for: [notes, action]
- id: cm-rotation
  source: '0x4d098c7f1e037f102815acc6d5c01b3b3db5faae'
  file: src/CredentialManager.sol
  lines:
  - 682
  - 689
  has: "Executes a scheduled key rotation and commits the snapshot if it changed"
  says: "an operator's key rotation re-commits the snapshot the vault receives"
  for: [notes, action]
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
- depositvault-7c509ab4-rotate-signer-before-migrating
---

## What happens

This vault settles balances and pays withdrawals on ECDSA signatures of its administrators. executeBatchSettlements recovers each clearing engine signature with ECDSA and reverts the whole call on the first failure. If an administrator key takes real code, every batch reverts and the executor pays.

## Evidence

- [executeBatchSettlements](https://etherscan.io/address/0xb38b57285a31c92189fa49b714ed8f20e477836d#code) checks a clearing engine signature per request; checkApproval recovers with ECDSA and reverts.
- [The vault](https://etherscan.io/address/0x7c509ab4ebff0377c91b373a4d165d44db660e4f#readContract) has five approved settlers and two administrator keys; its credential manager can replace the keys.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of DepositVault 0xb38b5728. executeBatchSettlements (lines 875-...) requires the
caller to be an executor of an approved settler (lines 890, 897), loops over SignedSettlement requests and calls
checkApproval on each clearingEngineSignature (line 936). checkApproval (lines 1196-1200) recovers with Solady
ECDSA.tryRecoverCalldata and reverts InvalidSignature for a zero signer or a non-administrator. Administrators are the
keys of the governance snapshot (isAdministrator, lines 503-511), which only the credential manager replaces
(setGovernanceSnapshot, lines 540-545). There is no ERC-1271 branch and no skip; a failed recovery reverts the whole
batch. The executor (msg.sender) sends and pays the failed transaction. The credential manager can deliver fresh keys
and the settlement admin can add or remove settlers (addSettlerExecutor, lines 575-588), a setting that fixes the
path; the implementation also exposes an upgrade function. Rated LOW (protocol-change rubric: a simple setting or
upgrade fixes it). The vault held $55,702 at the block.

### Checks

- eth_getCode at block 26,700,000: proxy 61 bytes.
- EIP-1967 implementation slot: 0xb38b5728; no admin slot; owner() reverts.
- administrators(0/1): 0x712be4dd and 0xB9AcC2f6, both accounts have no code; withdrawalQuorum 2; credentialManager
  0x8d4a4a0a; settlementAdmin 0x01946ede.
- getApprovedSettlers returns five bytes32 settler ids; approvedSettlers(5) reverts.
- Sourcify verifies 0xb38b5728 as DepositVault; the proxy is not verified on Sourcify or Routescan.
- value at block 26,700,000: 0.00 ETH + 11 priced tokens = $55,702.
- Ruled out: an ERC-1271 path for the settlement signature (checkApproval calls ECDSA.tryRecoverCalldata only;
  committee upgrades use SignatureCheckerLib, which asks an account with code); a skip-on-failure path (checkApproval
  reverts).
- The related PQ-17 card on this address (depositvault-7c509ab4-rotate-signer-before-migrating) covers the same keys
  under the amended EIP-8151; this entry is the batch-revert issue under PQ-23.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: filed from #5299 (creations and first calls after block 26,439,000).
