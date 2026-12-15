---
id: swap-0ea1b7b4-rotate-signer-before-migrating
format: 2
title: KYC signer key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures of a signer that moves to real code stop being accepted; an admin can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  name: Swap
  code: verified
  code_url: https://etherscan.io/address/0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the admin call updateKycSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  file: src/Swap.sol
  line: 20
  has: contract Swap is
  says: the contract is named Swap
  for:
  - notes
- id: contribute
  source: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  file: src/Swap.sol
  lines:
  - 135
  - 138
  has: isAllowed(_sender, _callData) == MAGICVALUE
  says: contribute requires isAllowed to return the magic value
  for:
  - what
- id: guard
  source: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  file: src/Swap.sol
  line: 135
  has: external whenNotPaused {
  says: contribute carries the whenNotPaused modifier
  for:
  - what
- id: recover
  source: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  file: src/Swap.sol
  lines:
  - 197
  - 205
  has: ecrecover(
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  file: src/Swap.sol
  line: 207
  has: if (abi.decode(kycSignerData, (address)) == signer) {
  says: the recovered address is compared to the stored KYC signer
  for:
  - evidence-1
  - justification
  - what
- id: body
  source: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  file: src/Swap.sol
  lines:
  - 188
  - 212
  has: function isAllowed(
  says: the whole isAllowed function recovers, compares and returns; it has no ERC-1271 call
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  file: src/Swap.sol
  lines:
  - 274
  - 278
  has: kycSignerData = _kycSignerData;
  says: updateKycSigner stores a new signer
  for:
  - action
  - evidence-2
  - justification
- id: isadmin
  source: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  file: src/Swap.sol
  line: 276
  has: ) external isAdmin {
  says: updateKycSigner is guarded by isAdmin
  for:
  - action
  - evidence-2
- id: signer
  call: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  fn: kycSignerData()(bytes)
  is: '0x000000000000000000000000e20547451d486c7d0223aeea2cc2bb56598e5d7b'
  says: the stored KYC signer is 0xe20547451d486c7d0223aeea2cc2bb56598e5d7b
  for:
  - what
- id: admin
  call: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7E79a9B8c8Cd7af4fc370713C01c5C0CDf952066'
  is: 'true'
  says: 0x7E79a9B8c8Cd7af4fc370713C01c5C0CDf952066 holds the admin role
  for:
  - action
  - justification
- id: paused
  call: '0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d'
  fn: paused()(bool)
  is: 'true'
  says: paused() returns true
  for:
  - what
- id: nocode
  code: '0xe20547451d486c7d0223aeea2cc2bb56598e5d7b'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: nonce
  nonce: '0xe20547451d486c7d0223aeea2cc2bb56598e5d7b'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0ea1b7b4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures of a signer that moves to real code stop being accepted; an admin
    can replace the key first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isAllowed (Swap.sol:188-212) ecrecovers and compares to kycSignerData with no ERC-1271; updateKycSigner is isAdmin; paused() true is read and stated."
  claims: "ba34d8759cba34dd1f60f48d4723eeb4d4237a846481d0624218f33a8ae27161"
related: []
---

## What happens

contribute requires an ECDSA signature over the caller's address to recover to the stored KYC signer. A signer that moves to real code is no longer recovered, so its signatures stop working. paused() reads true and contribute is whenNotPaused; the signer has no code and sent no transaction.

## Evidence

- [isAllowed](https://etherscan.io/address/0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d#code) recovers the signature with ecrecover and compares it to the stored signer.
- [updateKycSigner](https://etherscan.io/address/0x0ea1b7b4b3b29f907e7eb78852dceab3f4daa83d#code) replaces the signer and needs the admin role.

## Reviewer notes

### Mechanism

body shows isAllowed recovering with ecrecover and cmp the compare to the stored signer; contribute requires the result. setter replaces the signer for the admin role (isadmin, admin).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: body covers the whole isAllowed function and has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
