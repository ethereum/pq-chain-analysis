---
id: feralfileexhibitionv3-1-22e130a4-signed-shortcut-lost
format: 2
title: Feral File token owners with real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner or trustee sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  name: FeralfileExhibitionV3_1
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0x22e130a4ef1effddafdf0b9825dc03d83747664e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell token owners whose accounts take real code to call transferFrom directly instead of signing transfers.
evidence_level: source
checks:
- id: gate
  source: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  file: FeralfileExhibitionV3_1.sol
  lines:
  - 704
  - 707
  has: require(trustees[msg.sender] || msg.sender == owner());
  says: the caller must be a trustee or the contract's owner
  for:
  - evidence-1
  - what
  - justification

- id: entry
  source: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  file: FeralfileExhibitionV3_1.sol
  lines:
  - 2443
  - 2450
  has: onlyAuthorized
  says: authorizedTransfer carries that caller check
  for:
  - evidence-1
  - what
  - justification

- id: compare
  source: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  file: FeralfileExhibitionV3_1.sol
  lines:
  - 2432
  - 2438
  has: return signer == owner_;
  says: the signer recovered with ECDSA must equal the account the token leaves; there is no other way to answer
  for:
  - evidence-1
  - justification
  - what
- id: empty
  source: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  file: FeralfileExhibitionV3_1.sol
  lines:
  - 2051
  - 2054
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature
  for:
  - what
- id: move
  source: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  file: FeralfileExhibitionV3_1.sol
  lines:
  - 2490
  - 2495
  has: _safeTransfer(
  says: a valid request moves the token from the signer to the recipient and pays the sender nothing
  for:
  - what
  - justification

- id: direct
  source: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  file: FeralfileExhibitionV3_1.sol
  lines:
  - 1384
  - 1392
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token's owner as the caller and takes no signature
  for:
  - action
  - evidence-2
  - justification
- id: holder
  call: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  fn: ownerOf(uint256)(address)
  args:
  - '45127790317892297463290330756789683137919514630173258349099212122291675493584'
  is: '0xcf577a8dfe1fa9c6dddcd0cae63c71f3f4355c08'
  says: this account owns the token used in the calls below
  for:
  - notes
- id: direct-works
  call: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  data: '0x23b872dd000000000000000000000000cf577a8dfe1fa9c6dddcd0cae63c71f3f4355c08000000000000000000000000000000000000000000000000000000000000dead63c56c9623fd4b9849398a79c4a344715a406a8ec5380e2558575c767a0e74d0'
  from: '0xcf577a8dfe1fa9c6dddcd0cae63c71f3f4355c08'
  is: 0x
  says: a simulated direct transfer by that token's owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: open
  call: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cf577a8dfe1fa9c6dddcd0cae63c71f3f4355c08000000000000000000000000000000000000000000000000000000000000dead63c56c9623fd4b9849398a79c4a344715a406a8ec5380e2558575c767a0e74d000000000000000000000000000000000000000000000000000000000f486570011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  reverts_with: 'ECDSA: invalid signature'
  says: sent by the contract's owner with a made-up signature, authorizedTransfer passes every earlier check and
    stops only at the signature
  for:
  - what
- id: holder-refused
  call: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cf577a8dfe1fa9c6dddcd0cae63c71f3f4355c08000000000000000000000000000000000000000000000000000000000000dead63c56c9623fd4b9849398a79c4a344715a406a8ec5380e2558575c767a0e74d000000000000000000000000000000000000000000000000000000000f486570011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xcf577a8dfe1fa9c6dddcd0cae63c71f3f4355c08'
  reverts: true
  says: the same call sent by the token's owner is refused with no reason, as the caller check does
  for:
  - what
- id: admin
  call: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  fn: owner()(address)
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the contract's owner at the block
  for:
  - notes
- id: admin-eoa
  code: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: empty
  says: the contract's owner is an account without code
  for:
  - notes
- id: admin-used
  nonce: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  min: 1
  says: the contract's owner has sent transactions
  for:
  - notes
- id: trustee
  call: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  fn: trustees(address)(bool)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: true
  says: this account is a trustee at the block, so it can also send authorizedTransfer
  for:
  - notes
- id: supply
  call: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  fn: totalSupply()(uint256)
  is: 251
  says: 251 tokens exist
  for:
  - notes
- id: team
  source: '0x22e130a4ef1effddafdf0b9825dc03d83747664e'
  file: FeralfileExhibitionV3_1.sol
  line: 2114
  has: bitmark-inc/feralfile-exhibition-smart-contract
  says: the verified source comes from Feral File's exhibition contract repository
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: empty for an account with real code unless its own code vouched in that transaction; an EIP-7702 delegation
    still recovers
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22e130a4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Feral File exhibition 3-1: the token owner signs authorizedTransfer and only the contract''s owner
    or a trustee can send it; a token owner whose account takes real code loses it and can still call transferFrom.
    PQ-19, INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim); the census said third-party. The refuter
    agreed; no correction by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Feral File exhibition 3-1: the token owner signs authorizedTransfer and only the contract's owner or a trustee can send it; a token owner whose account"
  claims: "53850b5aa256c8b26302f0fc18cfb0e97b9cc644401344913eb5026e4a113507"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner or trustee sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "fb195f3afa07105528970c781b1e099a66fedd457c3202e0d87772c8a45d025a"
related: []
---

## What happens

Feral File's operators can move a token when its owner signs the transfer. Once the owner's account takes real code, that signature is refused. The owner or a trustee is a set party that earns nothing; no-vouch stays. The path is open at the block; direct transfers keep working.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0x22e130a4ef1effddafdf0b9825dc03d83747664e#code) admits the contract's owner and its trustees, and requires the recovered signer to equal the account the token leaves.
- [transferFrom](https://etherscan.io/address/0x22e130a4ef1effddafdf0b9825dc03d83747664e#code) lets a token's owner move it with no signature.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 2443-2450) is onlyAuthorized: a trustee or owner() (lines 704-707). For each entry _authorizedTransfer (lines 2452-2496) requires that the token exists, that `from` is its owner or approved, that the request has not expired, and that isValidRequest holds: ECDSA.recover must return `from` (lines 2432-2438). It then calls _safeTransfer(from, to). A `from` with real code recovers to nothing and ECDSA.recover reverts. The signer is the one who loses the signed path, and the sender is a trustee or the contract's owner, so the signer's own code has not run when the signature is checked. The same transfer stays open to the token's owner through transferFrom and safeTransferFrom (lines 1384-1416). An EIP-7702 delegation still recovers. At the block 251 tokens exist, owner() is an account without code that has sent transactions, a trustee is set too, and owner()'s call reaches the signature check: no pause, sale window or cap stands before it. The owner or a trustee sends the call and earns nothing (the token moves from the signer to the recipient and the sender is paid nothing (check move)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: isValidRequest only compares the ECDSA result (lines 2432-2438).
- Ruled out: a token owner sending authorizedTransfer itself: the call from a current token owner reverts at the caller check, while the same call from owner() reaches the signature check. A token owner that is also a trustee or owner() could send it.
- Ruled out: a closed path: the call from owner() stops only at the made-up signature.
- Ruled out: a locked token: the simulated transferFrom from that token's owner succeeds without a signature.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards the remaining gas (line 2051).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
