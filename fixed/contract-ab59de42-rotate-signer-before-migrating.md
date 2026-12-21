---
id: contract-ab59de42-rotate-signer-before-migrating
format: 2
title: Pool stops confirming signed messages once its managers take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until managers move to real code; any other manager without real code can still sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab59de4265a8c5115a1215e61ad280be178ef0d0'
  code: bytecode
  code_url: https://etherscan.io/address/0xab59de4265a8c5115a1215e61ad280be178ef0d0#code
  proxy_of: '0xd4161fb7aa24b2485c8328116db3165d63a5a3d3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3579e28f6325e718032b1355e61e736d174984c9'
value:
  usd: 19910
  basis: held
activity: {}
impact: liveness
action: Keep at least one fund manager on an account without real code, or grant the role to one, before managers
  move to real code.
evidence_level: bytecode
checks:
- id: ivs-sel
  selector: '0xd4161fb7aa24b2485c8328116db3165d63a5a3d3'
  fn: isValidSignature(bytes32,bytes)
  says: the code this proxy runs answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: ivs-body
  bytecode: '0xd4161fb7aa24b2485c8328116db3165d63a5a3d3'
  has: 5b60ff61257182600052610215602052604060002090565b5416156125f35761258e9161258591615bc1565b90929192615bfd565b6101f8546040516394bd4a6760e01b81526001600160a01b0392831660048201529160209183916024918391165afa80156106d8576125d4575b50630b135d3f60e11b9056
  says: unless the hash is marked, fails; else recovers the signer, asks the pool admin isAbleToManageFunds(signer),
    returns 0x1626ba7e
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xd4161fb7aa24b2485c8328116db3165d63a5a3d3'
  has: 600092839182805260015afa
  says: the signature is recovered by the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: sign-sel
  selector: '0xd4161fb7aa24b2485c8328116db3165d63a5a3d3'
  fn: signMessage(bytes32,bytes)
  says: the code has signMessage, which marks a hash on chain
  for:
  - what
- id: sign-body
  bytecode: '0xd4161fb7aa24b2485c8328116db3165d63a5a3d3'
  has: 5b61095261407b565b6101f85461096a90610623906001600160a01b031681565b6040516394bd4a6760e01b8152602094909291859084908180610990336004830161136d56
  says: signMessage asks the pool admin isAbleToManageFunds(caller)
  for:
  - what
- id: admin-slot
  storage: '0xab59de4265a8c5115a1215e61ad280be178ef0d0'
  slot: '0x1f8'
  is: '0x0000000000000000000000002fd2263e7fda7e7981ae6e74833eeccbbaaebebb'
  says: slot 0x1f8 holds the pool admin contract 0x2fd2263e
  for:
  - evidence-1
  - what
- id: notmgr
  call: '0x2fd2263e7fda7e7981ae6e74833eeccbbaaebebb'
  fn: isAbleToManageFunds(address)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  reverts_with: '0x644fa9d3'
  says: the pool admin reverts NonAuthorized for an account without the permission
  for:
  - evidence-2
  - justification
- id: pa-beacon
  bytecode: '0x2fd2263e7fda7e7981ae6e74833eeccbbaaebebb'
  has: 43270bba5050c7ad6c161eb74b8399908b0ea4ff
  says: the pool admin is a beacon proxy of beacon 0x43270bba
  for:
  - evidence-2
- id: pa-impl
  call: '0x43270bba5050c7ad6c161eb74b8399908b0ea4ff'
  fn: implementation()(address)
  is: '0x06a7bed622e746f9249f2fb950e97def84faae15'
  says: the pool admin runs the code of 0x06a7bed6
  for:
  - evidence-2
- id: upd-sel
  selector: '0x06a7bed622e746f9249f2fb950e97def84faae15'
  fn: updatePermissions(address,uint256)
  says: the pool admin code has updatePermissions
  for:
  - action
  - evidence-2
