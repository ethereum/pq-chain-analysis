---
id: feralfileexhibitionv3-7e6c132b-signed-shortcut-lost
format: 2
title: Feral File token holders with real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; the owner or a trustee sends and earns nothing.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  name: FeralfileExhibitionV3
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders, before their accounts take real code, to call transferFrom directly instead of signing transfers.
evidence_level: source
checks:
- id: gate
  source: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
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
  source: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2336
  - 2343
  has: onlyAuthorized
  says: authorizedTransfer carries that caller check
  for:
  - evidence-1
  - what
- id: compare
  source: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2325
  - 2331
  has: return signer == owner_;
  says: the signer recovered with ECDSA must equal the account the token leaves; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: from
  source: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2372
  - 2381
  has: transferParam_.from,
  says: the signature is checked against the account named as `from`
  for:
  - evidence-1
- id: empty
  source: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1946
  - 1949
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature
  for:
  - justification
  - what
- id: move
  source: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2383
  - 2388
  has: _safeTransfer(
  says: a valid request moves the token from the signer to the recipient
  for:
  - evidence-2
  - what
- id: direct
  source: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1278
  - 1288
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token's owner as the caller and takes no signature
  for:
  - action
  - evidence-3
  - justification
- id: holder
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  fn: ownerOf(uint256)(address)
  args:
  - '67769679953894571193796202344826209057109739616313774406661493655584228252347'
  is: '0x9768307521561f51daae61fe76f0da848e9f051b'
  says: this account owns the token used in the calls below
  for:
  - evidence-2
- id: holder-not-trustee
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  fn: trustees(address)(bool)
  args:
  - '0x9768307521561f51daae61fe76f0da848e9f051b'
  is: false
  says: that holder is not a trustee
  for:
  - what
- id: open
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009768307521561f51daae61fe76f0da848e9f051b000000000000000000000000000000000000000000000000000000000000dead95d4479126aa6b01e7fdb42ac5eede38941fb4ca6720c700cb64319620441abb00000000000000000000000000000000000000000000000000000000f486570011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  reverts_with: 'ECDSA: invalid signature'
  says: sent by the contract's owner with a made-up signature, authorizedTransfer passes the earlier checks and
    stops at the signature
  for:
  - what
- id: holder-refused
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009768307521561f51daae61fe76f0da848e9f051b000000000000000000000000000000000000000000000000000000000000dead95d4479126aa6b01e7fdb42ac5eede38941fb4ca6720c700cb64319620441abb00000000000000000000000000000000000000000000000000000000f486570011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x9768307521561f51daae61fe76f0da848e9f051b'
  reverts: true
  says: the same call sent by the token's holder is refused with no reason, as the caller check does
  for:
  - what
- id: direct-works
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  data: '0x23b872dd0000000000000000000000009768307521561f51daae61fe76f0da848e9f051b000000000000000000000000000000000000000000000000000000000000dead95d4479126aa6b01e7fdb42ac5eede38941fb4ca6720c700cb64319620441abb'
  from: '0x9768307521561f51daae61fe76f0da848e9f051b'
  is: 0x
  says: a simulated direct transfer by that holder succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: trustee
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  fn: trustees(address)(bool)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: true
  says: this account is a trustee at the block
  for:
  - evidence-2
- id: trustee-holds
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: 257
  says: that trustee itself holds 257 tokens
  for:
  - notes
- id: trustee-own
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000beb9f810862c40a144925f568b1853d72acc492f000000000000000000000000000000000000000000000000000000000000dead95d4479126aa6b01e7fdb42ac5eede38941fb4ca6720c700cb64319620441da400000000000000000000000000000000000000000000000000000000f486570011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  reverts_with: 'ECDSA: invalid signature'
  says: 'the trustee can send a signed transfer of its own token: the call reaches the signature check'
  for:
  - notes
- id: used
  tx: '0xe84d9e4ed76bbb06d8006b97410a2aa3fe9d6ee420cff7740e77f1becd494850'
  to: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  ok: true
  says: a trustee's authorizedTransfer that succeeded in block 23,820,289
  for:
  - evidence-2
- id: admin
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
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
  - what
- id: admin-used
  nonce: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  min: 1
  says: the contract's owner has sent transactions
  for:
  - notes
- id: supply
  call: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  fn: totalSupply()(uint256)
  args: []
  is: 1002
  says: 1,002 tokens exist
  for:
  - what
- id: team
  source: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  file: FeralfileExhibitionV3.sol
  line: 2009
  has: bitmark-inc/feralfile-exhibition-smart-contract
  says: the verified source comes from Feral File's exhibition contract repository
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: empty for an account with real code unless its own code vouched in that transaction; an EIP-7702 delegation
    still recovers
  for:
  - justification
  - what
- id: no-fee
  source: '0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2383
  - 2388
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
- who: r-7e6c132b, the row's refuter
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
    257 of the 1,002 tokens and can send its own signed call; the card leaves it out. The refuter agreed; nothing
    changed.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A Feral File exhibition: the holder signs a transfer, only the owner or a trustee sends it, and transferFrom does the same directly: PQ-19, INFORMATION"
  claims: "6997dbd034edbd480e451f8b10bded392fa2380c70342fc95d070ad5b9b7a645"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if a holder's account takes real code; the owner or a trustee sends and earns nothing.; checks re-ran on the node at the block"
  claims: "0a2f97d4f474de14d7a91d68a6e1976f6416cbb40714b8810397e1ab0706c948"
related: []
---

## What happens

The contract's owner and trustees can move a token on its holder's signature and earn nothing. That signature fails once the holder's account takes real code. A holder outside that group cannot send the call, so its wallet cannot vouch. Signed transfers are open; direct ones keep working.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2#code) admits the contract's owner and its trustees, and requires the recovered signer to equal the account the token leaves.
- [A trustee's transaction](https://etherscan.io/tx/0xe84d9e4ed76bbb06d8006b97410a2aa3fe9d6ee420cff7740e77f1becd494850) moved a token through authorizedTransfer.
- [transferFrom](https://etherscan.io/address/0x7e6c132b8cb00899d17750e0fd982ea122c6b0f2#code) lets a token's holder move it with no signature.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 2336-2343) is onlyAuthorized: a trustee or owner() (lines 124-127). For each entry _authorizedTransfer (lines 2345-2389) requires that the token exists, that `from` is its owner or approved, that the request has not expired, and that isValidRequest holds: ECDSA.recover must return `from` (lines 2325-2331). _safeTransfer then requires `from` to own the token. A `from` with real code recovers to nothing and ECDSA.recover reverts, and the whole batch with it. The signer is the holder, who loses the signed path. Unless the holder is itself a trustee or owner(), it does not send the call and its code has not run to vouch. transferFrom and safeTransferFrom (lines 1278-1312) stay open to the holder. An EIP-7702 delegation still recovers. At the block 1,002 tokens exist, owner() is an account without code that has sent transactions, and one known trustee holds 257 of the tokens: that trustee can send its own signed transfer. The owner or a trustee sends the call and earns nothing: the request moves the token from the signer to the recipient only (check no-fee); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: isValidRequest only compares the ECDSA result (lines 2325-2331).
- Ruled out: a holder sending the signed call: the call from a current holder that is not a trustee reverts at the caller check, while the same call from owner() reaches the signature check. The trustee that holds 257 tokens can send its own signed call and vouch in it, so the card speaks of holders outside that group.
- Ruled out: a closed path: the call from owner() stops at the made-up signature; no pause, sale window or cap stands before it.
- Ruled out: a locked token: the simulated transferFrom from a current holder succeeds without a signature.
- Ruled out: a signature relied on earlier and checked later: the request is checked in the same call that moves the token.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards the remaining gas (line 1946).
- Ruled out: a full list of trustees: addTrustee emits no event (lines 129-131), so other trustees may exist. The card names the role.
- Sender ruling: the owner or a trustee sends authorizedTransfer and earns nothing (check no-fee); a holder outside that group does not send it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the owner or a trustee sends and earns nothing; stays no-vouch.
