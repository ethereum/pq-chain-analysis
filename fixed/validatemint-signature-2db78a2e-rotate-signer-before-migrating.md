---
id: validatemint-signature-2db78a2e-rotate-signer-before-migrating
format: 2
title: BoredBox mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until box 1's signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  name: ValidateMint_Signature
  project: boredbox
  code: verified
  code_url: https://etherscan.io/address/0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42#code
  copies: 2
  family: baab9a9749652d7def2f35fedeb81eca
  admin: '0x935a6162f6830ed6b67715194a2702c5b4f8d115'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace box 1's signer with updateKey before that signer's account moves to real code.
evidence_level: source
checks:
- id: validate-call
  source: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  file: contracts/ValidateMint_Signature.sol
  line: 59
  has: require(SignatureChecker.isValidSignatureNow(box__signer[boxId], hash, signature), "Invalid signature");
  says: validate checks the signature against the stored box signer
  for:
  - what
- id: validate-iface
  source: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  file: '@boredbox-solidity-contracts/interface-validate-mint/contracts/IValidateMint.sol'
  line: 4
  has: customizes mint requirements
  says: validate is the mint requirement check of this interface
  for:
  - what
- id: sig-65-bytes
  source: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  file: contracts/ValidateMint_Signature.sol
  line: 57
  has: bytes memory signature = BytesLib.slice(auth, 32, 65);
  says: validate keeps exactly 65 bytes of auth as the signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-passed
  source: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  file: contracts/ValidateMint_Signature.sol
  line: 59
  has: SignatureChecker.isValidSignatureNow(box__signer[boxId], hash, signature)
  says: only that 65-byte slice reaches SignatureChecker and its ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: checker-ecdsa
  source: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: if (error == ECDSA.RecoverError.NoError && recovered == signer) {
  says: ECDSA recovery is tried first and accepted when it returns the signer
  for:
  - what
- id: checker-1271
  source: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 38
  has: IERC1271.isValidSignature.selector, hash, signature
  says: otherwise the signer is asked through ERC-1271 with the signature it was given
  for:
  - what
- id: signer-1
  call: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  fn: box__signer(uint256)(address)
  args:
  - 1
  is: '0xfEA90A692d5f49d5317981a252C27d8B3039ac0A'
  says: box 1 has a stored signer
  for:
  - action
  - what
- id: owner
  call: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  fn: owner()(address)
  is: '0x935A6162F6830ED6b67715194a2702C5b4F8D115'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x935a6162f6830ed6b67715194a2702c5b4f8d115'
  is: empty
  says: the owner is an account without code, able to call onlyOwner functions
  for:
  - action
  - justification
  - what
- id: updatekey
  source: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  file: contracts/ValidateMint_Signature.sol
  lines:
  - 98
  - 102
  has: function updateKey(uint256 boxId, address signer) external onlyOwner {
  says: the owner can replace a box's signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42'
  file: contracts/ValidateMint_Signature.sol
  line: 18
  has: https://boredbox.io/
  says: the verified source names BoredBox as its project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2db78a2e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: validate passes only a 65-byte slice of the signature to SignatureChecker (line 57),
    so ERC-1271 never gets a full signature and a signer that moves to post-quantum code is refused; the row stays
    a PQ-17 migration notice: rotate box 1''s signer with updateKey before migrating (the card was edited after
    this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: ValidateMint_Signature passes only 65 bytes to SignatureChecker, so
    ERC-1271 cannot carry a PQ signature; owner can updateKey. Corrected after a refuter disagreed with removal
    (#1030 ruling). LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "49c2f882b74a8ce275760468fe02dfc45ec6202bb4f85782d9cb0b2704db2c62"
related: []
---

## What happens

This contract checks mint authorisations for box 1 against one stored signer key. If that signer's account takes real code, ECDSA fails and its code is asked with only a 65-byte signature, so a post-quantum signature cannot pass. The owner can replace the key; an EIP-7702 delegation keeps working.

## Evidence

- [validate](https://etherscan.io/address/0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42#code) cuts the signature to 65 bytes and checks it against the box's stored signer.
- [updateKey](https://etherscan.io/address/0x2db78a2ef85f339d29ec697f10ebd6611d3d2f42#code) lets the owner replace a box's signer.

## Reviewer notes

### Mechanism

validate (ValidateMint_Signature.sol lines 41-87) requires a stored signer for the box (line 47), slices exactly 65 bytes of auth as the signature (line 57) and passes them to OpenZeppelin 4.5 SignatureChecker.isValidSignatureNow with box__signer[boxId] (line 59). SignatureChecker tries ECDSA first (lines 30-33) and otherwise calls the signer's ERC-1271 isValidSignature with the same 65 bytes (lines 35-38). Under EIP-8151 a signer with real code no longer recovers, so its code decides, but it only ever receives 65 bytes, too short for a post-quantum signature. updateKey (lines 98-103) is onlyOwner and replaces a set box signer; the owner at the block is an account without code. Only box 1 has a signer among ids 0 to 10.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the ERC-1271 fallback as a disproof: it receives only the 65-byte slice of auth (line 57), not a full signature, so a migrated post-quantum signer cannot pass.
- Ruled out: a direct path without a signature: validate has no branch for a call from the signer itself.
- Ruled out: boxes 0 and 2 to 10 have no signer at the block; higher ids were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
