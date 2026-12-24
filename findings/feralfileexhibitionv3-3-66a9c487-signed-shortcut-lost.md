---
id: feralfileexhibitionv3-3-66a9c487-signed-shortcut-lost
format: 2
title: Feral File test token holders with real code lose transfers by signature
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner or trustee sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  name: FeralfileExhibitionV3_3
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0x66a9c4873b21befb359a939e60f22a66025cb337#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2033606be146405870f92ea3144ef5057b9dea48'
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
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 2552
  - 2555
  has: onlyAuthorized
  says: authorizedTransfer is restricted by onlyAuthorized
  for:
  - evidence-2
  - justification
  - what
- id: auth
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 736
  - 739
  has: require(trustees[msg.sender] || msg.sender == owner());
  says: the caller must be a trustee or the contract's owner
  for:
  - evidence-2
  - justification
  - what
- id: trustee
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 741
  - 743
  has: function addTrustee(address _trustee) public onlyOwner { trustees[_trustee] = true;
  says: trustees are added by the contract's owner
  for:
  - evidence-2
- id: request
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 2588
  - 2597
  has: isValidRequest( requestHash, transferParam_.from,
  says: the request's signature is checked against its `from` address
  for:
  - evidence-1
- id: recover
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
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
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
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
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 2599
  - 2604
  has: _safeTransfer( transferParam_.from, transferParam_.to, transferParam_.tokenID,
  says: an accepted request moves the holder's token to the named recipient and pays the sender nothing
  for:
  - justification
  - what
- id: direct
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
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
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  file: FeralfileExhibitionV3_3.sol
  lines:
  - 785
  - 795
  has: if (from != msg.sender) { _checkFilterOperator(msg.sender); }
  says: the operator filter is skipped when the holder is the caller
  for:
  - evidence-3
- id: team
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  file: FeralfileExhibitionV3_3.sol
  line: 2223
  has: bitmark-inc/feralfile-exhibition-smart-contract
  says: the verified source comes from the Feral File exhibition repository
  for:
  - project
- id: site
  source: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  file: FeralfileExhibitionV3_3.sol
  line: 3020
  has: https://feralfile.com
  says: the token page code trusts the Feral File site
  for:
  - project
- id: name
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  fn: name()(string)
  args: []
  is: FFV3_3 - Test 1
  says: the token calls itself a test on chain
  for:
  - what
- id: supply
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  fn: totalSupply()(uint256)
  args: []
  is: '44'
  says: 44 tokens exist at the block
  for:
  - what
- id: owner
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  fn: owner()(address)
  args: []
  is: '0x2033606be146405870f92ea3144ef5057b9dea48'
  says: the contract has an owner at the block
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x2033606be146405870f92ea3144ef5057b9dea48'
  is: empty
  says: the contract's owner is an account without code
  for:
  - what
- id: holder
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  fn: ownerOf(uint256)(address)
  args:
  - '18339714407276121474988213473563948456994449109744666366146942793561700154904'
  is: '0x73a4e30a32c0a7f2ccb7ceac0cf6efa391d445b9'
  says: the account used in the calls below holds a token
  for:
  - what
- id: holder-not-trustee
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  fn: trustees(address)(bool)
  args:
  - '0x73a4e30a32c0a7f2ccb7ceac0cf6efa391d445b9'
  is: false
  says: that holder is not a trustee
  for:
  - evidence-2
  - what
- id: trustee-holds
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d813cc03b1908c72d83d63cc51bc5651a41e095'
  is: '22'
  says: one account holds 22 of the 44 tokens
  for:
  - notes
- id: trustee-holder
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  fn: trustees(address)(bool)
  args:
  - '0x3d813cc03b1908c72d83d63cc51bc5651a41e095'
  is: true
  says: that account is itself a trustee, so it can send its own signed request
  for:
  - notes
- id: sender-trustee
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  fn: trustees(address)(bool)
  args:
  - '0xde70167dfcb11383bdb26363acb0a8cec859dde1'
  is: true
  says: the account that sent the cited signed transfer is a trustee at the block
  for:
  - notes
- id: used
  tx: '0x3a6b83c754ab56cb142188e940ad0c1e62dc2c4b48fefc3c47fd6ad5e546d287'
  to: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  ok: true
  says: a signed transfer succeeded in January 2023; its signer is the trustee that holds 22 tokens
  for:
  - notes
- id: owner-passes
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2033606be146405870f92ea3144ef5057b9dea48'
  is: 0x
  says: the contract's owner passes the caller check at the block (an empty list of requests)
  for:
  - what
- id: holder-refused
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x73a4e30a32c0a7f2ccb7ceac0cf6efa391d445b9'
  reverts: true
  says: the same call from a holder that is not a trustee reverts at the block
  for:
  - evidence-2
  - what
- id: trustee-passes
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3d813cc03b1908c72d83d63cc51bc5651a41e095'
  is: 0x
  says: the same call passes from the trustee that holds tokens
  for:
  - notes
- id: failed
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  data: '0x9fbf39cd0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000073a4e30a32c0a7f2ccb7ceac0cf6efa391d445b9000000000000000000000000000000000000000000000000000000000000dead288be916d02d6bafdb241c6de10843bdea551842dc9d7868eabcc9b7e771be18000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2033606be146405870f92ea3144ef5057b9dea48'
  reverts_with: 'ECDSA: invalid signature'
  says: a request whose recovery returns nothing reverts, for an existing token and its holder
  for:
  - what
- id: direct-now
  call: '0x66a9c4873b21befb359a939e60f22a66025cb337'
  data: '0x23b872dd00000000000000000000000073a4e30a32c0a7f2ccb7ceac0cf6efa391d445b9000000000000000000000000000000000000000000000000000000000000dead288be916d02d6bafdb241c6de10843bdea551842dc9d7868eabcc9b7e771be18'
  from: '0x73a4e30a32c0a7f2ccb7ceac0cf6efa391d445b9'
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
- who: r-66a9c487, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Feral File exhibition (a test by its name): the holder signs a transfer, only the owner or a trustee
    sends it, and transferFrom does the same directly: PQ-19, INFORMATIONAL, liveness, no-vouch for holders who
    are not trustees. One trustee holds 22 of the 44 tokens and can send its own signed call; the card leaves it
    out. The refuter agreed; nothing changed.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A Feral File exhibition (a test by its name): the holder signs a transfer, only the owner or a trustee sends it, and transferFrom does the same directl"
  claims: "37629dcceec11e65c7dc399c6f75c7dfe42510085fafe8b35414ee5b539eb7f1"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner or a trustee sends authorizedTransfer and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "37cefa72f4f29d70028ccfc1b55d46ad122b262a9e3071c9fb7815d8133f72e7"
related: []
---

## What happens

In this test exhibition, the contract's owner or a trustee can move a token on its holder's ECDSA signature. The owner or a trustee sends the call and earns nothing; no-vouch stays. The path is open, and holders can still transfer directly.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0x66a9c4873b21befb359a939e60f22a66025cb337#code) recovers the signer with ECDSA and requires it to be the holder named in the request.
- [authorizedTransfer](https://etherscan.io/address/0x66a9c4873b21befb359a939e60f22a66025cb337#code) accepts calls from the contract's owner and its trustees; other holders are refused.
- [transferFrom](https://etherscan.io/address/0x66a9c4873b21befb359a939e60f22a66025cb337#code) lets a token's holder move it without a signature.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 2552-2559) is onlyAuthorized: the caller must be owner() or in the trustees mapping, which the owner alone fills with addTrustee. For each request, _authorizedTransfer (lines 2561-2605) checks that the token exists, that `from` is its owner or approved, and that the request has not expired. isValidRequest recovers the signer with ECDSA.recover and compares it with `from`. _safeTransfer then requires `from` to own the token. When ecrecover returns nothing, ECDSA.recover reverts with 'ECDSA: invalid signature', and the whole batch reverts. The signer is the holder, who loses the relayed transfer. The owner or a trustee sends the call and earns nothing (the token moves from the holder to the recipient and the sender is paid nothing (check move)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. transferFrom and safeTransferFrom accept the holder as caller, and the operator filter is skipped then.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: isValidRequest compares the ECDSA result with the holder and has no other branch (lines 2534-2548).
- Ruled out: every holder being able to vouch: 0x3d813cc0… holds 22 of the 44 tokens and is a trustee, so it can send its own signed request and is covered; 0x73a4e30a… holds a token, is not a trustee, and its call reverts.
- Ruled out: a closed path or no tokens left: 44 tokens exist, the owner's account has no code and passes the caller check at the block, and the function has no pause or end date.
- Ruled out: the signed transfer of January 2023 as proof of a loss: it shows the function was used, but its signer is the trustee that holds 22 tokens.
- Ruled out: funds locked: the holder's direct transferFrom passes at the block, and the operator filter does not apply to it (lines 785-795).
- Stays no-vouch: the owner or a trustee sends and earns nothing (check move).
- Ruled out: a signature relied on earlier and checked later: the request is checked in the same call that moves the token.
- Ruled out: the full list of trustees is not known: addTrustee emits no event.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
