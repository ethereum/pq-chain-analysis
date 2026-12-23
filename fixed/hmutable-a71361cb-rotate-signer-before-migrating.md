---
id: hmutable-a71361cb-rotate-signer-before-migrating
format: 2
title: hMU contract signatures stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the owner's account takes real code; the owner can still move ownership by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  name: Hmutable
  project: hmutable
  code: verified
  code_url: https://etherscan.io/address/0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b5edffa26f812add2672f0a012c378f513ac4b3'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a key that will keep signing before moving the owner's account to real code.
evidence_level: source
checks:
- id: erc1271
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: src/Hmutable.sol
  line: 231
  has: if (armed[hash] && signer != address(0) && ECDSA.tryRecoverCalldata(hash, signature) == signer) {
  says: isValidSignature accepts only an armed hash whose ECDSA-recovered signer is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-src
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: src/Hmutable.sol
  line: 230
  has: address signer = owner();
  says: the trusted signer is the stored owner
  for:
  - evidence-1
  - what
- id: arm
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: src/Hmutable.sol
  lines:
  - 224
  - 226
  has: function arm(bytes32 digest, bool ok) external onlyOwner {
  says: only the owner arms the hashes the contract will sign
  for:
  - evidence-1
  - what
- id: transfer
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: lib/solady/src/auth/Ownable.sol
  line: 174
  has: function transferOwnership(address newOwner) public payable virtual onlyOwner {
  says: the owner can replace itself with a new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: checkowner
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: lib/solady/src/auth/Ownable.sol
  line: 155
  has: if iszero(eq(caller(), sload(_OWNER_SLOT))) {
  says: onlyOwner checks the caller, not a signature, so an owner with code can still call it
  for:
  - evidence-2
  - justification
- id: owner-call
  call: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  fn: owner()(address)
  is: '0x9B5EdFFA26F812ADd2672f0a012C378f513ac4b3'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x9b5edffa26f812add2672f0a012c378f513ac4b3'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - justification
- id: mint-self
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: src/Hmutable.sol
  line: 128
  has: _mint(address(this), SUPPLY);
  says: the contract minted the whole supply to itself
  for:
  - whose
- id: held-hmu
  call: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  is: '27260811077247854680525'
  says: the contract holds about 27,260 hMU of its own
  for:
  - whose
- id: position
  call: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  fn: ownerOf(uint256)(address)
  args:
  - '368716'
  is: '0xA71361CB0dd30aE39dC904714E57Bc42D7b8d29E'
  says: the contract owns its seeded pool position
  for:
  - whose
- id: position-id
  call: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  fn: hookPositionTokenId()(uint256)
  is: '368716'
  says: the seeded pool position is token 368716
  for:
  - whose
- id: team
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: src/Hmutable.sol
  line: 59
  has: /// @author hmutable team <3
  says: the verified source names the hmutable team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a71361cb, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): Hmutable''s isValidSignature (Hmutable.sol 229-235) accepts
    only an owner-armed hash signed with ECDSA by the stored owner; the owner (no code, nonce 24) can transfer ownership
    by a direct call and can un-arm hashes, so nobody relies on a held signature. A second issue on this address,
    judged on its own row. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "77043c56a95847774abcd6efb2ce6a3c0810189fb1ebabe4f79d2d78b41bb40a"
related: []
---

## What happens

The hMU token contract signs for itself through ERC-1271: it accepts a hash the owner has armed and signed with ECDSA. If the owner's account takes real code, those signatures stop counting until ownership moves to another key; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e#code) approves a hash only if it is armed and its ECDSA signer is the stored owner.
- The [owner](https://etherscan.io/address/0x9b5edffa26f812add2672f0a012c378f513ac4b3) has no code and can hand ownership to a new key with transferOwnership.

## Reviewer notes

### Mechanism

isValidSignature (Hmutable.sol lines 229-235) reads owner() (line 230) and returns the ERC-1271 magic value only when armed[hash] is true and ECDSA.tryRecoverCalldata returns the owner (line 231); otherwise 0xffffffff. arm (line 224) is onlyOwner and sets armed[digest]. tryRecoverCalldata calls the ecrecover precompile with all gas (ECDSA.sol line 223). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so no armed hash validates. Solady onlyOwner compares caller() with the stored owner (Ownable.sol line 155), so an owner with code can still call arm and transferOwnership (line 174) directly and hand ownership to a key that signs; renounceOwnership is disabled (lines 146-147). At block 26,438,999 the owner 0x9b5e...c4b3 has no code and nonce 24. The contract minted its supply to itself (line 128) and holds 27,260.81 hMU and pool position NFT 368716 of the v4 position manager, assets that a contract signature could authorise moving.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: tryRecoverCalldata passes gas() to the precompile (ECDSA.sol line 223).
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature only recovers with ECDSA (line 231).
- Ruled out: an unset or unreachable key: owner() is 0x9b5e...c4b3, an account with no code and nonce 24; renounceOwnership reverts (lines 146-147).
- Ruled out: the permit path of hMU holders is a separate notice already filed for this address (signed-shortcut-lost).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
