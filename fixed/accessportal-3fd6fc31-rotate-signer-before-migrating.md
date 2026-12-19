---
id: accessportal-3fd6fc31-rotate-signer-before-migrating
format: 2
title: 'AccessPortal: replace the identity issuer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the issuer's account takes real code, and the owner can replace the issuer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  name: AccessPortal
  code: verified
  code_url: https://etherscan.io/address/0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4#code
  copies: 3
  family: e9f8c2ccce67b006d0189d68b6aa664a
  upgradeable: 'no'
  admin: '0x80a5133514ba2a11ec2f6ce838ee3fb7f92fc766'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the identity issuer with setIdentityIssuer before moving the current issuer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  file: contracts/core/access/AccessPortal.sol
  line: 405
  has: address signer = messageHash.recover(signature);
  says: _isSignatureValid recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  file: contracts/core/access/AccessPortal.sol
  line: 407
  has: return signer == identityIssuer;
  says: the recovered address must be the stored identity issuer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  file: contracts/core/access/AccessPortal.sol
  line: 130
  has: function setIdentityIssuer(address identityIssuer_) external onlyOwner {
  says: only the owner can call setIdentityIssuer, which replaces the issuer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: issuer
  call: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  fn: identityIssuer()(address)
  is: '0x8d7f81a3e1ac2a997cbf5232b9ac0886bb3dabe4'
  says: the identity issuer at the block
  for:
  - action
  - evidence-3
  - what
- id: issuer-code
  code: '0x8d7f81a3e1ac2a997cbf5232b9ac0886bb3dabe4'
  is: empty
  says: 'the issuer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
- id: owner
  call: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  fn: owner()(address)
  is: '0x80a5133514ba2a11ec2f6ce838ee3fb7f92fc766'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-safe
  call: '0x80a5133514ba2a11ec2f6ce838ee3fb7f92fc766'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
  - what
- id: owner-safe-owners
  call: '0x80a5133514ba2a11ec2f6ce838ee3fb7f92fc766'
  fn: getOwners()(address[])
  is:
  - '0x8766248f2da9027c921c6dbf5cae56a60b86a8fe'
  - '0x6067897856e80f99304308525408b046680a13c1'
  - '0x1c4b174305fe64ae282c09bc6a557d16fca23b45'
  - '0x1a1d5bbb8c85525e444a10a959ddd72cfb46d7a1'
  says: the Safe has four owners
  for:
  - evidence-2
- id: paused
  call: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: counter
  storage: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  slot: '14'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: '_tokenIdCounter is 0: no pass has been issued'
  for:
  - what
- id: no-token-1
  call: '0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  reverts: true
  says: pass 1 does not exist
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3fd6fc31, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AccessPortal: mint, mintBridged and extend accept only an ECDSA signature from the stored identityIssuer,
    an account without code, with no ERC-1271 path. The owner, a 2-of-4 Safe, can replace it with setIdentityIssuer.
    Not paused; no pass minted yet. A migration notice: LOW re-rated INFORMATIONAL. Two same-deployer copies are
    counted in runs.tsv, but no data file names them. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: _isSignatureValid (AccessPortal.sol:405-407) recovers with ECDSA and requires identityIssuer; setIdentityIssuer (line 130, onlyOwner) rotates it; no 1271, no owner mint, not paused, counter 0."
  claims: "9dc00b9f4c3c22c99ddc1c5d0602cb718cf04785b7f9262c59f9873d2d41f205"
related: []
---

## What happens

AccessPortal mints and extends access passes only with an ECDSA signature from the identity issuer it keeps in storage. If that account takes real code, its signatures are refused; an EIP-7702 delegation keeps working. The owner, a Safe, can replace the issuer. No pass has been minted yet.

## Evidence

- [_isSignatureValid](https://etherscan.io/address/0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4#code) recovers the signature with ECDSA and accepts only the stored identity issuer; it never asks that account.
- [setIdentityIssuer](https://etherscan.io/address/0x3fd6fc3173bc3d8b4c70d0e4a2f94e573d2871b4#code) replaces the issuer; only the owner, a 2-of-4 [Safe](https://etherscan.io/address/0x80a5133514ba2a11ec2f6ce838ee3fb7f92fc766), can call it.
- The issuer at the block is [0x8d7f…abe4](https://etherscan.io/address/0x8d7f81a3e1ac2a997cbf5232b9ac0886bb3dabe4), an account without code.

## Reviewer notes

### Mechanism

mint, mintBridged and extend (lines 177-331) build a hash of the request and call _isSignatureValid (lines 400-408), which recovers the signer of the eth-signed hash with OpenZeppelin ECDSA (line 405) and requires it to equal identityIssuer (line 407). The issuer at the block is 0x8d7f81a3e1ac2a997cbf5232b9ac0886bb3dabe4, an account without code and nonce 0 (it signs off chain). setIdentityIssuer (line 130, onlyOwner) writes it through _setIdentityIssuer (line 456). The owner is 0x80a5133514ba2a11ec2f6ce838ee3fb7f92fc766, a Safe with threshold 2 of 4 EOA owners. The contract is not paused and has no compliance managers. Storage slot 14 (_tokenIdCounter, after identityIssuer at slot 8 and the five mappings and array) is 0 and ownerOf(1) reverts: no pass has been issued. Under EIP-8151 a recovery for an issuer account with real code returns no address, so mint and extend revert until the owner sets a new issuer.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an issuer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and _isSignatureValid has no code branch (lines 400-408).
- Ruled out: a direct path: no owner function mints or extends a pass without the issuer's signature; the owner can only revoke (line 336).
- Ruled out: path closed: paused() is false and the issuer is set; nothing is minted yet, but the signed path is open.
- Ruled out: a rated issue: OpenZeppelin ECDSA uses a plain staticcall to the precompile with all gas, and the signature is checked when the request is made, not rechecked later.
- Ruled out: copies: the study lists two other addresses with this code from the same deployer; this review could not name them (the CREATE addresses of the four Safe owners up to their nonces hold other code, and logs are out of reach), so which copies are in use is left to the reader. The AccessPortal at 0x04dc76740ad3ad4eda31b76ed7d2b4fef8b06439 has the same issuer and owner but other code and its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
