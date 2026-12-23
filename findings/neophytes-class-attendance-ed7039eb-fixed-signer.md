---
id: neophytes-class-attendance-ed7039eb-fixed-signer
format: 2
title: Neophyte staking stops if the voucher key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Staking works while the voucher key has no real code; the contract cannot take another key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed7039eba376fada54b1076677d321e52d894fb0'
  name: Neophytes_Class_Attendance
  code: verified
  code_url: https://etherscan.io/address/0xed7039eba376fada54b1076677d321e52d894fb0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6af9b8d37f96449a477f6fe565f48e0a939d06b2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the voucher key''s account free of real code: this contract cannot take another key.'
evidence_level: source
checks:
- id: src-decl
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1379
  has: address private Verify = 0x1479d797B8431d0D47F2e7A18d589dD67a4b7dc4;
  says: the key is a private variable, set to 0x1479… where it is declared
  for:
  - evidence-1
  - justification
  - what
- id: src-compare
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1752
  has: require(check(id,signature) == Verify, "Sorry Something is wrong with the encryption.");
  says: a stake passes only when the recovered signer equals the key
  for:
  - evidence-1
  - what
- id: src-sendto
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1746
  has: function SendtoClass(uint256[] memory tokenIds, uint[] memory tms, uint256 id, bytes memory signature)
  says: the stake is an external function that takes the voucher signature from its caller
  for:
  - notes
- id: src-approve
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1748
  has: require(IERC721(nft).isApprovedForAll(msg.sender, address(this)) , "Approve Neophytes First");
  says: the stake calls the token contract to check approval
  for:
  - what
- id: src-transfer
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1772
  has: nft.transferFrom(msg.sender,address(this),tokenId);
  says: the stake moves the Neophyte into the contract by a call to the token contract
  for:
  - what
- id: src-pause
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1747
  has: require(!paused,"Contract is paused");
  says: the stake stops while the contract is paused
  for:
  - notes
- id: src-toggle
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1813
  has: paused = !paused;
  says: the owner can pause and unpause the stake
  for:
  - notes
- id: src-ecrecover
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1209
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, with no gas amount of its own
  for:
  - what
- id: src-zero
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1211
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature
  for:
  - what
- id: src-throw
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1144
  has: _throwError(error);
  says: the recovery reverts on an invalid signature
  for:
  - what
- id: src-verify
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1838
  has: return ECDSA.recover(digest, signature);
  says: the check is plain ECDSA recovery, with no contract-signature branch
  for:
  - notes
