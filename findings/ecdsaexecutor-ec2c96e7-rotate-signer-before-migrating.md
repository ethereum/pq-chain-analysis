---
id: ecdsaexecutor-ec2c96e7-rotate-signer-before-migrating
format: 2
title: Signed calls stop for accounts whose owner key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves its own account to real code; the account can set a new owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  name: ECDSAExecutor
  label: 'Eco: ECDSA Executor'
  code: verified
  code_url: https://etherscan.io/address/0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 23722
impact: liveness
action: Have each account set a new owner with transferOwnership before its owner key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  file: src/executor/ECDSAExecutor.sol
  lines:
  - 188
  - 191
  has: if (owner != ECDSA.recover(digest, signature)) {
  says: execute requires the ECDSA-recovered address to equal the account's stored owner
  for:
  - evidence-1
  - justification
  - what
- id: install
  source: '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  file: src/executor/ECDSAExecutor.sol
  lines:
  - 58
  - 64
  has: ecdsaExecutorStorage[msg.sender].owner = owner;
  says: the installing account registers its owner
  for:
  - what
- id: exec
  source: '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  file: src/executor/ECDSAExecutor.sol
  line: 193
  has: 'IERC7579Account(account).executeFromExecutor{value: msg.value}(mode, executionCalldata);'
  says: a valid signature makes the account execute the signed calls
  for:
  - what
- id: rotate
  source: '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  file: src/executor/ECDSAExecutor.sol
  lines:
  - 107
  - 115
  has: ecdsaExecutorStorage[msg.sender].owner = newOwner;
  says: transferOwnership lets the account (msg.sender) replace its owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revert
  source: '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  file: lib/solady/src/utils/ECDSA.sol
  line: 11
  has: will revert upon recovery failure
  says: the recovery reverts when nothing is recovered
  for:
  - what
- id: no1271
  selector: '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-1
- id: tx1
  tx: '0x2f74bb3a575d5fc1f000769135400d783e7400d4c3eed8a34de6a76564d61823'
  to: '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  ok: true
  says: a real signed execute for account 0x1da38a31... succeeds
  for:
  - evidence-3
- id: owner1
  call: '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  fn: getOwner(address)(address)
  args:
  - '0x1da38a31f369343bdd33ccc48e89d165e8ab3450'
  is: '0x0c1a7a5d2b17e45cbdb5fd43b67177733ed4d65f'
  says: that account's stored owner
  for:
  - evidence-3
- id: ownercode
  code: '0x0c1a7a5d2b17e45cbdb5fd43b67177733ed4d65f'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
- id: r8151
  replay: '0x9828da6549b517d33609d830ef2f83c0b079a20c7a457664a75d92eb86e3069d'
  run: eip8151
  ok: true
  says: a real execute still succeeds under EIP-8151 with nobody migrating
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7'
  is: '0'
  says: the module holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec2c96e7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This ECDSAExecutor module runs an account''s calls
    only when ECDSA recovers that account''s stored owner (lines 188-191), with no ERC-1271 path, and the account
    can replace its owner with transferOwnership (107-115); a real execute passes under EIP-8151 alone and fails
    only with code at the signer. So the old LOW becomes an INFORMATIONAL migration notice, addressed to each account.
    The replay with code at the signer is not cited because its transaction carries another signed call; whose and
    project stay empty. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: execute compares ECDSA.recover with the account's stored owner (ECDSAExecutor.sol:188-191) and transferOwnership lets the account rotate it; no ERC-1271 path, so the PQ-17 notice holds"
  claims: "b305390aa58eb3d82f5f4341f298ab4c2a4ce256f0cecbc17206f8902e993b5f"
related: []
---

## What happens

This module runs calls for a smart account when the owner key the account registered signs them with ECDSA. If that owner moves its account to real code, its signature no longer recovers and signed calls for that account stop until the account sets a new owner; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7#code) recovers the signature with ECDSA and requires it to equal the account's stored owner.
- [transferOwnership](https://etherscan.io/address/0xec2c96e75b09e29b66bf2ee5c37fa749ef9aa7c7#code) lets the account itself replace its owner.
- In [a real call](https://etherscan.io/tx/0x2f74bb3a575d5fc1f000769135400d783e7400d4c3eed8a34de6a76564d61823) the account's stored owner is a key with no code.

## Reviewer notes

### Mechanism

execute (ECDSAExecutor.sol lines 145-194) checks the account is initialized, the expiration (at most 30 days ahead), the 2D nonce and low s, builds an EIP-712 digest, then requires ecdsaExecutorStorage[account].owner == ECDSA.recover(digest, signature) (lines 188-191; Solady recover reverts when the precompile returns nothing) and calls executeFromExecutor on the account (line 193). The owner is written by onInstall (lines 58-64) from the installing account's data, and replaced by transferOwnership (lines 107-115), which only the account itself (msg.sender) can call: through another of its modules, or through this executor with a call the current owner signs, so the owner must rotate before migrating. onUninstall (lines 66-71) lets the account remove the module. Nothing here holds funds; value sent with execute is forwarded to the account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for owners with code: execute compares only the ECDSA-recovered address, and the isValidSignature selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (Solady staticcall(gas(), 1, ...)), and the replay of tx 0x9828da65... succeeds under EIP-8151 alone.
- Ruled out: the replay with code at the signer (0x9828da65..., reverts) is not cited: that transaction bundles another signed step (a call to 0x2222222d... carrying its own signature), so its revert does not isolate this contract's check.
- Ruled out: unused address: 1,462 recoveries in the study's two-week window, three accounts with distinct stored owners (0x1da38a31..., 0x7d0f67d6..., 0xa3f0503f...), all owners without code at the block.
- Ruled out: project: the verified source does not name its team; the label is the explorer's tag only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
