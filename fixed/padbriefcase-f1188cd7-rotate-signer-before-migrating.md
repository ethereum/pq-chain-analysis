---
id: padbriefcase-f1188cd7-rotate-signer-before-migrating
format: 2
title: PAD Briefcase whitelist mint stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; the owner can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1188cd7170c2969230b7a53d53c83e5fa95980c'
  name: PADBriefcase
  code: verified
  code_url: https://etherscan.io/address/0xff00c71581cf28be295c069d749e60acad12e030#code
  proxy_of: '0xff00c71581cf28be295c069d749e60acad12e030'
  copies: 2
  family: dcbae653dcfbc0ee4b7e9db2a67cc6e5
  upgradeable: 'yes'
  admin: '0x395312e3f0be772a82aecb72ef02aa5569037590'
value:
  usd: 54
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Transfer ownership to a key that stays an account without real code before the owner's account moves to
  real code.
evidence_level: source
checks:
- id: checksig
  source: '0xff00c71581cf28be295c069d749e60acad12e030'
  file: PADBriefcase.sol
  lines:
  - 1103
  - 1108
  has: ) == owner();
  says: the whitelist signature is recovered with ECDSA and must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: wlmint
  source: '0xff00c71581cf28be295c069d749e60acad12e030'
  file: PADBriefcase.sol
  lines:
  - 1092
  - 1095
  has: require(_checkSig(msg.sender, sig), "User not whitelisted!");
  says: the whitelist mint needs the owner's signature for the caller
  for:
  - what
- id: transfer
  source: '0xff00c71581cf28be295c069d749e60acad12e030'
  file: PADBriefcase.sol
  lines:
  - 157
  - 160
  has: function transferOwnership(address newOwner) external virtual onlyOwner {
  says: the owner can set a new owner
  for:
  - action
  - evidence-2
  - justification
- id: toggle
  source: '0xff00c71581cf28be295c069d749e60acad12e030'
  file: PADBriefcase.sol
  lines:
  - 1160
  - 1162
  has: _onlyWhiteList = !_onlyWhiteList;
  says: the owner switches the whitelist mint on and off
  for:
  - what
- id: owner
  call: '0xf1188cd7170c2969230b7a53d53c83e5fa95980c'
  fn: owner()(address)
  is: '0xa4446ab63221cd3e3bd22a90d577f68a9a316941'
  says: the current owner, whose key signs whitelist mints
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xa4446ab63221cd3e3bd22a90d577f68a9a316941'
  is: empty
  says: the owner is an account without code at the block
  for:
  - notes
- id: status
  call: '0xf1188cd7170c2969230b7a53d53c83e5fa95980c'
  data: '0x8b2c92ab'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: the whitelist mint is off and the public mint is on at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f1188cd7-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: whitelistMint (lines 1092-1101) requires the whitelist flag and _checkSig(msg.sender, sig). _checkSig
    (lines 1103-1108) recovers the signature over the buyer''s address with OpenZeppelin ECDSA and compares it with
    owner(). The owner at the block is an account with no code. transferOwnership (line 157) lets the owner set
    a new owner; toggleWhitelist (line 1160) switches the whitelist mint on and off; it is off at the block. INFORMATIONAL
    PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines confirm whitelistMint needs an ECDSA signature equal to owner() with no ERC-1271 path, and transferOwnership lets the owner rotate first; PQ-17 INFORMATIONAL fits and all checks pass."
  claims: "6c668b61aad6572b8f71c46d0556fd15e24bfeaff75b68fb973ed5b9951f3ae0"
related: []
---

## What happens

This NFT's whitelist mint accepts a buyer only with an ECDSA signature by the contract's owner. If the owner's account moves to real code, those signatures stop counting; an EIP-7702 delegation keeps working. The whitelist mint is switched off at this block, and the owner can switch it back on.

## Evidence

- [_checkSig](https://etherscan.io/address/0xff00c71581cf28be295c069d749e60acad12e030#code) recovers the signature with ECDSA and compares it with owner().
- [transferOwnership](https://etherscan.io/address/0xff00c71581cf28be295c069d749e60acad12e030#code) lets the owner hand ownership, and so the signing key, to another address.

## Reviewer notes

### Mechanism

whitelistMint (lines 1092-1101) requires the whitelist flag and _checkSig(msg.sender, sig). _checkSig (lines 1103-1108) recovers the signature over the buyer's address with OpenZeppelin ECDSA and compares it with owner(). The owner at the block is an account with no code. transferOwnership (line 157) lets the owner set a new owner; toggleWhitelist (line 1160) switches the whitelist mint on and off; it is off at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _checkSig has none (lines 1103-1108).
- Ruled out: fixed gas: the recovery is the ecrecover builtin, with all gas forwarded.
- Ruled out: the proxy admin recovered in old whitelist mints is not the current owner; the owner read at the block is the signer now.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
