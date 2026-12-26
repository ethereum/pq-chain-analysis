---
id: contract-e666ef0e-batch-signer-code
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
  address: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe666ef0e88dd54e845802024a6cadbb17be0d8d7#code
  proxy_of: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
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
action: Deliver a governance snapshot with fresh administrator keys before a current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xe666ef0e88dd54e845802024a6cadbb17be0d8d7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7'
  says: "the EIP-1967 slot names the logic 0xa2dc2e98"
  for: [what, evidence-1]
- id: batch-selector
  selector: '0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7'
  fn: "executeBatchSettlements(((address,uint256,address,uint256,uint8,bytes32,uint64,uint64,uint256),bytes)[],bytes[],bytes32)"
  says: "the dispatcher matches executeBatchSettlements (selector 0x379577eb)"
  for: [what, evidence-1]
- id: add-settler-selector
  selector: '0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7'
  fn: "addSettlerExecutor(bytes32,address)"
  says: "the dispatcher matches addSettlerExecutor (selector 0xad9fa8bc)"
  for: [what, evidence-2, action]
- id: snapshot-selector
  selector: '0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7'
  fn: "setGovernanceSnapshot((uint64,uint16,uint16,uint16,(address,address)[],address[]))"
  says: "the dispatcher matches setGovernanceSnapshot (selector 0x34c414ba)"
  for: [what, evidence-2]
- id: upgrade-selector
  selector: '0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7'
  fn: "upgradeToAndCall(address,bytes)"
  says: "the implementation carries an upgradeToAndCall path (selector 0x4f1ef286)"
  for: [notes]
- id: plain-recover
  bytecode: '0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7'
  has: "5f526020604060805f60015afa50"
  says: "the recovery helper is a bare ecrecover call with no code-size test"
  for: [what, evidence-1, justification]
- id: governance-1271
  bytecode: '0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7'
  has: "630b135d3f60e11b"
  says: "the shifted ERC-1271 selector in the code belongs to the governance checker, not the settlement recovery"
  for: [notes]
- id: settler-error
  bytecode: '0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7'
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
  call: '0xe666ef0e88dd54e845802024a6cadbb17be0d8d7'
  fn: approvedSettlers(uint256)(bytes32)
  args: [0]
  reverts: true
  says: "no settler is approved at the block"
  for: [what, evidence-2]
- id: settlement-admin
  call: '0xe666ef0e88dd54e845802024a6cadbb17be0d8d7'
  fn: settlementAdmin()(address)
  is: '0xa71d501C52AD0DC0bCc02006A8D8Dd95C2a73597'
  says: "the settlement admin is 0xa71d501c"
  for: [what, evidence-2, action]
- id: cm
  call: '0xe666ef0e88dd54e845802024a6cadbb17be0d8d7'
  fn: credentialManager()(address)
  is: '0x1d5Fb20464Cb4265f78058BF9559E8d2e7cB0F77'
  says: "the credential manager that delivers snapshots"
  for: [evidence-2, action]
- id: admin-0
  call: '0xe666ef0e88dd54e845802024a6cadbb17be0d8d7'
  fn: administrators(uint256)(address)
  args: [0]
  is: '0x52eD80FFB71069d5DaCA8A6BA7db056A0dBE0437'
  says: "the first stored administrator key"
  for: [what, evidence-1]
- id: admin-1
  call: '0xe666ef0e88dd54e845802024a6cadbb17be0d8d7'
  fn: administrators(uint256)(address)
  args: [1]
  is: '0x3184F60421cF2afA8dbae7A93f0F5Da1c13aD2f2'
  says: "the second stored administrator key"
  for: [what, evidence-1]
- id: admin-0-code
  code: '0x52ed80ffb71069d5daca8a6ba7db056a0dbe0437'
  is: empty
  says: "the first key's account has no code at the block"
  for: [justification, evidence-1]
- id: admin-1-code
  code: '0x3184f60421cf2afa8dbae7a93f0f5da1c13ad2f2'
  is: empty
  says: "the second key's account has no code at the block"
  for: [justification, evidence-1]
- id: quorum
  call: '0xe666ef0e88dd54e845802024a6cadbb17be0d8d7'
  fn: withdrawalQuorum()(uint256)
  is: 2
  says: "a withdrawal needs two administrator signatures"
  for: [what]
