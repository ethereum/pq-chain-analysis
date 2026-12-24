---
id: feralfileexhibitionv3-3-2a86c546-signed-shortcut-lost
format: 2
title: Feral File token holders with real code lose transfers sent on their signature
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner or trustee sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  name: FeralfileExhibitionV3_3
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0x2a86c5466f088caebf94e071a77669bae371cd87#code
  copies: 1
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders, before their accounts take real code, that signed transfers will stop and that they can call
  transferFrom themselves.
evidence_level: source
checks:
- id: gate
  source: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 2552
  - 2555
  has: onlyAuthorized
  says: authorizedTransfer is restricted by onlyAuthorized
  for:
  - evidence-2
  - what
  - justification

- id: auth
  source: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 736
  - 739
  has: require(trustees[msg.sender] || msg.sender == owner());
  says: the caller must be a trustee or the contract's owner
  for:
  - evidence-2
  - what
  - justification

- id: trustee
  source: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 741
  - 743
  has: function addTrustee(address _trustee) public onlyOwner { trustees[_trustee] = true;
  says: trustees are added by the contract's owner
  for:
  - evidence-2
- id: request
  source: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 2589
  - 2597
  has: isValidRequest( requestHash, transferParam_.from,
  says: the request's signature is checked against its `from` address
  for:
  - evidence-1
- id: recover
  source: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 2541
  - 2546
  has: address signer = ECDSA.recover(
  says: the signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  file: FeralfileExhibitionV3_3.sol
  line: 2547
  has: return signer == owner_;
  says: the recovered address must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: move
  source: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 2599
  - 2604
  has: _safeTransfer( transferParam_.from, transferParam_.to, transferParam_.tokenID,
  says: an accepted request moves the holder's token to the named recipient and pays the sender nothing
  for:
  - what
  - justification

- id: direct
  source: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 1492
  - 1501
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token's owner as caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: filter
  source: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 785
  - 795
  has: if (from != msg.sender) { _checkFilterOperator(msg.sender); }
  says: the operator filter is skipped when the holder is the caller
  for:
  - evidence-3
- id: name
  call: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  fn: name()(string)
  args: []
  is: Feral File — Peer to Peer
  says: the token names Feral File on chain
  for:
  - project
- id: supply
  call: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  fn: totalSupply()(uint256)
  args: []
  is: '746'
  says: 746 tokens exist at the block
  for:
  - what
- id: owner
  call: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  fn: owner()(address)
  args: []
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the contract has an owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: empty
  says: the contract's owner is an account without code
  for:
  - what
- id: holder
  call: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  fn: ownerOf(uint256)(address)
  args:
  - '45127790317892297463290330756789683137919514630173258349099212122291675493582'
  is: '0x4b7fd3e7ae0fc78f1338e7880b25096d8322e486'
  says: the account used in the calls below holds a token
  for:
  - what
- id: owner-passes
  call: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: 0x
  says: the contract's owner passes the caller check at the block (an empty list of requests)
  for:
  - what
- id: holder-refused
  call: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4b7fd3e7ae0fc78f1338e7880b25096d8322e486'
  reverts: true
  says: the same call from a token holder reverts at the block
  for:
  - evidence-2
  - what
- id: failed
  call: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004b7fd3e7ae0fc78f1338e7880b25096d8322e486000000000000000000000000000000000000000000000000000000000000dead63c56c9623fd4b9849398a79c4a344715a406a8ec5380e2558575c767a0e74ce000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  reverts_with: 'ECDSA: invalid signature'
  says: a request whose recovery returns nothing reverts, for an existing token and its holder
  for:
  - what
- id: direct-now
  call: '0x2a86c5466f088caebf94e071a77669bae371cd87'
  data: '0x23b872dd0000000000000000000000004b7fd3e7ae0fc78f1338e7880b25096d8322e486000000000000000000000000000000000000000000000000000000000000dead63c56c9623fd4b9849398a79c4a344715a406a8ec5380e2558575c767a0e74ce'
  from: '0x4b7fd3e7ae0fc78f1338e7880b25096d8322e486'
  is: 0x
  says: a holder's direct transferFrom passes at the block
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a86c546, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Feral File exhibition 3-3: the token holder signs authorizedTransfer and only the contract''s owner
    or a trustee can send it; a holder whose account takes real code loses it and can still call transferFrom. PQ-19,
    INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim); the census said third-party. addTrustee emits no
    event, so the trustees can''t be listed; none of 11 other Feral File contracts is one. The refuter agreed; no
    correction by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Feral File exhibition 3-3: the token holder signs authorizedTransfer and only the contract's owner or a trustee can send it; a holder whose account tak"
  claims: "7846cc4c48324fe19a24ca0b0238d247a93a5d6af8f9c6cf70cce9346c2af3e2"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner or trustee sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "5ccdb50a4aed293072d957ff6dadde951fc7267c6b35e72be9b9c5bd24ec4a49"
related: []
---

## What happens

The contract's owner or a trustee can move a holder's token on the holder's ECDSA signature. The owner or a trustee is a set party that earns nothing; no-vouch stays. The path is open, and holders can still transfer directly.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0x2a86c5466f088caebf94e071a77669bae371cd87#code) recovers the signer with ECDSA and requires it to be the holder named in the request.
- [authorizedTransfer](https://etherscan.io/address/0x2a86c5466f088caebf94e071a77669bae371cd87#code) accepts calls from the contract's owner and the trustees it adds; a token holder's own call is refused.
- [transferFrom](https://etherscan.io/address/0x2a86c5466f088caebf94e071a77669bae371cd87#code) lets a token's holder move it without a signature.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 2552-2559) is onlyAuthorized: the caller must be owner() or in the trustees mapping, which the owner alone fills with addTrustee. For each request, _authorizedTransfer (lines 2561-2605) checks that the token exists, that `from` is its owner or approved, and that the request has not expired. isValidRequest then recovers the signer with ECDSA.recover and compares it with `from`. _safeTransfer then requires `from` to own the token. When ecrecover returns nothing, ECDSA.recover reverts with 'ECDSA: invalid signature', and the whole batch reverts with it; the sender can send the other requests again without that one. The signer is the holder, who loses the relayed transfer. The owner or a trustee sends the call and earns nothing (the token moves from the holder to the recipient and the sender is paid nothing (check move)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. transferFrom and safeTransferFrom remain: they accept the holder as caller, and the operator filter is skipped when the caller is the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: isValidRequest compares the ECDSA result with the holder and has no other branch (lines 2534-2548).
- Ruled out: a holder sending the signed call: a call from a current holder reverts at the block; the holder would have to be made a trustee by the owner.
- Ruled out: a closed path: 746 tokens exist, the owner's account has no code and passes the caller check at the block, and the function has no pause or end date.
- Ruled out: funds locked: the holder's direct transferFrom passes at the block, and the operator filter does not apply to it (lines 785-795).
- Ruled out: a signature relied on earlier and checked later: the request is checked in the same call that moves the token.
- Ruled out: who the trustees are is not known: addTrustee emits no event. The card names the role, not the accounts.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