- id: upd-event
  bytecode: '0x06a7bed622e746f9249f2fb950e97def84faae15'
  has: d7951ae08766b6871e878fc2eadd92f14654915b117ede5c5aa7a5af3766f514
  says: the pool admin code emits PermissionsUpdated(address,uint256)
  for:
  - action
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab59de4265a8c5115a1215e61ad280be178ef0d0'
  is: '19930113792'
  says: the pool holds 19,930.11 USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The beacon family''s parent (beacon 0x828d190e, unverified implementation 0xd4161fb7): its isValidSignature
    counts a hash only after a manager marks it with signMessage and an ECDSA signature recovers an account the
    pool admin 0x2fd2263e allows to manage funds; managers are set by permission updates, not an upgrade. Moved
    from signer-upgrade-only to rotate-signer-before-migrating, INFORMATIONAL (PQ-17), a candidate on bytecode evidence
    with four questions that need logs (who holds the permission, any use of its signatures, who may update permissions,
    whose the 19,930 USDT is). The refuter found nothing false and answered unsure on the same two questions; it
    added that the fund contract 0xbcd0455d (role 16) can also grant the permission, which the card''s ''changes
    who has it'' does not exclude.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode isValidSignature body recovering a signer and asking the pool admin for the manage-funds permission, a non-manager refused, and the permission-update selector and event. PQ-17 INFORMATIONAL fits as a migration notice; the card stays a candidate on bytecode evidence with its open questions on who holds the permission and whose the funds are."
  claims: "465072e76552d33eaef3d25fab8a2dadb30f1d9f2e8dd063bfae5751cf2c34c1"
related: []
---

## What happens

This pool holds 19,930 USDT. It confirms a message to other protocols only if a manager approved it on chain and an ECDSA signature recovers to an account allowed to manage its funds. A manager whose account takes real code no longer counts; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xd4161fb7aa24b2485c8328116db3165d63a5a3d3#code), in the unverified code this proxy runs, recovers the signature and asks the pool admin if that account may manage funds.
- The [pool admin](https://etherscan.io/address/0x2fd2263e7fda7e7981ae6e74833eeccbbaaebebb) refuses an account without that permission; its updatePermissions changes who has it.

## Reviewer notes

### Mechanism

isValidSignature (selector 0x1626ba7e, code at 0x255a of 0xd4161fb7) returns 0xffffffff unless the hash is marked in the mapping at slot 0x215; otherwise it recovers the 65-byte signature with ECDSA (precompile call with all gas, reverting on a zero result), then calls isAbleToManageFunds(recovered) on the pool admin read from slot 0x1f8 and returns 0x1626ba7e; the pool admin reverts with NonAuthorized (0x644fa9d3) for an account without the permission. signMessage (0x1b7a4450) requires isAbleToManageFunds(msg.sender), has the pool's arbitrary-message controller check the message, and marks the hash. The recovered account need not be the one that called signMessage. The pool admin (beacon proxy, beacon 0x43270bba, implementation 0x06a7bed6) keeps per-account permissions and consults the fund 0xbcd0455d; updatePermissions (0xe5065522) writes an account's permissions and emits PermissionsUpdated. Both beacons are owned by 0x3579e28f, an account without code, which can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only, the row's old root issue: slot 0x1f8 holds the pool admin contract 0x2fd2263e, not a key; the recovered account is checked against that contract's permissions, which updatePermissions changes, so the key set is replaceable by a function.
- Ruled out: an ERC-1271 or code-size branch for a manager with real code: the isValidSignature body recovers with ECDSA only.
- Ruled out: a direct path: signMessage is a direct call by a manager, but isValidSignature still needs the ECDSA signature after it, so it does not replace the signature.
- Ruled out: a fixed gas amount: the recovery passes all remaining gas to the precompile (PUSH1 1, GAS, STATICCALL).
- Ruled out: owner() of this pool returns zero, but upgrades go through the beacon's owner 0x3579e28f; the other beacon proxies of this code were not judged here.

### Questions

- Which accounts hold the manage-funds permission at block 26,438,999 (pool admin and fund PermissionsUpdated logs), and do any of them have real code?
- Has any protocol ever asked this pool for an ERC-1271 signature, or any manager called signMessage on it?
- Who may call updatePermissions (which permission bits, in the pool admin or the fund): read only from decompiled code so far.
- Whose money the 19,930 USDT is (investors' shares or the fund's own): not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
