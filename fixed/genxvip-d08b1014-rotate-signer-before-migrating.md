---
id: genxvip-d08b1014-rotate-signer-before-migrating
format: 2
title: GenXVIP whitelist signing key must rotate before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing changes until the signing key's account takes real code; the owner can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  name: GenXVIP
  code: verified
  code_url: https://etherscan.io/address/0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x391fd74d878489981015635959c7c970e13ad057'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSigningAddress before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  file: contracts/GenXVIP.sol
  has: contract GenXVIP is
  says: the contract is named GenXVIP
  line: 27
  for:
  - name
- id: wl-fn
  source: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  file: contracts/GenXVIP.sol
  has: function whitelistMint(
  says: whitelistMint is a function of the contract
  line: 74
  for:
  - evidence-1
  - what
- id: wl-mod
  source: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  file: contracts/GenXVIP.sol
  has: requiresWhitelist(_signature)
  says: whitelistMint carries the requiresWhitelist modifier
  line: 80
  for:
  - evidence-1
  - what
- id: wl-flag
  source: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  file: contracts/GenXVIP.sol
  has: requireActiveWhitelist
  says: whitelistMint carries the requireActiveWhitelist modifier
  line: 81
  for:
  - notes
- id: recover
  source: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  file: contracts/mason/utils/EIP712Common.sol
  has: address recoveredAddress = digest.recover(signature);
  says: requiresWhitelist recovers the signature's address
  lines:
  - 125
  - 126
  for:
  - what
- id: compare
  source: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  file: contracts/mason/utils/EIP712Common.sol
  has: if (recoveredAddress != signingKey) revert InvalidSignature();
  says: the recovered address must equal signingKey
  line: 126
  for:
  - evidence-1
  - what
- id: key-decl
  source: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  file: contracts/mason/utils/EIP712Common.sol
  has: address signingKey = address(0);
  says: signingKey is a stored address
  line: 15
  for:
  - what
- id: setter
  source: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  file: contracts/mason/utils/EIP712Common.sol
  has: function setSigningAddress(address newSigningKey) public virtual onlyOwner {
  says: setSigningAddress replaces signingKey and is onlyOwner
  line: 78
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot
  storage: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000b'
  is: '0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4'
  says: storage slot 11 holds this account
  for:
  - what
- id: slot-diff
  call: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  fn: checkWhitelist(bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: with the stored value a bad signature reverts InvalidSignature
  for:
  - notes
- id: slot-zero
  call: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  fn: checkWhitelist(bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0xeac1e662'
  override:
    '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with slot 11 set to zero the same call reverts NoSigningKey, so slot 11 is signingKey
  for:
  - what
- id: signer-code
  code: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: empty
  says: the signing key's account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xd05f9d82c76076d0af50d14ad7273984d25fa9e4'
  is: 10
  says: the signing key's account nonce reads 10
  for:
  - what
- id: wl-active
  call: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  fn: whitelistIsActive()(bool)
  is: true
  says: whitelistIsActive reads true
  for:
  - what
- id: owner
  call: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  fn: owner()(address)
  is: '0x391fd74d878489981015635959c7c970e13ad057'
  says: owner() reads this account
  for:
  - justification
  - what
- id: owner-code
  code: '0x391fd74d878489981015635959c7c970e13ad057'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - justification
  - what
- id: setter-guard
  call: '0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a'
  fn: setSigningAddress(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x3e8be92f'
  says: setSigningAddress reverts for a caller that is not the owner
  for:
  - action
  - evidence-2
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
- who: r-0xd08b1014, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing changes until the signing key''s account takes real code; the owner
    can then replace the key.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: whitelistMint's requiresWhitelist compares the recovered address with signingKey (EIP712Common.sol:125-126); setSigningAddress is onlyOwner; slot 11, signer code, nonce and whitelistIsActive were read."
  claims: "43625dfb32726e5adc2d3d0ea3bfb016e60fe43062a0795a6315e6e91c3c6902"
related: []
---

## What happens

whitelistMint needs a signature that recovers to the stored signingKey. That key's account holds no code and its nonce reads 10; whitelistIsActive reads true. If the account takes real code, its signatures stop recovering to it until the owner calls setSigningAddress.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a#code) requires the requiresWhitelist modifier, which compares the recovered address with signingKey.
- [setSigningAddress](https://etherscan.io/address/0xd08b1014f075fc5c2e5edb804dcce65fb0b4154a#code) replaces signingKey and is onlyOwner; a non-owner call reverts.

## Reviewer notes

### Mechanism

whitelistMint (wl-fn, wl-mod) uses requiresWhitelist, which recovers the address and compares it with signingKey (recover, compare). The key sits in slot 11 (slot, slot-zero); setSigningAddress replaces it (setter, setter-guard).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The key's account holds no code (signer-code) and the owner's account holds no code (owner-code), so no reach question for the setter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
