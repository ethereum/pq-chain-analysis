---
id: gachaengine-91fe8244-rotate-signer-before-migrating
format: 2
title: GachaEngine's request signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91fe824401f705aff40b39063ccba0e0ee81f88a'
  name: GachaEngine
  code: verified
  code_url: https://etherscan.io/address/0x91fe824401f705aff40b39063ccba0e0ee81f88a#code
  copies: 2
  family: 2e2004d9b05a8e7944716d77cc9b1900
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSignatureGenerator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x91fe824401f705aff40b39063ccba0e0ee81f88a'
  file: contracts/GachaEngine.sol
  line: 70
  has: address signer = digest.recover(signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x91fe824401f705aff40b39063ccba0e0ee81f88a'
  file: contracts/GachaEngine.sol
  line: 71
  has: 'require(signer == signature_generator, "GachaEngine: invalid signature");'
  says: the recovered address must equal the stored signature generator
  for:
  - evidence-1
  - justification
  - what
- id: burnmint
  source: '0x91fe824401f705aff40b39063ccba0e0ee81f88a'
  file: contracts/GachaEngine.sol
  lines:
  - 75
  - 76
  has: collection.mintBatch(user, collectionsId, "");
  says: a signed request burns the user's tickets and mints collection items
  for:
  - what
- id: signer
  storage: '0x91fe824401f705aff40b39063ccba0e0ee81f88a'
  slot: '0x3'
  is: '0x00000000000000000000000088935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  says: the stored signature generator is 0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6
  for:
  - what
- id: eoa
  code: '0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: setter
  source: '0x91fe824401f705aff40b39063ccba0e0ee81f88a'
  file: contracts/GachaEngine.sol
  lines:
  - 117
  - 119
  has: function setSignatureGenerator(address _signature_generator) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role can replace the signature generator
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x91fe824401f705aff40b39063ccba0e0ee81f88a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6'
  is: true
  says: the signer account holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: notpaused
  call: '0x91fe824401f705aff40b39063ccba0e0ee81f88a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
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
- who: r-91fe8244, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: GachaEngine execute burns a ticket and mints a collection item only on a
    plain ECDSA signature from one stored signer (no ERC-1271); the signer also holds the admin role and can replace
    itself with setSignatureGenerator. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers via ECDSA and requires signer == signature_generator (GachaEngine.sol:70-71); slot 3 holds the codeless signer, which has DEFAULT_ADMIN_ROLE for setSignatureGenerator"
  claims: "450bd149d4fee7e0bf5ec98bcd5c37734cea22310f85525e8ffcc10844178b19"
related: []
---

## What happens

GachaEngine burns a user's tickets and mints collection items only when a request carries an ECDSA signature from one stored signer key. If that key's account takes real code, every request is refused; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x91fe824401f705aff40b39063ccba0e0ee81f88a#code) recovers the signer with ECDSA and requires it to equal the stored signature generator.
- [setSignatureGenerator](https://etherscan.io/address/0x91fe824401f705aff40b39063ccba0e0ee81f88a#code) lets the admin role replace the signer; the signer key itself holds that role.

## Reviewer notes

### Mechanism

execute (GachaEngine.sol, lines 63-79) checks the deadline, builds an EIP-712 digest of the request, recovers the signer with OpenZeppelin ECDSA.recover (line 70) and requires it to equal signature_generator (line 71), then burns the user's tickets and mints collection items (lines 75-76). signature_generator is in storage slot 3 and holds 0x88935e6394c62aaca273b6950b5ee4fbfe82d0f6, an account with no code and 20 transactions sent. setSignatureGenerator (lines 117-119) replaces it and is gated by DEFAULT_ADMIN_ROLE, which that same account holds at the block. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: execute uses only ECDSA.recover and an equality check (lines 70-71).
- Ruled out: a gas amount fixed in the code: the recovery goes through the library's ecrecover call with no constant gas.
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no upgrade function; the contract is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
