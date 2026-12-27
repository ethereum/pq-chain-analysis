---
id: cc0monpoap1155-cb599788-rotate-signer-before-migrating
format: 2
title: CC0Mon badge voucher signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop if the voucher signer moves to real code; the factory's admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  name: CC0MonPOAP1155
  code: verified
  code_url: https://etherscan.io/address/0xcb599788a43d5d70554f39f01a1d2d096e630a2e#code
  copies: 2
  family: 81eb49aa51169081cec0d4bd0207c61b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the voucher signer through the factory's setVoucherSigner before moving that signer's account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  file: contracts/CC0MonPOAP1155.sol
  lines:
  - 154
  - 156
  has: address signer = digest.recover(signature);
  says: mintBadge recovers the voucher signer with ECDSA and reverts unless it is the stored voucherSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  file: contracts/CC0MonPOAP1155.sol
  lines:
  - 160
  - 166
  has: _mint(msg.sender, eventId, 1, "");
  says: after the voucher and a CC0Mon holding check, the badge is minted to the caller
  for:
  - what
  - whose
- id: signer-set
  call: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  fn: voucherSigner()(address)
  is: '0x16bed9c0aea5edc861f50a060c69d8df3e5efe88'
  says: one voucher signer is stored at the block
  for:
  - what
- id: signer-eoa
  code: '0x16bed9c0aea5edc861f50a060c69d8df3e5efe88'
  is: empty
  says: the voucher signer has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x16bed9c0aea5edc861f50a060c69d8df3e5efe88'
  is: 0
  says: the voucher signer has never sent a transaction; it only signs vouchers
  for:
  - notes
- id: setter
  source: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  file: contracts/CC0MonPOAP1155.sol
  lines:
  - 187
  - 193
  has: function setVoucherSigner(address newSigner) external onlyFactory {
  says: setVoucherSigner replaces the stored signer, callable by the factory
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-factory
  source: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  file: contracts/CC0MonPOAP1155.sol
  lines:
  - 63
  - 66
  has: if (msg.sender != factory) {
  says: onlyFactory admits only the factory
  for:
  - evidence-2
- id: factory
  call: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  fn: factory()(address)
  is: '0x0f9d03113d50a645d3ee8fd69f67d7fd12ddeb4e'
  says: the factory is 0x0f9d…eb4e
  for:
  - evidence-2
- id: factory-code
  code: '0x0f9d03113d50a645d3ee8fd69f67d7fd12ddeb4e'
  is: contract
  says: the factory is a contract
  for:
  - notes
- id: factory-calls
  bytecode: '0x0f9d03113d50a645d3ee8fd69f67d7fd12ddeb4e'
  has: 7f000000000000000000000000cb599788a43d5d70554f39f01a1d2d096e630a2e169063af6e40d0
  says: the factory encodes a call of setVoucherSigner(address) to this contract
  for:
  - action
  - justification
  - what
- id: factory-gate
  call: '0x0f9d03113d50a645d3ee8fd69f67d7fd12ddeb4e'
  fn: setVoucherSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  says: the factory's setVoucherSigner reverts AccessControlUnauthorizedAccount for an account without DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: backend
  source: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  file: contracts/CC0MonPOAP1155.sol
  line: 159
  has: alongside backend voucher
  says: the code calls the voucher the team's backend voucher
  for:
  - action
- id: not-paused
  call: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: admin-not-signer
  call: '0x0f9d03113d50a645d3ee8fd69f67d7fd12ddeb4e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x16bed9c0aea5edc861f50a060c69d8df3e5efe88'
  is: false
  says: the voucher signer does not hold the factory's DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: next-event
  call: '0x0f9d03113d50a645d3ee8fd69f67d7fd12ddeb4e'
  fn: nextEventId()(uint256)
  is: 1
  says: the factory's event counter is still 1
  for:
  - what
- id: no-event-0
  call: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  fn: uri(uint256)(string)
  args:
  - 0
  is: ''
  says: event 0 is not initialized
  for:
  - what
- id: no-event-1
  call: '0xcb599788a43d5d70554f39f01a1d2d096e630a2e'
  fn: uri(uint256)(string)
  args:
  - 1
  is: ''
  says: event 1 is not initialized
  for:
  - what
- id: admin
  call: '0x0f9d03113d50a645d3ee8fd69f67d7fd12ddeb4e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfcb85d4139123b1ec6746d1c487a2201045b9f72'
  is: true
  says: 0xfcb8…9f72 holds the factory's DEFAULT_ADMIN_ROLE
  for:
  - what
- id: admin-code
  code: '0xfcb85d4139123b1ec6746d1c487a2201045b9f72'
  is: empty
  says: that admin has no code at the block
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
- who: r-cb599788, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity/dormancy: no event appears set up (factory nextEventId() is 1, events 0 and 1 have no
    URI), so no badge can be minted today; the card should state that the contract looks dormant and that the factory
    admin could open events (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter: no event is set up, so nothing can be minted today; text says so now, and the factory admin
    is named with checks'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintBadge requires the voucher's recovered signer; only the factory sets it, its admin holds the role; no event exists, so nothing mints today."
  claims: "438524115d48ebeb6bde03447fc199db63a5160570b34aee20b084fa73cb918e"
related: []
---

## What happens

This contract mints CC0Mon event badges to holders with a voucher signed by one stored signer key. If that key's account moves to real code, every voucher fails; an EIP-7702 delegation keeps working. The factory's admin can set a new key. No event is set up, so nothing can be minted today.

## Evidence

- [mintBadge](https://etherscan.io/address/0xcb599788a43d5d70554f39f01a1d2d096e630a2e#code) recovers the voucher's signer and reverts unless it equals the stored voucherSigner.
- [setVoucherSigner](https://etherscan.io/address/0xcb599788a43d5d70554f39f01a1d2d096e630a2e#code) replaces the signer and accepts calls only from the factory.

## Reviewer notes

### Mechanism

mintBadge (lines 118-169) builds the EIP-712 digest of MintVoucher(eventId, minter, deadline), recovers it with ECDSA.recover and reverts with InvalidVoucher unless the result equals voucherSigner (lines 152-157); it then requires a CC0Mon NFT balance and mints one badge to the caller. voucherSigner is set in the constructor and by setVoucherSigner (lines 187-196), gated by onlyFactory (lines 63-68). The factory at 0x0f9d03113d50a645d3ee8fd69f67d7fd12ddeb4e has its own setVoucherSigner, which reverts AccessControlUnauthorizedAccount for an account without DEFAULT_ADMIN_ROLE and encodes a call of setVoucherSigner to this address (bytecode at 0x90e-0x950). The stored signer 0x16bed9c0aea5edc861f50a060c69d8df3e5efe88 has no code and has never sent a transaction; the comment at line 159 calls it the backend voucher.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mintBadge has none (lines 152-157).
- Ruled out: a direct mint without a voucher: the only _mint call is in mintBadge (line 166).
- Ruled out: a global pause: paused() reads false at the block.
- Ruled out: a rated issue: a voucher is a free claim the minter has not yet acted on, and no fixed gas amount is given to the recovery (OpenZeppelin ECDSA uses ecrecover with all gas).
- Ruled out: the stored signer is not the factory's DEFAULT_ADMIN_ROLE holder (hasRole reads false).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
