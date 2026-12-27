---
id: feralfileexhibitionv3-8f30722d-signed-shortcut-lost
format: 2
title: Feral File token holders with real code lose transfers sent on their signature
status: confirmed
severity: INFORMATIONAL
justification: 'The owner or a trustee sends the signed transfer and earns nothing, so a holder with real code cannot vouch in it.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  name: FeralfileExhibitionV3
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0x8f30722dd16bd63cf2665c383c1aef5e307b0046#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders, before their accounts take real code, to call transferFrom themselves instead of signing transfers.
evidence_level: source
checks:
- id: gate
  source: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  file: FeralfileExhibitionV3.sol
  lines:
  - 124
  - 127
  has: require(trustees[msg.sender] || msg.sender == owner());
  says: the caller must be a trustee or the contract's owner
  for:
  - evidence-1
  - what
- id: entry
  source: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2338
  - 2345
  has: onlyAuthorized
  says: authorizedTransfer carries that caller check
  for:
  - evidence-1
  - what
- id: request
  source: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2374
  - 2383
  has: transferParam_.from,
  says: the signature is checked against the request's from address
  for:
  - evidence-1
- id: compare
  source: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2327
  - 2333
  has: return signer == owner_;
  says: the signer recovered with ECDSA must equal the account the token leaves; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: empty
  source: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1946
  - 1949
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature
  for:
  - what
- id: move
  source: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2385
  - 2390
  has: _safeTransfer(
  says: a valid request moves the token from the signer to the recipient
  for:
  - what
- id: direct
  source: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1278
  - 1287
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token's owner as the caller and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  fn: totalSupply()(uint256)
  args: []
  is: '108'
  says: 108 tokens exist at the block
  for:
  - what
- id: holder
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  fn: ownerOf(uint256)(address)
  args:
  - '64083282194581793942215293811836391478974900789963845024963281200227193839095'
  is: '0x6818041973e32a56705b84632a7889f9a7faebee'
  says: this account holds the token used in the calls below
  for:
  - what
- id: holder-untrusted
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  fn: trustees(address)(bool)
  args:
  - '0x6818041973e32a56705b84632a7889f9a7faebee'
  is: false
  says: that holder is not a trustee
  for:
  - what
- id: direct-works
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  data: '0x23b872dd0000000000000000000000006818041973e32a56705b84632a7889f9a7faebee000000000000000000000000000000000000000000000000000000000000dead8dadda34b94b49bc563ccccc4989bafbd9459c662c25c19b353027f1d5d1ddf7'
  from: '0x6818041973e32a56705b84632a7889f9a7faebee'
  is: 0x
  says: a simulated direct transfer by that holder succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: open
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000006818041973e32a56705b84632a7889f9a7faebee000000000000000000000000000000000000000000000000000000000000dead8dadda34b94b49bc563ccccc4989bafbd9459c662c25c19b353027f1d5d1ddf700000000000000000000000000000000000000000000000000000000f486570011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  reverts_with: 'ECDSA: invalid signature'
  says: sent by the contract's owner with a made-up signature, authorizedTransfer passes every earlier check and
    stops only at the signature
  for:
  - what
- id: holder-refused
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000006818041973e32a56705b84632a7889f9a7faebee000000000000000000000000000000000000000000000000000000000000dead8dadda34b94b49bc563ccccc4989bafbd9459c662c25c19b353027f1d5d1ddf700000000000000000000000000000000000000000000000000000000f486570011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x6818041973e32a56705b84632a7889f9a7faebee'
  reverts: true
  says: the same call sent by the token's holder is refused
  for:
  - what
- id: admin
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  fn: owner()(address)
  args: []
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
- id: admin-holds
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: '0'
  says: the contract's owner holds no token
  for:
  - notes
- id: trustee
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  fn: trustees(address)(bool)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: true
  says: this account is a trustee at the block, so it can also send authorizedTransfer
  for:
  - what
- id: trustee-holds
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: '8'
  says: that trustee holds 8 tokens itself
  for:
  - notes
- id: name
  call: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  fn: name()(string)
  args: []
  is: Feral File — Material Wonderland
  says: the token names Feral File on chain
  for:
  - project
- id: team
  source: '0x8f30722dd16bd63cf2665c383c1aef5e307b0046'
  file: FeralfileExhibitionV3.sol
  line: 113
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
- who: r-8f30722d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Feral File exhibition: the holder signs a transfer, only the owner or a trustee sends it, and transferFrom
    does the same directly: PQ-19, INFORMATIONAL, liveness, no-vouch for holders who are neither. One trustee holds
    8 of the 108 tokens and can send its own signed call; the card leaves it out. The refuter agreed; nothing changed.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A Feral File exhibition: the holder signs a transfer, only the owner or a trustee sends it, and transferFrom does the same directly: PQ-19, INFORMATION"
  claims: "a434e0e1451867597d6413c55530a2e808d07d627ba989b15e36499610f1ea85"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner or a trustee sends the call and earns nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "19190de9803cdc7916838926451193b131ce4ae578e18ca663abd3ff9adf86d4"
related: []
---

## What happens

Feral File's contract owner or a trustee can move a token when its holder signs the transfer, and is paid nothing. Once the holder's account takes real code, that signature is refused, and the holder cannot vouch in the sender's call. The path is open; direct transfers still work.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0x8f30722dd16bd63cf2665c383c1aef5e307b0046#code) accepts calls from the contract's owner and its trustees, and requires the recovered signer to equal the account the token leaves.
- [transferFrom](https://etherscan.io/address/0x8f30722dd16bd63cf2665c383c1aef5e307b0046#code) lets a token's holder move it with no signature.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 2338-2345) is onlyAuthorized: a trustee or owner() (lines 124-127). For each request _authorizedTransfer (lines 2347-2391) requires that the token exists, that `from` is its owner or approved, that the request has not expired, and that isValidRequest holds: ECDSA.recover must return `from` (lines 2320-2334). It then calls _safeTransfer, which requires `from` to own the token. A `from` with real code recovers to nothing, ECDSA.recover reverts, and the whole batch reverts with it. The holder signs and loses the signed path. Only a trustee or the owner can send authorizedTransfer, which moves the token and pays nobody (100 calls sent, XATU), so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. An EIP-7702 delegation still recovers. One trustee (0xbeb9f810862c40a144925f568b1853d72acc492f) holds 8 of the 108 tokens at the block: it can send its own signed request, so the loss described is not its own. owner() holds none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: isValidRequest only compares the ECDSA result (lines 2327-2333).
- Ruled out: a holder sending the signed call: the call from a current holder that is not a trustee reverts, while the same call from owner() reaches the signature check. A holder that is a trustee can send it, and one trustee does hold tokens.
- Ruled out: a closed path: the call from owner() stops only at the made-up signature; the function has no pause or end date.
- Ruled out: a locked token: a simulated transferFrom from a current holder succeeds without a signature.
- Ruled out: a complete list of trustees: addTrustee emits no event (lines 129-131). The card names the role; one trustee is shown.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the remaining gas (line 1946).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: the owner or a trustee sends the call and earns nothing, so it stays no-vouch.
