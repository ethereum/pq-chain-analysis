---
id: contract-56a81575-rotate-signer-before-migrating
format: 2
title: Trading contract's signing key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signing key moves to real code; the controller's admin can revoke and replace
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  code: bytecode
  code_url: https://etherscan.io/address/0x56a81575cf7436d6f6824558859aa29e00d4edcb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Revoke the signing key and grant a new one through the role controller before that key's account takes real
  code.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers isValidSignature(bytes32,bytes)
  for:
  - what
- id: caller-list
  call: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041152d8bd08d20eb37b33e6d2869aded2b881628f54a7756512641c232ddc78db91e3c8ccfe7b6bc895b2520bdf76f75f08e7f5a87d130cf06caaa31d2b6b745b41c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000034831390000000000000000000000000000000000000000000000000000000000'
  says: a caller that is not on the contract's list is refused before any signature check
  for:
  - what
- id: mismatch
  call: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041152d8bd08d20eb37b33e6d2869aded2b881628f54a7756512641c232ddc78db91e3c8ccfe7b6bc895b2520bdf76f75f08e7f5a87d130cf06caaa31d2b6b745b41c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xbeb09beb09e95e6febf0d6eeb1d0d46d1013cc3c'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000034832320000000000000000000000000000000000000000000000000000000000'
  says: for the listed settlement contract, a signature that recovers another address is refused at the final comparison
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  has: 5b600c546001600160a01b03908116929091831561337e57613311916133099161351b565b9190916133a9565b168015613353570361332857
  says: the check loads the signer from slot 12, recovers the signature, and requires a non-zero result equal to
    the signer
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  has: 6060820152600093849182805260015afa
  says: the recovery is a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  slot: '0xc'
  is: '0x000000000000000000000000a0f1898fb62aee04f9aa1aa5866bc48e6b4cb1d8'
  says: the stored signing key
  for:
  - justification
  - what
- id: signer-eoa
  code: '0xa0f1898fb62aee04f9aa1aa5866bc48e6b4cb1d8'
  is: empty
  says: the signing key's account has no code today
  for:
  - what
- id: guard
  bytecode: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  has: 337f0000000000000000000000007ff4ed8ab94c849b812622eb462682208be06b9385161461274e
  says: the role functions require the caller to be the fixed controller contract
  for:
  - what
- id: set
  bytecode: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  has: 600c54916109078284161561277f565b16906001600160601b0360a01b1617600c5580f3
  says: granting the signer role writes the new key to slot 12 when it is empty
  for:
  - what
- id: clear
  bytecode: '0x56a81575cf7436d6f6824558859aa29e00d4edcb'
  has: 600c80546001600160a01b031916905580f3
  says: revoking the signer role clears slot 12
  for:
  - what
- id: ctl-grant
  bytecode: '0x7ff4ed8ab94c849b812622eb462682208be06b93'
  has: 6333c4d1af60e21b
  says: the controller builds calls to the grant function 0xcf1346bc of subscribed contracts
  for:
  - action
  - justification
  - what
- id: ctl-revoke
  bytecode: '0x7ff4ed8ab94c849b812622eb462682208be06b93'
  has: 6359733e7f60e01b
  says: the controller builds calls to the revoke function 0x59733e7f of subscribed contracts
  for:
  - action
  - justification
  - what
- id: sub
  storage: '0x7ff4ed8ab94c849b812622eb462682208be06b93'
  slot: '0xa5f45b88736bd86a19410a528139c9d0305932f807b2a7badefad31c639bec37'
  is: '0x00000000000000000000000056a81575cf7436d6f6824558859aa29e00d4edcb'
  says: this contract is the first subscriber of the signer role in the controller
  for:
  - what
- id: admin-role
  call: '0x7ff4ed8ab94c849b812622eb462682208be06b93'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xfe731b89600e8e0f7e24df75443f6beea0a9215f2b20688a2f38548c0aa52f7a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - what
- id: admin-member
  call: '0x7ff4ed8ab94c849b812622eb462682208be06b93'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xce466fc694c971b95bb1193e494942e22197f759'
  says: the default admin is a Safe
  for:
  - action
  - what