- id: snapshot-log
  logs: '0xe666ef0e88dd54e845802024a6cadbb17be0d8d7'
  topic: '0xf319a88b8f8c840a6b2452ffe78bff6d22fdebaf2dbeab0c9679c26c28f8e87b'
  from: 26693847
  to: 26693847
  count: 1
  says: "the credential manager set a new governance snapshot on this vault in block 26,693,847"
  for: [evidence-2, justification, action]
- id: snapshot-tx
  tx: '0x406b11b94a563c1e1e1a1deae2f42859aec97639aa09664ba7a02b1bb653ccbd'
  to: '0x1d5Fb20464Cb4265f78058BF9559E8d2e7cB0F77'
  ok: true
  says: "the credential manager's transaction succeeded in block 26,693,847"
  for: [evidence-2, notes]
- id: upgrade-refused
  call: '0xe666ef0e88dd54e845802024a6cadbb17be0d8d7'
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
- contract-e666ef0e-rotate-signer-before-migrating
- contract-e666ef0e-signer-quorum
---

## What happens

This vault settles balances and pays withdrawals on ECDSA signatures of its administrators. executeBatchSettlements recovers each clearing engine signature with ECDSA and reverts the whole call on the first failure. No settler is approved; the settlement admin can add one, and the executor pays.

## Evidence

- [The implementation](https://etherscan.io/address/0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7#code) carries executeBatchSettlements and the bare ecrecover helper; its keys are plain accounts.
- [The vault](https://etherscan.io/address/0xe666ef0e88dd54e845802024a6cadbb17be0d8d7#readContract) has no approved settler; its credential manager set a new governance snapshot in block 26,693,847.

## Reviewer notes

### Mechanism

The address is a 61-byte ERC-1967 proxy of implementation 0xa2dc2e98, which is unverified. Its 52 dispatched selectors
match the verified DepositVault 0xb38b5728, including executeBatchSettlements (0x379577eb), addSettlerExecutor
(0xad9fa8bc), setGovernanceSnapshot (0x34c414ba) and upgradeToAndCall (0x4f1ef286). The recovery helper is a bare
ecrecover call with no code-size test, so the settlement signature check does not ask an account with code through
ERC-1271; the shifted ERC-1271 selector in the code belongs to the governance upgrade checker. executeBatchSettlements
requires an approved settler and its executor, loops over requests and reverts the whole call on a failed recovery;
the executor (msg.sender) pays. No settler is approved at the block (approvedSettlers(0) reverts), but the settlement
admin 0xa71d501C can add one with addSettlerExecutor, and the credential manager 0x1d5Fb204 can set a new governance
snapshot: it emitted GovernanceSnapshotSet on this vault in block 26,693,847, with the two administrator keys now
stored. The administrator keys (0x52eD80FF and 0x3184F604) are both plain accounts. upgradeToAndCall from an unrelated
address reverts UpgradeNotAuthorized, so an upgrade needs a scheduled operation. Rated LOW (protocol-change rubric: a
simple setting fixes it). The vault holds $0 at the block.

### Checks

- eth_getCode at block 26,700,000: proxy 61 bytes; implementation 23,778 bytes.
- EIP-1967 implementation slot: 0xa2dc2e98; no admin slot; owner() reverts.
- administrators(0/1): 0x52eD80FF and 0x3184F604, both accounts have no code; withdrawalQuorum 2.
- approvedSettlers(0) reverts: no settler is approved at the block.
- GovernanceSnapshotSet log from the vault in block 26,693,847, in the credential manager's successful transaction
  0x406b11b9; the log carries the current administrator keys.
- upgradeToAndCall from an unrelated address reverts UpgradeNotAuthorized (0xc8ab00cf).
- Sourcify and Routescan do not verify the proxy or the implementation.
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0.
- Ruled out: an ERC-1271 path for the settlement recovery (the helper is a bare ecrecover call; the only ERC-1271
  selector is the shifted one in the governance checker) and a skip-on-failure path.
- Related: contract-e666ef0e-rotate-signer-before-migrating (PQ-17) and contract-e666ef0e-signer-quorum (PQ-5) on
  the same address; this entry is the batch-revert issue under PQ-23.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: filed from #5299 (creations and first calls after block 26,439,000).
