---
id: daylightscoutsharvester-d176d7d0-rotate-signer-before-migrating
format: 2
title: 'Daylight Scouts: Harvesters signer must rotate before taking real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing changes unless the signing key's account takes real code; the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  name: DaylightScoutsHarvester
  code: verified
  code_url: https://etherscan.io/address/0xd176d7d014656c99f36055c5fbc4d534ad421afd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setAllowlistSigningAddress before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  file: contracts/ScoutRank.sol
  has: contract DaylightScoutsHarvester is
  says: the contract's declared name
  line: 16
  for:
  - name
- id: nameread
  call: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  fn: name()(string)
  is: 'Daylight Scouts: Harvesters'
  says: 'the contract''s own name reads Daylight Scouts: Harvesters'
  for:
  - what
- id: mintfn
  source: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  file: contracts/ScoutRank.sol
  has: function allowlistMint(
  says: the minting function is declared with the allowlist modifier
  lines:
  - 118
  - 120
  for:
  - evidence-1
- id: mintmod
  source: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  file: contracts/ScoutRank.sol
  has: requiresAllowlist(signature)
  says: allowlistMint runs the allowlist signature check
  lines:
  - 118
  - 120
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  file: contracts/SignedAllowlists.sol
  has: address recoveredAddress = digest.recover(signature);
  says: the signature is recovered with ECDSA
  line: 70
  for:
  - evidence-1
  - what
- id: compare
  source: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  file: contracts/SignedAllowlists.sol
  has: require(recoveredAddress == AllowlistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored signing key
  line: 72
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  file: contracts/SignedAllowlists.sol
  has: function setAllowlistSigningAddress(address newSigningKey)
  says: a function replaces the stored signing key
  lines:
  - 47
  - 52
  for:
  - action
  - what
- id: setter-guard
  source: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  file: contracts/SignedAllowlists.sol
  has: onlyOwner
  says: the setter is guarded by onlyOwner
  lines:
  - 47
  - 50
  for:
  - what
- id: slot
  storage: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000b'
  is: '0x0000000000000000000000006dfeb9045b8fdac2e768ee2cf5419465988c0772'
  says: storage slot 11 holds the signing key account
  for:
  - what
- id: signer-code
  code: '0x6dfeb9045b8fdac2e768ee2cf5419465988c0772'
  is: empty
  says: the signing key account holds no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x6dfeb9045b8fdac2e768ee2cf5419465988c0772'
  is: 0
  says: the signing key account has sent no transaction at the block
  for:
  - justification
  - what
- id: refused
  call: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  data: '0x95fc164f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000413b80e95dc3934bbeacbac893f300389ff8254e5cb4405075625b9d4454a078a0218ca7a443ba49de0c73f5641a8f4381921367c853dfbcfd62691ba8a1f1db181b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000abc'
  reverts_with: Invalid Signature
  says: a signature by a throwaway key is refused with the stored signing key
  for:
  - what
- id: accepted
  call: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  data: '0x95fc164f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000413b80e95dc3934bbeacbac893f300389ff8254e5cb4405075625b9d4454a078a0218ca7a443ba49de0c73f5641a8f4381921367c853dfbcfd62691ba8a1f1db181b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000abc'
  reverts: false
  override:
    '0xd176d7d014656c99f36055c5fbc4d534ad421afd':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000f155a6db45eee6800b9c20d33f6440bdb126a6fa'
  says: the same call passes when slot 11 is set to the throwaway key's address, so slot 11 is the signing key and
    the mint path runs
  for:
  - what
- id: unpaused
  call: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  fn: paused()(bool)
  is: false
  says: the contract reads as not paused at the block
  for:
  - what
- id: owner
  call: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  fn: owner()(address)
  is: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
  is: empty
  says: the owner account holds no code at the block
  for:
  - notes
- id: rotate-denied
  call: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  fn: setAllowlistSigningAddress(address)
  args:
  - '0xf155a6db45eee6800b9c20d33f6440bdb126a6fa'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner cannot call the setter
  for:
  - action
  - justification
  - what
- id: rotate-ok
  call: '0xd176d7d014656c99f36055c5fbc4d534ad421afd'
  from: '0x6860a976ad57c6c41d3697682cdace90c8db3c26'
  reverts: false
  says: the same call from the owner passes
  data: '0xbe00df4a000000000000000000000000f155a6db45eee6800b9c20d33f6440bdb126a6fa'
  for:
  - action
  - justification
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
- who: r-0xd176d7d0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing changes unless the signing key''s account takes real code; the owner
    can replace the key.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: signature path is live (paused() false, accepted check passes with the key swapped, requiresAllowlist/recover/compare lines read), key account has no code and nonce 0, owner-only setter shown by rotate-denied/rotate-ok."
  claims: "718fb7d8af49a2cc4f2862917d5f084c2d8d5896010388d6a89256e1e3724885"
related: []
---

## What happens

Daylight Scouts: Harvesters mints to a caller whose signature recovers to the stored signing key. The key's account has no code and has sent no transaction; the contract reads as not paused. The owner can replace the key.

## Evidence

- [allowlistMint](https://etherscan.io/address/0xd176d7d014656c99f36055c5fbc4d534ad421afd#code) runs a check that the signature recovers to the stored signing key.

## Reviewer notes

### Mechanism

mintmod and recover: allowlistMint's modifier recovers the signature; compare: it must equal the stored key; slot and accepted: slot 11 is that key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: setter-guard and rotate-denied: a non-owner cannot replace the key; owner-code shows the owner account holds no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
