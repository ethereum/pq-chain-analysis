---
id: neophytes-class-attendance-5ab7d384-fixed-signer
format: 2
title: Neophyte staking stops if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; holders send the call and cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  name: Neophytes_Class_Attendance
  code: verified
  code_url: https://etherscan.io/address/0x5ab7d384a3fb40a5d2b6231d973456894890c125#code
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
action: Deploy a replacement with a new signer before the signer's account takes real code; holders release rented
  rooms, then Neophytes.
evidence_level: source
checks:
- id: signer-decl
  source: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  file: Neophytes_Class_Attendance.sol
  line: 1377
  has: address private Verify = 0x1479d797B8431d0D47F2e7A18d589dD67a4b7dc4;
  says: the trusted signer address is set in the contract's declaration
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-store
  storage: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  slot: '0xc'
  is: '0x0000000000000000000000001479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  says: storage slot 12 holds signer 0x1479...7dc4 at this block
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: compare
  source: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  file: Neophytes_Class_Attendance.sol
  line: 1745
  has: require(check(id,signature) == Verify, "Sorry Something is wrong with the encryption.");
  says: SendtoClass accepts a voucher only when its recovered address equals the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  file: Neophytes_Class_Attendance.sol
  line: 1805
  has: return ECDSA.recover(digest, signature);
  says: the voucher is checked with ECDSA recovery only, with no contract-signature path
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  file: Neophytes_Class_Attendance.sol
  lines:
  - 1741
  - 1743
  has: require(check_ownership(msg.sender,tokenIds),"You are not owner of this Neophyte.");
  says: the caller must own the Neophytes and have approved this contract
  for:
  - evidence-1
  - justification
  - what
- id: stake
  source: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  file: Neophytes_Class_Attendance.sol
  lines:
  - 1760
  - 1762
  has: nft.transferFrom(msg.sender,address(this),tokenId);
  says: the caller's Neophytes move into the contract and are recorded to the caller
  for:
  - what
  - whose
- id: paused
  storage: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  slot: '0x2'
  is: '0x0000000000000000000000285306c85cae4fa9fd2717f4f35886bef019351800'
  says: slot 2 packs paused false (low byte 0) with the reward token; not paused
  for:
  - evidence-2
  - what
- id: staked
  call: '0xb51288949949cad824b958bc34946b77a245b7ae'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  is: '149'
  says: the contract holds 149 Neophytes at this block
  for:
  - action
  - evidence-2
  - what
  - whose
- id: total
  call: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  fn: Total_Neo_In_Class()(uint256)
  is: '149'
  says: the staked Neophyte count is 149 at this block
  for:
  - evidence-2
  - what