- id: threshold
  call: '0xce466fc694c971b95bb1193e494942e22197f759'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin Safe needs 4 signatures
  for:
  - what
- id: revoke-sim
  call: '0x7ff4ed8ab94c849b812622eb462682208be06b93'
  data: '0xeb5f98befe731b89600e8e0f7e24df75443f6beea0a9215f2b20688a2f38548c0aa52f7a000000000000000000000000a0f1898fb62aee04f9aa1aa5866bc48e6b4cb1d800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xce466fc694c971b95bb1193e494942e22197f759'
  is: 0x
  says: a revoke of the current key sent by the admin Safe succeeds at the block
  for:
  - action
  - justification
  - what
- id: trade
  tx: '0xb7d2fa59b0e39157cff2916b7b9428ce363690e489a766982b052059c7613bca'
  to: '0xbeb09beb09e95e6febf0d6eeb1d0d46d1013cc3c'
  ok: true
  says: a settlement with this contract as maker succeeded in August 2023
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56a81575, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified order-signing contract: isValidSignature approves orders only when ECDSA recovers
    the key in slot 12 (no code); a role controller under a 4-of-10 Safe can revoke it and grant a new key. Candidate
    on bytecode. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: slot 12 key compared after ecrecover (H22), controller revoke from the 4-of-10 Safe succeeds, grant forwarded via cf1346bc; receipt shows this contract trading"
  claims: "eb00a223da760a9c971d31e9fcb3291c9b1570f5775c148840a111bb015444dc"
related: []
---

## What happens

This contract approves orders for a listed settlement contract by checking an ECDSA signature against one stored key. If that key's account takes real code, its signatures stop matching; an EIP-7702 delegation keeps working. A role controller run by a 4-of-10 Safe can revoke it and grant a new key.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x56a81575cf7436d6f6824558859aa29e00d4edcb#code) recovers the signer with ECDSA and reverts unless it equals the stored key.
- [A settled order](https://etherscan.io/tx/0xb7d2fa59b0e39157cff2916b7b9428ce363690e489a766982b052059c7613bca) from August 2023 names this contract as its maker.

## Reviewer notes

### Mechanism

The code is unverified; read from bytecode. isValidSignature(bytes32,bytes) (selector 0x1626ba7e) first requires the caller to be in an allow-list mapping (storage slot 15; the settlement contract 0xbeb09beb09e95e6febf0d6eeb1d0d46d1013cc3c is listed, other callers revert H19). It then loads the signer from slot 12, requires it non-zero (H23), recovers the signature through the ecrecover precompile with all remaining gas, requires the result non-zero (H21) and equal to the signer (H22), and returns the magic value. The signer is set by cf1346bc(role,account,bytes) and cleared by 59733e7f(role,account,bytes) under role id 0xfe731b89...2f7a; both require msg.sender to be the immutable controller 0x7ff4ed8ab94c849b812622eb462682208be06b93. Setting requires slot 12 empty, so a rotation is revoke, then grant. The controller is an enumerable access-control contract; its revoke and grant functions (eb5f98be, f1aa7f63) require DEFAULT_ADMIN_ROLE and forward the change to every contract subscribed to the role, and this address is the first subscriber of the signer role. The role admin is DEFAULT_ADMIN_ROLE, held only by Safe 0xce466fc694c971b95bb1193e494942e22197f759 (v1.3.0, threshold 4 of 10 owners, nonce 7280). A simulated revoke from the Safe succeeds; a grant of a new account from the Safe reverts TL2 without a prior step, which looks like a scheduled operation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only branch after recovery compares the recovered address with slot 12 (bytecode at 0x32e5-0x3327); the single ecrecover call in the code is the only signature check.
- Ruled out: a fixed gas amount: the only call to the precompile passes GAS (bytes 60015afa), so no rated gas issue.
- Ruled out: an unset or contract key: slot 12 holds 0xa0f1898fb62aee04f9aa1aa5866bc48e6b4cb1d8, an account with no code and nonce 0.
- Ruled out: a dead setter: a simulated revoke by the controller's admin Safe succeeds at the block; a revoke by any other caller reverts with the access-control message.
- Ruled out: a closed path: a call from the listed settlement contract with a random hash reaches the final comparison (reverts H22), so the path is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
