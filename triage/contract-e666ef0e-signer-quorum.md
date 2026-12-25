---
id: contract-e666ef0e-signer-quorum
format: 2
title: "Deposit vault pays withdrawals on two administrators' forgeable keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys pay out the vault; the credential manager can replace the administrators."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  name: "DepositVault"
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
impact: funds-loss
action: "Upgrade the vault to check post-quantum committee signatures."
evidence_level: bytecode
checks:
- id: "settlement-admin"
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: "settlementAdmin()(address)"
  is: "0xa71d501c52ad0dc0bcc02006a8d8dd95c2a73597"
  says: "the settlement admin key at the block"
  for: [what]
- id: "admin-0"
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: "administrators(uint256)(address)"
  args: [0]
  is: "0x52ed80ffb71069d5daca8a6ba7db056a0dbe0437"
  says: "committee member 1"
  for: [what]
- id: "admin-1"
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: "administrators(uint256)(address)"
  args: [1]
  is: "0x3184f60421cf2afa8dbae7a93f0f5da1c13ad2f2"
  says: "committee member 2"
  for: [what]
- id: "threshold"
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: "committeeThreshold()(uint256)"
  is: "2"
  says: "two committee signatures are required"
  for: [what, justification, action]
- id: "quorum"
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: "withdrawalQuorum()(uint256)"
  is: "2"
  says: "withdrawals need two signatures"
  for: [what]
- id: "security-threshold"
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: "securityCouncilThreshold()(uint256)"
  is: "3"
  says: "security-council operations need three signatures"
  for: [what]
- id: "credential-manager"
  call: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  fn: "credentialManager()(address)"
  is: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  says: "the credential manager allowed to set the governance snapshot directly"
  for: [what, evidence-2]
- id: "committee-count"
  storage: "0xe666ef0e88dd54e845802024a6cadbb17be0d8d7"
  slot: "0x000000000000000000000000000000000000000000000000000000000000000a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: "slot 10 counts the two administrator records"
  for: [what]
- id: "replacement-selectors"
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "6334c414ba14"
  says: "the dispatcher matches setGovernanceSnapshot((uint64,uint16,uint16,uint16,(address,address)[],address[])) (selector 0x34c414ba)"
  for: [what, evidence-2]
- id: "admin-change-selectors"
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "6396587b0414"
  says: "the dispatcher matches scheduleSettlementAdminChange(address,uint256,uint256,address[],bytes[]) (selector 0x96587b04)"
  for: [what]
- id: "admin-execute-selector"
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "637da53faf14"
  says: "the dispatcher matches executeSettlementAdminChange(bytes32,address,address[],bytes[]) (selector 0x7da53faf)"
  for: [what]
- id: "bytecode"
  bytecode: "0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7"
  has: "60015afa"
  says: "the runtime calls the ecrecover precompile and compares against a storage read"
  for: [what, evidence-1, justification, action]
- id: "recent"
  tx: "0x406b11b94a563c1e1e1a1deae2f42859aec97639aa09664ba7a02b1bb653ccbd"
  ok: true
  says: "a call that set the governance snapshot succeeded in block 26,693,847"
  for: [evidence-2, justification, action]
- id: "manifest-abi"
  ref: "https://github.com/tpluslabs/tpluspy/blob/43dc93b136653ea7b7cc9e27aa76cf76512e2e56/tplus/evm/manifests/tplus-contracts.json"
  says: "the team's published contract manifest gives DepositVault an ABI whose 52 selectors are exactly the 52 the implementation dispatches"
  for: [name]
- id: "sdk-vaults"
  ref: "https://github.com/tpluslabs/tpluspy/blob/43dc93b136653ea7b7cc9e27aa76cf76512e2e56/tplus/evm/contracts.py#L1522-L1537"
  says: "the team's SDK turns each vault record of the credential manager's getVaults into a DepositVault"
  for: [name]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-e666ef0e-rotate-signer-before-migrating
---

## What happens

This vault settles balances and pays withdrawals on ECDSA signatures of its committee; both of its administrators must sign. A quantum attacker who derives the two keys can sign withdrawals of everything the vault holds.

## Evidence

- The [vault's code](https://etherscan.io/address/0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7#code) recovers approvals with ecrecover and compares them with stored keys.
- The [credential manager](https://etherscan.io/address/0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77) replaces the administrators by a direct call.

## Reviewer notes

### Mechanism

Unverified code of a Tplus deposit vault. One shared helper recovers with ecrecover and isAdministrator compares the result with the stored administrators; committeeThreshold and withdrawalQuorum are 2. setGovernanceSnapshot, which the credential manager calls directly, writes the administrators and thresholds; it last ran in block 26,693,847. The settlement admin's key signs settlements. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade; the credential manager replaces the keys meanwhile.

### Checks

- eth_getCode at block 26,700,000: 61 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify and Routescan for 0xe666ef0e88dd54e845802024a6cadbb17be0d8d7: not verified
- Sourcify and Etherscan for 0xa2dc2e9899afd9bc11fd4883bddc2b8767ffeaf7: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one administrator being enough: the quorum is 2.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read for #5237 (skylenet): left a candidate; who can upgrade the vault is not shown.

### Questions

- Who can upgrade the vault? upgradeToAndCall at the block reverts with 0xc8ab00cf from the credential manager, the settlement admin, an administrator and an outside account alike, so it may need signatures (the security-council threshold reads 3). The rating rests on that path.
