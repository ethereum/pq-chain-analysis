---
id: contract-3badc53e-rotate-signer-before-migrating
format: 2
title: Attestation signer keys must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Signed attestations stop counting for a signer that takes real code; admins can swap the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3badc53e92682211f9b9ded1189c80e90d30aac8'
  code: bytecode
  code_url: https://etherscan.io/address/0x3badc53e92682211f9b9ded1189c80e90d30aac8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Revoke the signer role of any key and grant it to a new key before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x3badc53e92682211f9b9ded1189c80e90d30aac8'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds OpenZeppelin's ECDSA s-value bound, used by tryRecover
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x3badc53e92682211f9b9ded1189c80e90d30aac8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: rolemap
  bytecode: '0x3badc53e92682211f9b9ded1189c80e90d30aac8'
  has: b1a26a75446b1d67f01afe7a745dc85c05c9752b7d1cdfcd19e8f115973e8df8
  says: the code reads the hasRole map of the signer role at this folded slot, keccak(SIGNER_ROLE, 1), for the recovered
    address
  for:
  - evidence-1
  - justification
  - what
- id: count
  call: '0x3badc53e92682211f9b9ded1189c80e90d30aac8'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 0
  says: no account holds the signer role
  for:
  - what
- id: grant
  selector: '0x3badc53e92682211f9b9ded1189c80e90d30aac8'
  fn: grantRole(bytes32,address)
  says: grantRole exists
  for:
  - action
  - what
- id: roleadmin
  call: '0x3badc53e92682211f9b9ded1189c80e90d30aac8'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is the default admin role
  for:
  - action
  - what
- id: admins
  call: '0x3badc53e92682211f9b9ded1189c80e90d30aac8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5f55Fd9F910976F4905cBc897E36f6B53b1e815B'
  is: true
  says: an account that holds the default admin role
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3badc53e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''Token manager'' is not shown by any check; drop it (unverified, unnamed code); direct-path
    could not be checked: the guarded function is unidentified (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter disagree; title: the code is unverified and unnamed; nothing shows it is a token manager.
    Resolved: the card was corrected with the refuter''s checks and wording.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 7 checks pass: ECDSA recovery, folded signer-role slot, no ERC-1271; signer role empty (dormant), default admin can grantRole, so the PQ-17 rotate-before-migrating notice holds."
  claims: "92108e01e98e9590e0a85db530a51544d950cea7df29037f8951b4266ed34690"
related: []
---

## What happens

This contract accepts ECDSA-signed attestations and requires the recovered signer to hold the signer role. No account holds the signer role at the block, so the signed path is idle. An admin can grant the role; a signer that moves its account to real code would stop counting.

## Evidence

- [Unverified code](https://etherscan.io/address/0x3badc53e92682211f9b9ded1189c80e90d30aac8#code) recovers the attestation signer with ECDSA and checks it holds the signer role.

## Reviewer notes

### Mechanism

Two functions check an attestation (expiry, EIP-712 digest), recover the signer with OpenZeppelin ECDSA (one ecrecover call; the s-bound constant is in the code) and then read the hasRole map at slot keccak(SIGNER_ROLE, 1) = 0xb1a26a75...3e8df8, which is the compiler-folded address. SIGNER_ROLE appears in the code only in its getter; the check uses the folded slot. No ERC-1271 selector exists in the code. grantRole/revokeRole are held by DEFAULT_ADMIN_ROLE (3 EOAs). Deployed code, unverified; read with a decompiler and the disassembly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call path for signers: inventoryMint is gated by INVENTORY_ROLE, a different role, so it is not the signed act done by the signer.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.

### Questions

- The code is unverified: the names of the two attestation functions are not read from verified source.
- Not established: whether an admin can do the guarded act directly; the guarded function is not identified in the unverified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
