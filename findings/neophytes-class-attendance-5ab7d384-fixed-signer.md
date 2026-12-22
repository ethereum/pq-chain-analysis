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
action: Deploy a replacement contract with a new signer before the signer's account takes real code; holders can
  release staked Neophytes now.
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
related: []
---

## What happens

Neophyte owners stake NFTs only with a voucher recovering to a signer fixed in code. Holders lose the stake path and the signer does not lose; holders send the call, so the signer cannot vouch first, and a signer with real code is refused. 149 Neophytes are staked; ReleaseNeo returns them.

## Evidence

- [SendtoClass](https://etherscan.io/address/0x5ab7d384a3fb40a5d2b6231d973456894890c125#code) accepts a voucher only when its ECDSA recovery equals the stored signer, and requires the caller to own the Neophytes.
- [ReleaseNeo](https://etherscan.io/address/0x5ab7d384a3fb40a5d2b6231d973456894890c125#code) returns staked Neophytes by a direct call with no voucher; the contract is not paused and holds 149 staked Neophytes.
- [The signer](https://etherscan.io/address/0x1479d797b8431d0d47f2e7a18d589dd67a4b7dc4) is written in the contract's source with no setter, and has no code or transactions at this block.

## Reviewer notes

### Mechanism

SendtoClass (lines 1739-1766) requires !paused, the caller approved for all its Neophytes and owning tokenIds, then requires check(id, signature) == Verify (line 1745) and voucherIds[id] == 0. check (lines 1799-1801) calls _verify (lines 1803-1806), which recovers the signer with ECDSA.recover over the EIP-712 digest of id (_hash, lines 1808-1813). Verify is the private variable declared at line 1377 as 0x1479d797B8431d0D47F2e7A18d589dD67a4b7dc4 (storage slot 12 at the block); no function writes it, and the contract has no proxy or upgrade path. On a match the voucher id is consumed and each Neophyte is transferred from msg.sender into the contract and recorded to msg.sender in tokenIdOwners (lines 1760-1762). Under EIP-8151, ecrecover returns nothing when the recovered account has real code, so ECDSA.recover reverts and SendtoClass fails for a signer with real code; an EIP-7702 delegation still recovers. Holders lose the stake path and the signer does not lose. Because the holder must send SendtoClass (lines 1741-1743), the signer's account is not the caller and its code cannot run first to vouch for the holder's voucher. ReleaseNeo (lines 1768-1787) transfers a holder's staked Neophytes back to msg.sender with no signature. The path is live at the block: not paused, 149 Neophytes staked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the only signature check is ECDSA.recover (line 1805); the source has no ERC-1271 call.
- Ruled out: a setter or upgrade for Verify: the verified source names Verify only at its declaration (line 1377) and in the comparison (line 1745); the header facts show no proxy and upgradeable no.
- Ruled out: verifySignature (lines 1815-1821) is a public pure helper comparing ecrecover with a caller-supplied expectedAddress; SendtoClass does not call it.
- Ruled out: a holder path around the voucher: nft_entry is called only in SendtoClass; ReleaseNeo only withdraws staked Neophytes, and owner functions (togglePause, withdraw_runes, exit_safe, the setters) do not stake.
- Ruled out: a sender other than the holder: lines 1741-1743 require msg.sender to own the Neophytes and approve this contract, and line 1762 moves msg.sender's Neophytes in, so the signer cannot send the checking call for a holder's tokens.
- Ruled out: dormancy: not paused at the block (slot 2 low byte 0) and 149 Neophytes staked (nft.balanceOf and Total_Neo_In_Class both 149).
- Ruled out: a signer with code today: the signer account has no code and nonce 0 at the block, so the key is presumed live.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: unfixed no-vouch -> third-party (PQ-17 rulings #3442, #3437; #4368).
