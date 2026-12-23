---
id: altairaguildmembership-8f076006-rotate-signer-before-migrating
format: 2
title: Altaira whitelist signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a signer moves to real code; a role holder can list a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  name: AltairaGuildMembership
  code: verified
  code_url: https://etherscan.io/address/0x8f076006336b23773f192b499adb2d5ac0d787e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x07382eab8c0ca1aed1e5c6627d376e35bcc3a83a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Add a replacement signer with setWhitelistSigner before the listed signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  file: contracts/AltairaGuildMembership.sol
  has: address signer = ECDSA.recover(hash, signature);
  says: the signature is recovered with ECDSA and no other scheme is tried
  line: 218
  for:
  - evidence-1
  - what
- id: lookup
  source: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  file: contracts/AltairaGuildMembership.sol
  has: bool userIsWhitelisted = whitelistSigner[signer];
  says: the recovered address is looked up in the stored whitelistSigner map
  line: 219
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  file: contracts/AltairaGuildMembership.sol
  has: function setWhitelistSigner(address[] calldata accounts, bool enable)
  says: setWhitelistSigner sets or clears entries and is restricted to WHITELIST_ADMIN_ROLE
  lines:
  - 324
  - 326
  for:
  - action
  - evidence-2
  - justification
- id: role
  call: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x28f5a99355973cc89255b8c4ac88405f27c78ded7608b040ee77a8bdf44d15e2'
  - '0xeca7ca7cacecd2a813678e24de44df8d56755d9c'
  is: true
  says: 0xeca7…5d9c holds WHITELIST_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  fn: whitelistSigner(address)(bool)
  args:
  - '0xeca7ca7cacecd2a813678e24de44df8d56755d9c'
  is: true
  says: 0xeca7…5d9c is a listed signer
  for:
  - evidence-2
- id: open0
  call: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  fn: mintingEnabled(uint8)(bool)
  args:
  - 0
  is: true
  says: kingdom 0 is open to everyone
  for:
  - what
- id: open1
  call: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  fn: mintingEnabled(uint8)(bool)
  args:
  - 1
  is: true
  says: kingdom 1 is open to everyone
  for:
  - what
- id: closed2
  call: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  fn: whitelistMintingEnabled(uint8)(bool)
  args:
  - 2
  is: false
  says: kingdom 2 is closed to whitelist mints
  for:
  - what
- id: closed3
  call: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  fn: whitelistMintingEnabled(uint8)(bool)
  args:
  - 3
  is: false
  says: kingdom 3 is closed to whitelist mints
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: code
  code: '0xeca7ca7cacecd2a813678e24de44df8d56755d9c'
  is: empty
  says: 0xeca7…5d9c has no code
  for:
  - notes
- id: open2
  call: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  fn: mintingEnabled(uint8)(bool)
  args:
  - 2
  is: false
  says: kingdom 2 is closed to open sale
  for:
  - what
- id: open3
  call: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  fn: mintingEnabled(uint8)(bool)
  args:
  - 3
  is: false
  says: kingdom 3 is closed to open sale
  for:
  - what
- id: defadmin
  call: '0x8f076006336b23773f192b499adb2d5ac0d787e5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xeca7ca7cacecd2a813678e24de44df8d56755d9c'
  is: true
  says: 0xeca7…5d9c holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: nonce
  nonce: '0xeca7ca7cacecd2a813678e24de44df8d56755d9c'
  is: 10
  says: 0xeca7…5d9c has sent 10 transactions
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
- who: r-8f076006, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Altaira whitelist signers must rotate keys before moving to real code. Whitelist mints accept a signature
    that ECDSA recovers to a signer address in a stored list. A signer whose account takes real code stops counting;
    an EIP-7702 delegation still works. Today two kingdoms are open to anyone without a signature and two are closed.
    Add a replacement signer with setWhitelistSigner before the listed signer''s account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

Whitelist mints accept a signature that ECDSA recovers to a signer address in a stored list. A signer whose account takes real code stops counting; an EIP-7702 delegation still works. Today two kingdoms are open to anyone without a signature and two are closed.

## Evidence

- [purchaseSignedWhitelist](https://etherscan.io/address/0x8f076006336b23773f192b499adb2d5ac0d787e5#code) recovers the signature with ECDSA and looks the result up in whitelistSigner.
- setWhitelistSigner replaces signers; [0xeca7…5d9c](https://etherscan.io/address/0xeca7ca7cacecd2a813678e24de44df8d56755d9c) holds that role and is a listed signer.

## Reviewer notes

### Mechanism

purchaseSignedWhitelist (lines 210-222) requires whitelistMintingEnabled[kingdom], hashes (contract, selector, destination), recovers the signer with ECDSA.recover and requires whitelistSigner[signer]; there is no ERC-1271 branch. setWhitelistSigner (lines 324-332) sets or clears entries and needs WHITELIST_ADMIN_ROLE. At the block 0xeca7…5d9c, an account with no code and 10 transactions, holds that role and DEFAULT_ADMIN_ROLE and is a listed signer. purchase (lines 196-208) needs no signature when mintingEnabled[kingdom] is true (kingdoms 0 and 1); kingdoms 2 and 3 have both flags false. The contract holds 0 ETH. The scaffold's admin 0x0738…3a83a is the Ownable owner and holds MINTER and BENEFICIARY, not the whitelist role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: none, the recovered address is looked up directly (lines 216-220).
- Ruled out: Direct path: purchase needs no signature for kingdoms 0 and 1 today; for a closed kingdom both paths need a flag the admin role can set (setMinting).
- Ruled out: Rotation setter live: its role holder is an account without real code (checks code, nonce).
- Ruled out: Other listed signers cannot be enumerated without event logs; only the one above is shown.
- Ruled out: The only call in the 90 days before the block was a token transfer (selector 0x42842e0e), not a signed mint.
- Ruled out: Rated issues: no fixed gas amount (ECDSA.recover is a library call), no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
