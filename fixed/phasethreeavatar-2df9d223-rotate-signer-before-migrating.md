---
id: phasethreeavatar-2df9d223-rotate-signer-before-migrating
format: 2
title: Avatar soulbound mint needs a new signer before the owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  name: PhaseThreeAvatar
  code: verified
  code_url: https://etherscan.io/address/0x2df9d22362fe45fa2d177a8784297e30329872d9#code
  copies: 4
  family: 4e826e12ecb74679aadc4f4b07a3fe17
  upgradeable: 'no'
  admin: '0xb0845bb7a08aaf2c04d7f3ba5544f27eabea383d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a separate signer key with setSigner before the owner's account moves to real code, if the soulbound
  mint reopens.
evidence_level: source
checks:
- id: recover
  source: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  file: contracts/PhaseThreeAvatar.sol
  line: 204
  has: bool verified = signer == ECDSA.recover(hash, _signature);
  says: the mint signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  file: contracts/PhaseThreeAvatar.sol
  line: 205
  has: if (!verified) revert InvalidSignature();
  says: a signature that does not recover the signer reverts the mint
  for:
  - evidence-1
- id: setsigner
  source: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  file: contracts/PhaseThreeAvatar.sol
  lines:
  - 297
  - 302
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
- id: reopen
  source: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  file: contracts/PhaseThreeAvatar.sol
  lines:
  - 319
  - 333
  has: function setSoulboundEndMintTime(uint256 _mintEndTime) external onlyOwner {
  says: the owner can move the soulbound mint window
  for:
  - action
  - what
- id: signer
  call: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  fn: signer()(address)
  is: '0xb0845bb7a08aaf2c04d7f3ba5544f27eabea383d'
  says: the stored signer at the block
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  fn: owner()(address)
  is: '0xb0845bb7a08aaf2c04d7f3ba5544f27eabea383d'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xb0845bb7a08aaf2c04d7f3ba5544f27eabea383d'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - evidence-2
  - what
- id: ownerlive
  nonce: '0xb0845bb7a08aaf2c04d7f3ba5544f27eabea383d'
  is: 48
  says: the owner account has sent 48 transactions, so it is a live key
  for:
  - what
- id: endtime
  call: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  fn: soulboundEndMintTime()(uint256)
  is: 1759679999
  says: the soulbound mint window ended at 1759679999 (2025-10-05)
  for:
  - what
- id: attempt
  call: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  data: '0x103c1d92000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xb7d09497'
  says: a soulbound mint at the block reverts with InvalidTimestamp, before the signature is checked
  for:
  - what
- id: supply
  call: '0x2df9d22362fe45fa2d177a8784297e30329872d9'
  fn: totalSupply()(uint256)
  is: 0
  says: no avatar has been minted
  for:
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
- who: r-2df9d223, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: PhaseThreeAvatar soulbound mint checks one stored signer (the owner);
    owner can setSigner. Dormant window. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "4ae83ce8644ba3f059890453b2dedce22a93fe8adcbdea13859d12b7d6bcd010"
related: []
---

## What happens

Soulbound holders mint an avatar with an ECDSA signature from the stored signer, which is the owner's address. That mint window ended and no avatar was minted, but the owner can reopen it. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [mintBySoulboundHolder](https://etherscan.io/address/0x2df9d22362fe45fa2d177a8784297e30329872d9#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0x2df9d22362fe45fa2d177a8784297e30329872d9#code) lets the owner replace the signer; the owner is an account without code.

## Reviewer notes

### Mechanism

mintBySoulboundHolder (lines 195-214) checks msg.value against mintPrice, the supply cap and the soulbound window (soulboundStartMintTime to soulboundEndMintTime), then recovers an eth-signed hash of (msg.sender, tokenId) with OpenZeppelin ECDSA.recover and reverts with InvalidSignature unless it equals the stored signer. The function has no pause modifier. setSigner (lines 297-302, onlyOwner) replaces the signer; setSoulboundStartMintTime and setSoulboundEndMintTime (lines 319-333, onlyOwner) move the window. At the block the signer, owner, mintRole and treasury are all 0xb0845bb7a08aaf2c04d7f3ba5544f27eabea383d, an account without code with nonce 48; the soulbound window ended at 1759679999 (2025-10-05) and a call at the block reverts with InvalidTimestamp; totalSupply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the check is a plain comparison with ECDSA.recover (line 204), with no other branch.
- Ruled out: a closed path: the window has ended, but the owner, a live account without code (nonce 48), can set new times with the onlyOwner setters (lines 319-333).
- Ruled out: a rated issue: the signer's signature is checked in the same call that mints, and no other party holds it and acted on it earlier; the recovery uses OpenZeppelin ECDSA through a plain staticcall, not a fixed gas amount.
- Ruled out: a direct path for holders: none; the mintRole (the same address) can mint giveaway tokens without a signature (mintGiveawayTokens, line 248), which does not record the soulbound link.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