- id: release-sig
  source: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  file: Neophytes_Class_Attendance.sol
  line: 1768
  has: function ReleaseNeo(uint256[] memory tokenIds) external nonReentrant{
  says: ReleaseNeo takes only token ids and checks no voucher signature
  for:
  - action
  - evidence-2
  - what
- id: release-back
  source: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  file: Neophytes_Class_Attendance.sol
  lines:
  - 1782
  - 1786
  has: nft.transferFrom( address(this), msg.sender, tokenId );
  says: ReleaseNeo transfers the staked Neophyte from the contract back to the caller
  for:
  - action
  - evidence-2
  - what
  - whose
- id: signer-code
  code: '0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  is: empty
  says: the signer account has no code at this block
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4'
  is: 0
  says: the signer account has sent no transaction at this block
  for:
  - evidence-3
- id: rooms-first
  source: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  file: Neophytes_Class_Attendance.sol
  line: 1770
  has: require(numberTokensLocked(msg.sender)-tokenIds.length>=Rooms_renting_contract.numberTokensLocked(msg.sender),"Please
    release Rooms first");
  says: ReleaseNeo requires the caller to keep at least as many Neophytes staked as rooms it rents in the rooms contract
  for:
  - action
  - evidence-2
  - what
  - notes
- id: rooms-contract
  call: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  fn: Rooms_renting_contract()(address)
  is: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  says: the rooms contract ReleaseNeo reads is 0xd9f7...47b7
  for:
  - evidence-2
  - notes
- id: rooms-release-sig
  source: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  file: Rooms_Renting.sol
  line: 1755
  has: function Releaserooms(uint256[] memory tokenIds) external nonReentrant{
  says: Releaserooms in the rooms contract takes only room ids and checks no voucher signature
  for:
  - action
  - evidence-2
  - notes
- id: holder-staked
  call: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  fn: numberTokensLocked(address)(uint256)
  args:
  - '0xcdb9e5efa25b80a9c2aa800d538d91eeacbf1842'
  is: '1'
  says: holder 0xcdb9...1842 has one Neophyte staked at the block
  for:
  - notes
- id: holder-rooms
  call: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  fn: numberTokensLocked(address)(uint256)
  args:
  - '0xcdb9e5efa25b80a9c2aa800d538d91eeacbf1842'
  is: '1'
  says: the same holder rents one room in the rooms contract at the block
  for:
  - notes
- id: release-blocked
  call: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  data: '0x8d03c3b60000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000b2'
  from: '0xcdb9e5efa25b80a9c2aa800d538d91eeacbf1842'
  reverts_with: Please release Rooms first
  says: ReleaseNeo([178]) from a holder with one Neophyte staked and one room rented reverts until the room is released
  for:
  - action
  - evidence-2
  - what
  - notes
- id: rooms-release
  call: '0xd9f788321e5080a7f53960576c98b264d6f847b7'
  data: '0xed73be150000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000b2'
  from: '0xcdb9e5efa25b80a9c2aa800d538d91eeacbf1842'
  is: 0x
  says: that holder's Releaserooms([178]) succeeds at the block with no signature
  for:
  - action
  - evidence-2
  - notes
- id: release-after-rooms
  call: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  data: '0x8d03c3b60000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000b2'
  from: '0xcdb9e5efa25b80a9c2aa800d538d91eeacbf1842'
  override:
    '0xd9f788321e5080a7f53960576c98b264d6f847b7':
      stateDiff:
        '0x5e541e614aad3c811dc363d61355ab3a66cc1f83b0a8a2b84296cf249c17ff6c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with that holder's rented-room count in the rooms contract set to zero, the same ReleaseNeo succeeds
  for:
  - action
  - evidence-2
  - what
  - notes
- id: pause-setter
  source: '0x5ab7d384a3fb40a5d2b6231d973456894890c125'
  file: Neophytes_Class_Attendance.sol
  lines:
  - 1795
  - 1796
  has: function togglePause(bool value) public onlyOwner{
  says: the owner can pause and unpause the contract
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5ab7d384, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Neophytes_Class_Attendance: SendtoClass (Neophytes_Class_Attendance.sol 1739-1766) requires
    !paused, the caller to own and approve its Neophytes (1741-1743), and check(id,signature) == Verify (1745);
    _verify (1803-1806) recovers with ECDSA.recover (1805) over the EIP-712 digest of id. Verify is the private
    address 0x1479...7dc4 declared at line 1377 (storage slot 12), with no setter and no proxy or upgrade path.
    The holder must send SendtoClass, so the signer''s account cannot run first to vouch: PQ-17 INFORMATIONAL migration
    notice, impact liveness, unfixed no-vouch. At the block the contract is not paused and holds 149 staked Neophytes
    (Total_Neo_In_Class 149); the signer has no code and nonce 0; ReleaseNeo (1768-1787) returns a holder''s staked
    Neophytes by direct call with no voucher. Fix: deploy a replacement with a new signer before the signer''s account
    takes real code; holders can release now. Refuter r-5ab7d384 agreed with no objection; no correction.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SendtoClass recovers the fixed signer over the voucher and requires the holder to send it (no-vouch); Verify is fixed with no setter or upgrade; 149 Neophytes are staked; no other card covers it."
  claims: "8a4a5afb8ea3c74b068d0d98ba74d9dc61c22fa5094e6aaa462c2cd901d72dce"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Holders submit the voucher and lose the stake path; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "983696d395547989e4ace9529b4f7b5ddcefc546695572968d92d6c839e9c3f1"
- who: "skylenet:T-01a2a478-eca3-7557-93d3-9a619bfc3540, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SendtoClass needs a voucher recovering to the fixed Verify (lines 1377, 1745, 1805); ReleaseNeo needs rooms released first (line 1770), Releaserooms takes none; calls at the block show it"
  claims: "9bbcd0044bcef85ec0e14cbfd52434d71e32efddd0b5f9befb50e5c63ad58a0d"
related: []
---

## What happens

Neophyte owners stake NFTs only with a voucher recovering to a signer fixed in code. A signer with real code is refused: holders lose the stake path, the signer does not, and holders send the call, so it cannot vouch first. 149 Neophytes are staked; holders get them back after releasing rooms.

## Evidence

- [SendtoClass](https://etherscan.io/address/0x5ab7d384a3fb40a5d2b6231d973456894890c125#code) accepts a voucher only when its ECDSA recovery equals the stored signer, and requires the caller to own the Neophytes.
- [ReleaseNeo](https://etherscan.io/address/0x5ab7d384a3fb40a5d2b6231d973456894890c125#code) returns staked Neophytes with no voucher, once the holder rents no more rooms than it keeps staked; rooms are released with no voucher.
- [The signer](https://etherscan.io/address/0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4) is written in the contract's source with no setter, and has no code or transactions at this block.

## Reviewer notes

### Mechanism

SendtoClass (lines 1739-1766) requires !paused, the caller approved for all its Neophytes and owning tokenIds, then check(id, signature) == Verify (line 1745) and voucherIds[id] == 0. check (lines 1799-1801) calls _verify (lines 1803-1806), which recovers with ECDSA.recover over the EIP-712 digest of id. Verify is the private variable declared at line 1377 as 0x1479d797B8431d0D47F2e7A18d589dD67a4b7dc4 (slot 12); no function writes it, and there is no proxy or upgrade path. On a match each Neophyte moves from msg.sender into the contract and is recorded to msg.sender (lines 1760-1762). Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and SendtoClass fails; an EIP-7702 delegation still recovers. Holders lose the stake path, the signer does not; the holder sends SendtoClass, so the signer's code cannot run first to vouch. ReleaseNeo (lines 1768-1787) returns staked Neophytes with no signature, but line 1770 requires the caller's staked count minus those released to stay at or above its rooms rented in Rooms_renting_contract (0xd9f78832...47b7). Releaserooms there (line 1755) takes no signature, so a holder releases its rooms, then its Neophytes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the only signature check is ECDSA.recover (line 1805).
- Ruled out: a setter or upgrade for Verify: it appears only at its declaration (line 1377) and in the comparison (line 1745); no proxy, upgradeable no.
- Ruled out: verifySignature (lines 1815-1821) is a pure helper SendtoClass does not call.
- Ruled out: a holder path around the voucher: nft_entry is called only in SendtoClass; owner functions do not stake.
- Ruled out: a sender other than the holder: lines 1741-1743 and 1762 bind the caller's own Neophytes.
- Ruled out: dormancy: not paused (slot 2 low byte 0) and 149 Neophytes staked (nft.balanceOf and Total_Neo_In_Class).
- Ruled out: staked Neophytes locked: ReleaseNeo([178]) from 0xcdb9...1842 (one staked, one room) reverts "Please release Rooms first"; its Releaserooms([178]) succeeds; with its room count overridden to zero, ReleaseNeo succeeds.
- Ruled out: a signer with code today: no code and nonce 0, so the key is presumed live.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: unfixed no-vouch -> third-party (PQ-17 rulings #3442, #3437; #4368).
- 2026-12-23: action, What happens, Evidence 2 and notes say rooms are released first: ReleaseNeo line 1770 (second reading, #4897).
