---
id: feralfileexhibitionv3-2-c4f0ee96-signed-shortcut-lost
format: 2
title: Feral File token holders with real code lose transfers sent on their signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; the owner or a trustee sends and earns nothing.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  name: FeralfileExhibitionV3_2
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1#code
  copies: 2
  family: '0xd899707e7847337e6b2c5b2a07c9b5d1d4e3feef4aa9c71a866dd720efc3ef7a'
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
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2542
  - 2545
  has: onlyAuthorized
  says: authorizedTransfer is restricted by onlyAuthorized
  for:
  - what
- id: auth
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 726
  - 729
  has: require(trustees[msg.sender] || msg.sender == owner());
  says: the caller must be a trustee or the contract's owner
  for:
  - evidence-2
  - what
- id: trustee-set
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 731
  - 733
  has: function addTrustee(address _trustee) public onlyOwner { trustees[_trustee] = true;
  says: the contract's owner adds trustees
  for:
  - notes
- id: request
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2578
  - 2587
  has: isValidRequest( requestHash, transferParam_.from,
  says: the request's signature is checked against its `from` address
  for:
  - evidence-1
- id: recover
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2531
  - 2536
  has: address signer = ECDSA.recover(
  says: the signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  line: 2537
  has: return signer == owner_;
  says: the recovered address must equal the holder; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: move
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2589
  - 2594
  has: _safeTransfer( transferParam_.from, transferParam_.to, transferParam_.tokenID,
  says: an accepted request moves the holder's token to the named recipient
  for:
  - what
- id: direct
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 1482
  - 1491
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token's owner as caller, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: filter
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 776
  - 784
  has: if (from != msg.sender) { _checkFilterOperator(msg.sender); }
  says: the operator filter is skipped when the holder is the caller
  for:
  - evidence-3
- id: name
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  fn: name()(string)
  args: []
  is: Feral File — Chain Reaction
  says: the token names Feral File on chain
  for:
  - project
- id: supply
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  fn: totalSupply()(uint256)
  args: []
  is: '600'
  says: 600 tokens exist at the block
  for:
  - what
- id: owner
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  fn: owner()(address)
  args: []
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the contract's owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: empty
  says: the contract's owner is an account without code
  for:
  - what
- id: trustee
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  fn: trustees(address)(bool)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: true
  says: this account is a trustee at the block
  for:
  - notes
- id: trustee-eoa
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: that trustee is an account without code
  for:
  - what
- id: trustee-holds
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: '326'
  says: that trustee itself holds 326 of the tokens
  for:
  - notes
- id: holder
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  fn: ownerOf(uint256)(address)
  args:
  - '21448038574106388099498729698156229932988054978307315072895959449711736813727'
  is: '0x6bb0b73b188edfc796e88df4ad1c12234ad7a43c'
  says: the holder used in the calls below owns this token
  for:
  - notes
- id: holder-not-trustee
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  fn: trustees(address)(bool)
  args:
  - '0x6bb0b73b188edfc796e88df4ad1c12234ad7a43c'
  is: false
  says: that holder is not a trustee
  for:
  - what
- id: trustee-passes
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: 0x
  says: a trustee passes the caller check at the block (an empty list of requests)
  for:
  - what
- id: holder-refused
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6bb0b73b188edfc796e88df4ad1c12234ad7a43c'
  reverts: true
  says: the same call from a holder who is neither owner nor trustee reverts at the block
  for:
  - what
- id: failed
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000006bb0b73b188edfc796e88df4ad1c12234ad7a43c000000000000000000000000000000000000000000000000000000000000dead2f6b28ddfe18bb082b0d7651b41ca68b6775c1bd455601290bd3925e9688789f000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  reverts_with: 'ECDSA: invalid signature'
  says: a request whose recovery returns nothing reverts, for an existing token and its holder
  for:
  - what
- id: direct-now
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  data: '0x23b872dd0000000000000000000000006bb0b73b188edfc796e88df4ad1c12234ad7a43c000000000000000000000000000000000000000000000000000000000000dead2f6b28ddfe18bb082b0d7651b41ca68b6775c1bd455601290bd3925e9688789f'
  from: '0x6bb0b73b188edfc796e88df4ad1c12234ad7a43c'
  is: 0x
  says: a holder's direct transferFrom passes at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: used
  tx: '0x9be44b3fb44e1b85655bd5225ff0e4b6d3389fb33d6a78881cbf80527ed0dfd9'
  to: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  ok: true
  says: a trustee's transaction that moved a token on its holder's signature succeeded
  for:
  - evidence-2
- id: used-call
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f4768a73af9bfd5524e1cb9fcb773a47f069007e0000000000000000000000006bb0b73b188edfc796e88df4ad1c12234ad7a43c2f6b28ddfe18bb082b0d7651b41ca68b6775c1bd455601290bd3925e9688789f000000000000000000000000000000000000000000000000000000006716ebfe3e86a942faf33a13c2d1d392ea216706924b857442a1f9d62bbfa416411ade5d541a6096d189831aeef16fc1f382e7208f52bae8aee0d4d7d2570e2ef196b626000000000000000000000000000000000000000000000000000000000000001b'
  at: 21017131
  from: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: 0x
  says: one block earlier, that transaction's exact request passes when sent by the trustee
  for:
  - evidence-2
- id: used-holder
  call: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f4768a73af9bfd5524e1cb9fcb773a47f069007e0000000000000000000000006bb0b73b188edfc796e88df4ad1c12234ad7a43c2f6b28ddfe18bb082b0d7651b41ca68b6775c1bd455601290bd3925e9688789f000000000000000000000000000000000000000000000000000000006716ebfe3e86a942faf33a13c2d1d392ea216706924b857442a1f9d62bbfa416411ade5d541a6096d189831aeef16fc1f382e7208f52bae8aee0d4d7d2570e2ef196b626000000000000000000000000000000000000000000000000000000000000001b'
  at: 21017131
  from: '0xf4768a73af9bfd5524e1cb9fcb773a47f069007e'
  reverts: true
  says: one block earlier, the same signed request sent by the holder who signed it reverts
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: empty for an account with real code unless its own code vouched in that transaction; an EIP-7702 delegation
    still recovers
  for:
  - justification
  - what
- id: no-fee
  source: '0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2589
  - 2594
  has: _safeTransfer(
  says: the request moves the token from the signer to the recipient and pays the sender nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4f0ee96, the row's refuter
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
    326 of the 600 tokens and can send its own signed call; the card leaves it out. A real signed transfer is cited,
    which reverts when its signer sends it. The refuter agreed; nothing changed.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A Feral File exhibition: the holder signs a transfer, only the owner or a trustee sends it, and transferFrom does the same directly: PQ-19, INFORMATION"
  claims: "c8594f263803aeaccb2df1337dc051c4f3598d314c9c3b8c68d00c8cdf2e4079"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if a holder's account takes real code; the owner or a trustee sends and earns nothing.; checks re-ran on the node at the block"
  claims: "abec9ecf054615aec69cea89bc27ddfa2412e4af89bbda6161e14e09ce2d6f2f"
related: []
---

## What happens

The contract's owner or a trustee can move a token on its holder's signature and earns nothing. Once the holder's account takes real code, that request fails; a holder who is neither cannot send it, so cannot vouch. The path is open, and holders can still transfer directly.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1#code) recovers the signer with ECDSA and requires it to be the holder named in the request.
- [A trustee's transaction](https://etherscan.io/tx/0x9be44b3fb44e1b85655bd5225ff0e4b6d3389fb33d6a78881cbf80527ed0dfd9) moved a token on its holder's signature; the same request sent by that holder is refused.
- [transferFrom](https://etherscan.io/address/0xc4f0ee96676d3de800b9725eb628de1c5a0cbea1#code) lets a token's holder move it without a signature.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 2542-2549) is onlyAuthorized: the caller must be owner() or in the trustees mapping, which the owner alone fills with addTrustee (lines 726-737). For each request, _authorizedTransfer (lines 2551-2595) checks that the token exists, that `from` is its owner or approved, and that the request has not expired. isValidRequest then recovers the signer with ECDSA.recover and compares it with `from` (lines 2524-2538). _safeTransfer then requires `from` to own the token. When ecrecover returns nothing, ECDSA.recover reverts with 'ECDSA: invalid signature', and the whole batch reverts with it. The signer is the holder, who loses the relayed transfer. A holder who is neither owner nor trustee does not send the call, so its account's code does not run first to vouch. A holder who is a trustee can send its own request: one trustee holds 326 of the 600 tokens at the block. transferFrom and safeTransferFrom remain: they accept the holder as caller, and the operator filter is skipped when the caller is the holder. The owner or a trustee sends the call and earns nothing: the request moves the token from the signer to the recipient only (check no-fee); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: isValidRequest compares the ECDSA result with the holder and has no other branch (lines 2524-2538).
- Ruled out: a holder sending the signed call: a current holder's call reverts at the block, and so does a real signed request sent by its own signer one block before a trustee used it. The exception is a holder who is a trustee or the contract's owner; the trustee checked here holds 326 tokens.
- Ruled out: a closed path: 600 tokens exist, a trustee passes the caller check at the block, and the function has no pause or end date.
- Ruled out: funds locked: the holder's direct transferFrom passes at the block, and the operator filter does not apply to it (lines 776-784).
- Ruled out: a signature relied on earlier and checked later: the request is checked in the same call that moves the token.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards the remaining gas (line 2150).
- Ruled out: a full list of trustees is not known: addTrustee emits no event. One trustee is confirmed by a read.
- Sender ruling: the owner or a trustee sends authorizedTransfer and earns nothing (check no-fee); a holder outside that group does not send it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the owner or a trustee sends and earns nothing; stays no-vouch; 2 addresses run this code at the block.
