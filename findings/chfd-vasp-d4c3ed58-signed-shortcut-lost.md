---
id: chfd-vasp-d4c3ed58-signed-shortcut-lost
format: 2
title: VASP admins whose accounts take real code lose their signed admin actions
status: confirmed
severity: INFORMATIONAL
justification: Signed admin actions stop for an admin whose account takes real code; the same acts stay open by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4c3ed58589bf6add15b8d204b431c99b723226e'
  name: CHFD_VASP
  code: verified
  code_url: https://etherscan.io/address/0x123314d39ab82c6ad1675f3ce4bea6b6724ec0b7#code
  proxy_of: '0x123314d39ab82c6ad1675f3ce4bea6b6724ec0b7'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell VASP admins to call the admin functions themselves, not to sign for workers, once their accounts take
  real code.
evidence_level: source
checks:
- id: verify
  source: '0x123314d39ab82c6ad1675f3ce4bea6b6724ec0b7'
  file: src/CHFD_VASP.sol
  lines:
  - 299
  - 303
  has: address recoveredSigner = ECDSA.recover(digest, v, r, s);
  says: the signer must be an admin of the VASP and equal the address recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x123314d39ab82c6ad1675f3ce4bea6b6724ec0b7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: withsig
  source: '0x123314d39ab82c6ad1675f3ce4bea6b6724ec0b7'
  file: src/CHFD_VASP.sol
  lines:
  - 554
  - 559
  has: public onlyRole(UPDATE_VASP_ROLE) onlyVasp(vaspId) nonZero(holderAddress) {
  says: addHolderWithSig is called by a worker and checks the VASP admin's signature
  for:
  - action
  - justification
  - what
- id: direct
  source: '0x123314d39ab82c6ad1675f3ce4bea6b6724ec0b7'
  file: src/CHFD_VASP.sol
  lines:
  - 474
  - 482
  has: public onlyVasp(vaspId) onlyVaspAdmin(vaspId) nonZero(holderAddress) {
  says: addHolder does the same act on a direct call from a VASP admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0x123314d39ab82c6ad1675f3ce4bea6b6724ec0b7'
  file: src/CHFD_VASP.sol
  line: 141
  has: if (!_vasps[vaspId].admins[_msgSender()]) revert NotVaspAdmin();
  says: the direct functions check the caller against the VASP's admins
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isadmin
  storage: '0xd4c3ed58589bf6add15b8d204b431c99b723226e'
  slot: '0x26a73a0bc66fdc36035a425315d6a5b9033b7c768d6edbee2b4efb20265343fe'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xd192f8d4 is an admin of VASP 0x49c0853d at the block
  for:
  - evidence-1
  - evidence-3
- id: adminnonce
  nonce: '0xd192f8d478334415895bbb6559cdfe63776c9dd9'
  is: 0
  says: that VASP admin's account has sent no transaction
  for:
  - evidence-3
- id: admincode
  code: '0xd192f8d478334415895bbb6559cdfe63776c9dd9'
  is: empty
  says: that VASP admin's account has no code at the block
  for:
  - notes
- id: sigcount
  call: '0xd4c3ed58589bf6add15b8d204b431c99b723226e'
  fn: nonces(address)(uint256)
  args:
  - '0xd192f8d478334415895bbb6559cdfe63776c9dd9'
  is: 3
  says: three of that admin's signatures have been used here
  for:
  - evidence-3
- id: tx
  tx: '0xa05e61ddbaa8eb97cd0d8797ac55791bd9c55bd572b6dd0e3bb51342cfbc2e04'
  to: '0xd4c3ed58589bf6add15b8d204b431c99b723226e'
  ok: true
  says: a worker's call to this registry that added a holder succeeded
  for:
  - evidence-3
- id: holderlog
  logs: '0xd4c3ed58589bf6add15b8d204b431c99b723226e'
  topic: '0x7eaaf7094650cc7e4aa6106631392c1b092f9ed608c87dccd0d020702f656e7e'
  from: 25802209
  to: 25802209
  count: 1
  has: 1d62e913efd533952a05f76b3c3892db79c10a43
  says: the holder was added by the worker 0x1d62e913 at block 25,802,209
  for:
  - evidence-3
- id: worker
  call: '0xd4c3ed58589bf6add15b8d204b431c99b723226e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9c1bb4f8cf9b5f164defea2595d3d0a8e4fc851faa28dc638d37c00bda0905d3'
  - '0x1d62e913efd533952a05f76b3c3892db79c10a43'
  is: true
  says: 0x1d62e913 holds UPDATE_VASP_ROLE
  for:
  - notes
- id: init
  storage: '0xd4c3ed58589bf6add15b8d204b431c99b723226e'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: owner1
  call: '0xd4c3ed58589bf6add15b8d204b431c99b723226e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x27dd8cf43322699e0366d8e5b0b2218294b7f6b8'
  is: true
  says: 0x27dd8cf4 holds DEFAULT_ADMIN_ROLE, which authorizes upgrades
  for:
  - notes
- id: owner2
  call: '0xd4c3ed58589bf6add15b8d204b431c99b723226e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe472ed14e1ee6f47e785707b4eeefce3d93752f6'
  is: true
  says: 0xe472ed14 holds DEFAULT_ADMIN_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d4c3ed58, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CHFD VASP registry: admins'' signed acts each have a direct twin, so the card is PQ-19 signed-shortcut-lost,
    INFORMATIONAL (was LOW), not a rotation notice. addVasp (own signature only) may be a separate PQ-21 notice,
    not filed. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: each signed admin act recovers the admin with ECDSA and has a direct twin checking msg.sender is a VASP admin; a worker used the signed path"
  claims: "839a4fbdb51f03635e67ea77a07ffc0b82796b8f0f81f1f57e7b98f4205aa0cc"
related: []
---

## What happens

This registry lets each VASP's admins add holders, set limits and statuses, and manage admins, by a direct call or by an ECDSA signature that the operator's workers submit. An admin whose account takes real code can no longer sign; its direct calls still work, as does an EIP-7702 delegation.

## Evidence

- [The signature check](https://etherscan.io/address/0x123314d39ab82c6ad1675f3ce4bea6b6724ec0b7#code) requires the named signer to be a VASP admin and to equal the ECDSA-recovered address.
- [addHolder and the other direct functions](https://etherscan.io/address/0x123314d39ab82c6ad1675f3ce4bea6b6724ec0b7#code) accept a call from a VASP admin itself.
- [A worker added this holder](https://etherscan.io/tx/0xa05e61ddbaa8eb97cd0d8797ac55791bd9c55bd572b6dd0e3bb51342cfbc2e04) on the signature of a VASP admin whose account has sent no transaction.

## Reviewer notes

### Mechanism

The proxy runs CHFD_VASP (UUPS). addVaspAdminWithSig, removeVaspAdminWithSig, addHolderWithSig, setHolderLimitWithSig and setHolderStatusWithSig (lines 511-595) are callable only by UPDATE_VASP_ROLE workers; each takes a signer argument, bumps that signer's nonce and calls _verifyVaspAdminSignature (lines 287-304), which requires the signer to be an admin of the VASP and to equal ECDSA.recover of the EIP-712 digest. OpenZeppelin's ECDSA uses the ecrecover precompile only (ECDSA.sol line 190) and there is no ERC-1271 path. The same five acts exist as direct functions (lines 456-500) gated by onlyVaspAdmin, which checks msg.sender against the VASP's admins (line 141). Under EIP-8151 an admin account with real code no longer recovers, so only the signed versions fail. At the block the proxy is initialized and in use: the first VASP's admin 0xd192f8d4 is set (admins slot is 1), has no code and an account nonce of 0, and its signature nonce here is 3, so every act it made went through the signed path. Two EOAs hold DEFAULT_ADMIN_ROLE, which authorizes upgrades (line 128).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for admins with code: _verifyVaspAdminSignature and _verifySignature call only ECDSA.recover (lines 302, 643).
- Ruled out: a stored signer key the operator must rotate (the row's old root issue): the signer is each VASP's own admin, and every signed admin act has a direct twin gated by onlyVaspAdmin (lines 456-500), so it is a lost shortcut, not a key to rotate.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls Solidity's ecrecover built-in (ECDSA.sol line 190), which sets no fixed gas amount.
- Ruled out: addVasp (lines 408-442) registers a new VASP only on the new admin's own signature, with no direct twin; an account with real code cannot be a new VASP's first admin, though an existing admin can add it later with addVaspAdmin. This is a separate entry-by-own-signature notice, not folded in here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
