---
id: rooms-renting-2ae57159-fixed-signer
format: 2
title: Room holders cannot lock new rooms if the fixed voucher key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the voucher key's account takes real code; no function replaces the key and users cannot
  vouch for it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  name: Rooms_Renting
  code: verified
  code_url: https://etherscan.io/address/0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6af9b8d37f96449a477f6fe565f48e0a939d06b2'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a renting contract whose key can be replaced before the voucher key's account takes real code.
evidence_level: source
checks:
- id: key
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  line: 1378
  has: address private Verify = 0x1479d797B8431d0D47F2e7A18d589dD67a4b7dc4;
  says: the voucher key is written in the code at its declaration
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keyslot
  storage: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  slot: 15
  is: '0x0000000000000000000000001479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  says: the stored voucher key at the block is the one in the source
  for:
  - evidence-2
- id: caller
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  line: 1744
  has: updateReward(msg.sender) external nonReentrant {
  says: Rentrooms is external with no operator gate and acts for its caller, the room holder
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  line: 1751
  has: require(check(id,signature) == Verify,
  says: Rentrooms reverts unless the recovered signer is the voucher key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  lines:
  - 1828
  - 1835
  has: return ECDSA.recover(digest, signature);
  says: check recovers the voucher's signer with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  lines:
  - 1209
  - 1212
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty answer of ecrecover is an error, which recover turns into a revert
  for:
  - evidence-1
  - what
- id: lock
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  lines:
  - 1767
  - 1771
  has: nft.transferFrom(msg.sender,address(this),tokenId);
  says: Rentrooms records the caller as the room's owner and takes the room NFT
  for:
  - what
  - whose
- id: release
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  lines:
  - 1777
  - 1800
  has: function Releaserooms(uint256[] memory tokenIds) updateReward(msg.sender) external nonReentrant{
  says: Releaserooms returns rooms to the user who locked them and takes no signature
  for:
  - what
- id: claim
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  lines:
  - 1663
  - 1673
  has: rewardToken.transfer(address(msg.sender), reward);
  says: claimRewards pays the reward token to the caller and takes no signature
  for:
  - what
- id: setters
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  lines:
  - 1612
  - 1620
  has: function setNeophytesLockingAddress(address val) public onlyOwner{
  says: the owner's address setters change the reward token, the room collection and the Neophyte locking contract,
    not the voucher key
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  file: Rooms_Renting.sol
  lines:
  - 1623
  - 1625
  has: rewardToken.transfer(_to, amount_in_wei);
  says: the owner can withdraw the reward tokens
  for:
  - whose
- id: unpaused
  storage: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  slot: 2
  is: '0x0000000000000000000000285306c85cae4fa9fd2717f4f35886bef019351800'
  says: the lowest byte, the paused flag, is zero; the rest is the reward token's address
  for:
  - evidence-3
  - what
- id: locked
  call: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  fn: totalroomsLocked()(uint256)
  is: 479
  says: the contract counts 479 locked rooms
  for:
  - evidence-3
- id: rooms
  call: '0xd7072720ad0241fc5aea4d9004459d4d87e6f266'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  is: 479
  says: the contract holds 479 room NFTs
  for:
  - evidence-3
  - whose
- id: roomname
  call: '0xd7072720ad0241fc5aea4d9004459d4d87e6f266'
  fn: name()(string)
  is: The Sanctum-Dorm Rooms
  says: the locked collection is The Sanctum-Dorm Rooms
  for:
  - what
  - whose
- id: nft
  call: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  fn: nft()(address)
  is: '0xd7072720ad0241fc5aea4d9004459d4d87e6f266'
  says: the room collection the contract uses
  for:
  - what
- id: runesname
  call: '0x285306c85cae4fa9fd2717f4f35886bef0193518'
  fn: name()(string)
  is: runes
  says: the reward token is runes
  for:
  - what
- id: runes
  call: '0x285306c85cae4fa9fd2717f4f35886bef0193518'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  is: 11796655000000000000000
  says: the contract holds 11,796.655 runes
  for:
  - whose
- id: keycode
  code: '0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  is: empty
  says: the voucher key's account has no code at the block
  for:
  - evidence-2
- id: live
  call: '0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c'
  from: '0x1624af898c5ca2bbdff3bc145d860ddbfa845da0'
  fn: Rentrooms(uint256[],uint256[],uint256,bytes)()
  args:
  - - 1990
  - - 1700000000
  - 999999999
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b'
  reverts_with: Sorry Something is wrong with the encryption.
  says: a room holder's call passes every earlier guard and stops only at the voucher key comparison
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ae57159, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Rooms_Renting: locking rooms needs a voucher of a key fixed in the code, and holders submit
    it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Locking is open; releasing
    rooms needs no voucher. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Rooms_Renting: locking rooms needs a voucher of a key fixed in the code, and holders submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-part"
  claims: "1254268225bf7102ed9d8968bce1fab192f8fc227d4ecc6e7223b7cd7f99046b"
related: []
---

## What happens

Users lock Sanctum room NFTs here to earn runes, with a voucher signed by one key fixed in the code. If that key's account takes real code, its vouchers fail and no new room can be locked. Users send the call and cannot make the key vouch. Releasing rooms needs no voucher.

## Evidence

- [Rentrooms](https://etherscan.io/address/0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c#code), which users call, reverts unless the voucher's recovered signer equals the stored key.
- [The key](https://etherscan.io/address/0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4) is set where the contract declares it; the owner's setters change three other addresses. It has no code today.
- [The contract](https://etherscan.io/address/0x2ae57159fbf5de2e6012a8e4182cd2decaab5a8c) is not paused and holds 479 locked rooms. A test call by a room holder stops only at the voucher check.

## Reviewer notes

### Mechanism

Rentrooms (lines 1744-1775) recovers the signer of an EIP-712 digest with ECDSA.recover, through check, _verify and tryRecover (line 1209), and requires it to equal Verify (line 1751). Verify is a private state variable set inline at line 1378 and is written nowhere else in the source; slot 15 holds the same address at the block. The owner's functions set the reward token, the room collection and the Neophyte locking contract, set rates, withdraw reward tokens and toggle the pause; none sets Verify. The code is not upgradeable. An empty recovery makes ECDSA revert, so Rentrooms fails. Releaserooms and claimRewards check no signature, so locked rooms and earned runes do not depend on the key. The caller of Rentrooms is the room holder, who loses the use of the voucher and cannot run the key account's code to vouch for it. The path is open at the block: not paused, all three linked contracts set, rates loaded for 2,000 entries. Rentrooms also requires that the caller has approved the contract and has locked enough Neophytes in another contract. A read-only call from a holder who meets all of these, with a voucher signed by another key, reverts at the key comparison, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter or upgrade for the key: Verify appears only at its declaration (line 1378) and in the comparison (line 1751), and the contract is no proxy.
- Ruled out: an ERC-1271 path for a key with code: the recovery is plain ECDSA (lines 1828-1835).
- Ruled out: a way to lock a room without a voucher: only Rentrooms writes tokenIdOwners and the user's record.
- Ruled out: locked funds: Releaserooms (lines 1777-1800) returns rooms and claimRewards (lines 1663-1673) pays runes with no signature.
- Ruled out: verifySignature (line 1844): a pure helper that no function here calls and that moves nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