- id: src-release
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1778
  has: function ReleaseNeo(uint256[] memory tokenIds) updateReward(msg.sender) external nonReentrant{
  says: the release takes no signature
  for:
  - what
- id: src-verifysig
  source: '0xed7039eba376fada54b1076677d321e52d894fb0'
  file: Neophytes_Class_Attendance.sol
  line: 1848
  has: function verifySignature(bytes memory signature, bytes memory message, address expectedAddress) public pure
    returns (bool) {
  says: a separate pure signature check that no stake calls
  for:
  - notes
- id: slot-key
  storage: '0xed7039eba376fada54b1076677d321e52d894fb0'
  slot: 16
  is: '0x0000000000000000000000001479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  says: the stored key at the block is 0x1479…
  for:
  - what
- id: paused
  storage: '0xed7039eba376fada54b1076677d321e52d894fb0'
  slot: 2
  is: '0x0000000000000000000000285306c85cae4fa9fd2717f4f35886bef019351800'
  says: the paused flag, the lowest byte of slot 2, is 0 at the block
  for:
  - notes
- id: nft-addr
  call: '0xed7039eba376fada54b1076677d321e52d894fb0'
  fn: nft()(address)
  is: '0xB51288949949cad824B958BC34946B77A245B7aE'
  says: the stake uses the Neophyte token contract at the block
  for:
  - notes
- id: nft-code
  code: '0xb51288949949cad824b958bc34946b77a245b7ae'
  is: contract
  says: the Neophyte token contract has code at the block
  for:
  - notes
- id: staked
  call: '0xed7039eba376fada54b1076677d321e52d894fb0'
  fn: Total_Neo_In_Class()(uint256)
  is: 534
  says: 534 Neophytes are staked at the block
  for:
  - what
- id: key-code
  code: '0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  is: empty
  says: the key's account has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key-nonce
  nonce: '0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  is: 0
  says: the key's account has sent no transaction at the block
  for:
  - evidence-2
- id: no-set-1
  selector: '0xed7039eba376fada54b1076677d321e52d894fb0'
  fn: setVerify(address)
  absent: true
  says: the code has no setVerify(address)
  for:
  - action
  - justification
  - what
- id: no-set-2
  selector: '0xed7039eba376fada54b1076677d321e52d894fb0'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-1
  selector: '0xed7039eba376fada54b1076677d321e52d894fb0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-2
  selector: '0xed7039eba376fada54b1076677d321e52d894fb0'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall(address,bytes)
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed7039eb, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''now'' claims the present, but the 534 count and the release state are read only at
    block 26,438,999 (2026-11-18). Say ''at 2026-11-18'' instead.; evidence-2: ''no transaction'' and ''today''
    outrun the checks: the key''s account has no code and nonce 0 at 2026-11-18, which shows it sent no transaction,
    not that none reached it. Say ''at 2026-11-18: no code, and it has sent no transaction''. (the card was edited
    after this answer)'
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Neophytes_Class_Attendance (verified, not a proxy): SendtoClass is public and requires an ECDSA voucher
    recovering to Verify, a private key set at declaration to 0x1479... (no setter, no upgrade, no ERC-1271); passing
    stakes the Neophyte and the user sends the transaction. Users submit the key''s vouchers and cannot make it
    vouch, so unfixed: third-party, whose users, impact liveness. Path open at block: not paused, 534 staked, key
    account no code nonce 0; ReleaseNeo checks no signature. Refuter objected only that what-3 and evidence-2 said
    ''now''/''today'' beyond the block-pinned reads; reader changed them to state the 2026-11-18 block state, corrected
    draft accepted.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: SendtoClass requires an ECDSA voucher recovering to the fixed Verify key at the block; stakers submit it and cannot make the key vouch."
  claims: "7134e594d1563dc37effc538d841312f4ff3b8705f9da2cbd90438707cd7619b"
related: []
---

## What happens

Staking needs a voucher from one key set at deployment, never replaced. If that account takes real code, every stake reverts; stakers call nothing on it to vouch. Releasing a staked Neophyte checks no signature, so at 2026-11-18 the key cannot block the 534 staked.

## Evidence

- [The contract's code page](https://etherscan.io/address/0xed7039eba376fada54b1076677d321e52d894fb0#code): the key is set at line 1379 and checked at line 1752 of the verified source.
- [The key's account](https://etherscan.io/address/0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4): at 2026-11-18 it has no code and has sent no transaction, so its signatures recover.

## Reviewer notes

### Mechanism

SendtoClass (lines 1746-1776) requires the contract not paused (1747) and the token contract to approve it (1748), then requires check(id, signature) to equal Verify (1752) and the voucher id to be unused (1753). check calls _verify, which calls ECDSA.recover (1836-1838). The recovery calls the ecrecover builtin with no gas amount of its own (1209); a zero result reverts (1211, then 1144). Verify is a storage variable set by its declaration (1379, storage slot 16, read at the block). The name Verify appears only there and in the check (1752). No function writes it: the owner's functions (1599-1617, 1806-1814) do not, and setVerify, setSigner, upgradeTo and upgradeToAndCall are absent from the deployed code. The contract is not a proxy. The stake sends the user's transaction; its only external calls go to the token contract (1748, 1772), so the key's code never runs and cannot vouch. The users who submit the key's vouchers lose the stake, and the key does not lose: unfixed, third-party. ReleaseNeo (1778-1805) checks no signature. The stake path is open at the block: not paused (slot 2 low byte 0), the token contract has code, and 534 Neophytes are staked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Vouch (amended text): the stake makes no call to the key (lines 1748 and 1772 are the only external calls), so no code of the key runs first. Warming the key does not help: the recovery is not fixed-gas (line 1209), and a key with code returns no address unless it vouches.
- Ruled out: Setters and upgrades: no function writes Verify; setVerify, setSigner, upgradeTo and upgradeToAndCall are absent from the deployed code (selector checks); the contract is not upgradeable.
- Ruled out: Owner: owner() is 0x6af9b8d37f96449a477f6fe565f48e0a939d06b2 at the block (tool read); the owner's functions (lines 1599-1617 and 1806-1814) do not write the key, and ownership transfer does not touch it.
- Ruled out: Pause: paused is 0 at the block; the owner can pause the path (togglePause, line 1813), so it is open now and can be closed, not closed for good.
- Ruled out: Voucher: each voucher id is used once (lines 1753-1754), and the signature is checked in the same call that stakes, so it is not a signature another party relied on earlier (not the voucher-recheck pattern).
- Ruled out: verifySignature (lines 1848-1854) is a public pure ecrecover check that no function of this contract calls; it gates no value.
- Ruled out: Key's account: no code and nonce 0 at the block, so its signatures recover today (checks key-code and key-nonce).
- Ruled out: Release: ReleaseNeo checks no signature, so the key cannot hold back the staked Neophytes.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
