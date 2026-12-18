---
id: kollection-ef498e9c-rotate-signer-before-migrating
format: 2
title: Mints stop if the KOLLECTION signing address moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A mint needs the stored signing address's ECDSA signature; the owner can replace that key before
  it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef498e9c6f9a8f35ac28669633f5530d1da7f7b8'
  name: KOLLECTION
  code: verified
  code_url: https://etherscan.io/address/0xef498e9c6f9a8f35ac28669633f5530d1da7f7b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d357823677665ae28fc1ff7d0ab1ce06478dd60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signing address with setSigningAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xef498e9c6f9a8f35ac28669633f5530d1da7f7b8'
  file: contracts/Kollection.sol
  lines:
  - 160
  - 163
  has: return signingAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xef498e9c6f9a8f35ac28669633f5530d1da7f7b8'
  file: contracts/Kollection.sol
  lines:
  - 165
  - 168
  has: return signingAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: a second signed entry checks the same stored address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xef498e9c6f9a8f35ac28669633f5530d1da7f7b8'
  file: contracts/Kollection.sol
  lines:
  - 170
  - 173
  has: function setSigningAddress(address newSigningAddress) public onlyOwner {
  says: the owner replaces the signing address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-now
  call: '0xef498e9c6f9a8f35ac28669633f5530d1da7f7b8'
  fn: signingAddress()(address)
  is: '0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d'
  says: the signing address set at the block
  for:
  - notes
- id: owner
  call: '0xef498e9c6f9a8f35ac28669633f5530d1da7f7b8'
  fn: owner()(address)
  is: '0x0d357823677665ae28fc1ff7d0ab1ce06478dd60'
  says: the owner that can rotate the key
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ef498e9c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KOLLECTION checks mint signatures with ECDSA against the stored signingAddress, which setSigningAddress
    replaces under onlyOwner. PQ-17 migration notice, severity moved from the study''s LOW to INFORMATIONAL. The
    refuter agreed and noted that a second key, signingAddressC, gates claim paths and setSigningAddress does not
    rotate it, which is a separate issue.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kollection requires signingAddress == recover(messageHash) at lines 160-168, and setSigningAddress rotates that key under onlyOwner (lines 170-173)."
  claims: "8d2316496b1c3e510eb5367dbe641c15c870b89c294d27c4cfafffc63e82c06f"
related: []
---

## What happens

KOLLECTION checks mint signatures with ECDSA and requires the recovered address to equal the stored signing address. If that key takes real code the recovery returns nothing and every signed mint is refused until the owner sets a new address.

## Evidence

- [Kollection.sol](https://etherscan.io/address/0xef498e9c6f9a8f35ac28669633f5530d1da7f7b8#code) recovers the mint signature and requires it to equal the stored signing address.
- [setSigningAddress](https://etherscan.io/address/0xef498e9c6f9a8f35ac28669633f5530d1da7f7b8#code) lets the owner replace the key; at the block it is 0x9a16…cd0d.

## Reviewer notes

### Mechanism

Kollection.sol lines 160-163 and 165-168 require signingAddress == messageHash.toEthSignedMessageHash().recover(signature). signingAddress is a public storage address (line 50) replaced by setSigningAddress under onlyOwner (lines 170-173).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the stored address, with no signature check on it.
- Ruled out: no way to rotate: setSigningAddress (lines 170-173) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the mint has no pause on this check.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signing address is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
