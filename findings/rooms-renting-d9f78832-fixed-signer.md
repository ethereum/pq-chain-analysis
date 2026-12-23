---
id: rooms-renting-d9f78832-fixed-signer
format: 2
title: Room rentals stop if the fixed voucher key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the voucher key's account takes real code; renters cannot make it vouch, and nothing
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  name: Rooms_Renting
  code: verified
  code_url: https://etherscan.io/address/0xd9f788321e5080a7f53960576c98b264d6f847b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6af9b8d37f96449a477f6fe565f48e0a939d06b2'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the voucher key's account free of real code, or deploy a contract with a replaceable key before migrating
  it.
evidence_level: source
checks:
- id: verifykey
  source: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  file: Rooms_Renting.sol
  line: 1372
  has: address private Verify = 0x1479d797B8431d0D47F2e7A18d589dD67a4b7dc4;
  says: the voucher key is written into the code at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  file: Rooms_Renting.sol
  line: 1734
  has: require(check(id,signature) == Verify, "Sorry Something is wrong with the encryption.");
  says: Rentrooms requires the voucher's recovered signer to be the Verify key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  file: Rooms_Renting.sol
  line: 1791
  has: return ECDSA.recover(digest, signature);
  says: the voucher is recovered with ECDSA only
  for:
  - what
- id: ecrec
  source: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  file: Rooms_Renting.sol
  line: 1209
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: lock
  source: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  file: Rooms_Renting.sol
  line: 1751
  has: nft.transferFrom(msg.sender,address(this),tokenId);
  says: renting pulls the renter's rooms NFTs into the contract
  for:
  - whose
- id: release
  source: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  file: Rooms_Renting.sol
  lines:
  - 1755
  - 1759
  has: function Releaserooms(uint256[] memory tokenIds) external nonReentrant{
  says: Releaserooms returns a renter's locked rooms with no signature check
  for:
  - evidence-2
  - what
  - whose
- id: claim
  source: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  file: Rooms_Renting.sol
  lines:
  - 1647
  - 1653
  has: function claimRewards() external nonReentrant{
  says: claimRewards pays rewards with no signature check
  for:
  - what
- id: keyslot
  storage: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  slot: 11
  is: '0x0000000000000000000000001479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  says: the stored Verify key at the block is the one in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keycode
  code: '0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  is: empty
  says: the voucher key's account has no code at the block, so it signs today
  for:
  - what
- id: paused
  storage: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  slot: 2
  is: '0x0000000000000000000000285306c85cae4fa9fd2717f4f35886bef019351800'
  says: the paused flag (lowest byte) is false; the reward token is packed beside it
  for:
  - evidence-2
- id: nftaddr
  call: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  fn: nft()(address)
  is: '0xd7072720ad0241fc5aea4d9004459d4d87e6f266'
  says: the rooms NFT the contract locks
  for:
  - evidence-2
- id: rooms
  call: '0xd7072720ad0241fc5aea4d9004459d4d87e6f266'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  is: 121
  says: the contract holds 121 rooms NFTs at the block
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9f78832, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a migration notice must say what to do first; it should say e.g. ''Keep the
    voucher key''s account free of real code, or deploy a contract with a replaceable key before migrating it.''
    (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter disagreed only on the empty action; I took it: the action now says to keep the voucher key''s
    account free of real code or deploy a contract with a replaceable key first. The author''s question (who holds
    the key) does not bear on that action, so I dropped it and the card is confirmed. Corrected by reader-201; the
    refuter''s answer is in refute-before-edit.json'
- who: "reader-201"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verify is fixed at line 1372 with no writer, Rentrooms (line 1734) requires it and is sent by renters who lose; slot 11, empty key code and unpaused slot 2 settle a live path"
  claims: "a6d01c475549273c01f646ef4ab48b70fd7f70a1aa125d64a67c78202473b121"
related: []
---

## What happens

This contract lets holders lock rooms NFTs only with a voucher signed by one key written into its code. If that key's account takes real code, new rentals stop: renters cannot make it vouch. An EIP-7702 delegation keeps working. Releasing rooms and claiming rewards need no signature.

## Evidence

- [Rentrooms](https://etherscan.io/address/0xd9f788321e5080a7f53960576c98b264d6f847b7#code) requires the voucher's recovered signer to equal the key set at deployment.
- [Releaserooms](https://etherscan.io/address/0xd9f788321e5080a7f53960576c98b264d6f847b7#code) returns locked rooms without a signature; the contract holds 121 rooms and is not paused.

## Reviewer notes

### Mechanism

Rentrooms (lines 1727-1753) checks the pause flag, the caller's approval and its locked Neophytes, then requires check(id, signature) == Verify. check calls _verify (lines 1789-1792), which hashes the voucher id with EIP-712 and returns ECDSA.recover, which calls ecrecover (line 1209) and has no ERC-1271 path. Verify is a private storage variable (slot 11) set inline at line 1372 to 0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4; Verify appears only at lines 1372 and 1734, so no function writes it, and the contract is not a proxy. Passing marks the voucher used and pulls the caller's rooms NFTs into the contract. Releaserooms (lines 1755-1774) returns them to the renter and claimRewards (line 1647) pays rewards, both without a signature, while not paused; the owner can pause (togglePause), withdraw the reward token (withdraw_runes) and return rooms to their renters (exit_safe). At the block the key has no code and nonce 0, the contract is not paused (slot 2 low byte 0), and it holds 121 rooms and 1,998,555 x 10^18 base units of its reward token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the key: _verify only calls ECDSA.recover (line 1791), whose recover calls ecrecover (line 1209).
- Ruled out: a setter or upgrade for Verify: the name appears only at lines 1372 and 1734, and the code has no DELEGATECALL or upgrade selector (the tool's read).
- Ruled out: a signature rechecked after a party acted on it: Rentrooms takes no payment, and a renter who holds an unused voucher gives nothing for it; locked rooms leave by Releaserooms without a signature.
- Ruled out: a failure under the change by itself: ecrecover is called with all remaining gas, and verifySignature (line 1801) is a pure helper that no function calls.
- Ruled out: a closed path: the contract is not paused at the block (slot 2), and the key is set and has no code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
