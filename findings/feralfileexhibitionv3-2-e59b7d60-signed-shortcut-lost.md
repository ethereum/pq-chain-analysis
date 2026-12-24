---
id: feralfileexhibitionv3-2-e59b7d60-signed-shortcut-lost
format: 2
title: Feral File token holders with real code lose transfers sent on their signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code (an EIP-7702 delegation works); direct transfers
  remain.
category: migration-notice
pattern: PQ-19
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  name: FeralfileExhibitionV3_2
  project: feral-file
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632#code
  proxy_of: null
  copies: 2
  family: '0xd899707e7847337e6b2c5b2a07c9b5d1d4e3feef4aa9c71a866dd720efc3ef7a'
  upgradeable: null
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: no-vouch
action: Tell holders, before their accounts take real code, that signed transfers will stop and that they can call
  transferFrom themselves.
evidence_level: source
checks:
- id: gate
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2542
  - 2545
  has: onlyAuthorized
  says: authorizedTransfer is restricted by onlyAuthorized
  for:
  - what
- id: auth
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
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
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 731
  - 733
  has: function addTrustee(address _trustee) public onlyOwner { trustees[_trustee] = true;
  says: the contract's owner adds trustees
  for:
  - notes
- id: request
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2578
  - 2587
  has: isValidRequest( requestHash, transferParam_.from,
  says: the request's signature is checked against its `from` address
  for:
  - evidence-1
- id: recover
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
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
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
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
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2589
  - 2594
  has: _safeTransfer( transferParam_.from, transferParam_.to, transferParam_.tokenID,
  says: an accepted request moves the holder's token to the named recipient
  for:
  - what
- id: direct
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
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
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 776
  - 784
  has: if (from != msg.sender) { _checkFilterOperator(msg.sender); }
  says: the operator filter is skipped when the holder is the caller
  for:
  - evidence-3
- id: name
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  fn: name()(string)
  args: []
  is: Feral File — BLOOMCORE
  says: the token names Feral File on chain
  for:
  - project
- id: supply
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  fn: totalSupply()(uint256)
  args: []
  is: '55'
  says: 55 tokens exist at the block
  for:
  - what
- id: owner
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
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
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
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
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: '44'
  says: that trustee itself holds 44 of the tokens
  for:
  - notes
- id: holder
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  fn: ownerOf(uint256)(address)
  args:
  - '8520038953287439433536834341059117372268365319568716555346026339118809853374'
  is: '0xa4711c27924a900625bda3c63dc1eb86b44c48a6'
  says: the holder used in the calls below owns this token
  for:
  - notes
- id: holder-not-trustee
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  fn: trustees(address)(bool)
  args:
  - '0xa4711c27924a900625bda3c63dc1eb86b44c48a6'
  is: false
  says: that holder is not a trustee
  for:
  - what
- id: trustee-passes
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: 0x
  says: a trustee passes the caller check at the block (an empty list of requests)
  for:
  - what
- id: holder-refused
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa4711c27924a900625bda3c63dc1eb86b44c48a6'
  reverts: true
  says: the same call from a holder who is neither owner nor trustee reverts at the block
  for:
  - what
- id: failed
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4711c27924a900625bda3c63dc1eb86b44c48a6000000000000000000000000000000000000000000000000000000000000dead12d62bd0e5740a95ebb724c9e4d182c5d0d76be1ce6dcdc168167cbcaa63adbe000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  reverts_with: 'ECDSA: invalid signature'
  says: a request whose recovery returns nothing reverts, for an existing token and its holder
  for:
  - what
- id: direct-entry
  source: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  file: FeralfileExhibitionV3_2.sol
  lines:
  - 2789
  - 2795
  has: super.transferFrom(from, to, tokenId);
  says: the most derived transferFrom applies the operator filter, then the owner-or-approved check
  for:
  - evidence-3
  - what
- id: direct-now
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  data: '0x23b872dd000000000000000000000000a4711c27924a900625bda3c63dc1eb86b44c48a6000000000000000000000000000000000000000000000000000000000000dead12d62bd0e5740a95ebb724c9e4d182c5d0d76be1ce6dcdc168167cbcaa63adbe'
  from: '0xa4711c27924a900625bda3c63dc1eb86b44c48a6'
  is: 0x
  says: a holder's direct transferFrom passes at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: test-signed
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007cad38a5389111868c64e0a12d9aaa3d40a67610000000000000000000000000000000000000000000000000000000000000dead12d62bd0e5740a95ebb724c9e4d182c5d0d76be1ce6dcdc168167cbcaa63adbe000000000000000000000000000000000000000000000000000000006bbe3f876b26af096eceece59c0ba44fe8f8cad7aaff45d4d347352b329818e966938a5f4e4b605ed4692e707276673813a049c72ddeb7c5949579df2ae5e892244e9832000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  override:
    '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632':
      stateDiff:
        '0x6d468003c746cbb363bf4d28e5c8bcf723c7a7a02f92dab9aedc2d5096257fa9': '0x0000000000000000000000007cad38a5389111868c64e0a12d9aaa3d40a67610'
        '0x65f192a9fb39b49b45672f0751a3bb7418e316916689eebeecb6d15814ba9892': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with a test key made the token's owner by a storage override, its signed request passes when the trustee
    sends it
  for:
  - evidence-1
  - justification
  - what
- id: test-direct-code
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  data: '0x23b872dd0000000000000000000000007cad38a5389111868c64e0a12d9aaa3d40a67610000000000000000000000000000000000000000000000000000000000000dead12d62bd0e5740a95ebb724c9e4d182c5d0d76be1ce6dcdc168167cbcaa63adbe'
  from: '0x7cad38a5389111868c64e0a12d9aaa3d40a67610'
  override:
    '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632':
      stateDiff:
        '0x6d468003c746cbb363bf4d28e5c8bcf723c7a7a02f92dab9aedc2d5096257fa9': '0x0000000000000000000000007cad38a5389111868c64e0a12d9aaa3d40a67610'
        '0x65f192a9fb39b49b45672f0751a3bb7418e316916689eebeecb6d15814ba9892': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x7cad38a5389111868c64e0a12d9aaa3d40a67610':
      code: '0x00'
  is: 0x
  says: with code at that account, the test holder's direct transferFrom still passes
  for:
  - action
  - evidence-3
  - justification
  - what
- id: used
  tx: '0x9364ae7521320a7fec0836449dfaf1226c6294fc7e7dbf9c63d761298f83aff3'
  to: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  ok: true
  says: a trustee's transaction that moved a token on its holder's signature succeeded
  for:
  - evidence-2
- id: used-call
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f4c47ac1f7291d66710527cdd8d9d1da9e4e6bfe0000000000000000000000007dd583b08ada36f9307f2c154830322853d5b7b812d62bd0e5740a95ebb724c9e4d182c5d0d76be1ce6dcdc168167cbcaa63add800000000000000000000000000000000000000000000000000000000651666715879550e1de9b3a8c346ed13f9d6f199aa21be4b172d9fbd85d64af34bbd87d64978aef4929fb445314db3a2b1a741bfcbf22217225ff7a521a30abfb9e96744000000000000000000000000000000000000000000000000000000000000001b'
  at: 18239122
  from: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: 0x
  says: one block earlier, that transaction's exact request passes when sent by the trustee
  for:
  - evidence-2
- id: used-holder
  call: '0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f4c47ac1f7291d66710527cdd8d9d1da9e4e6bfe0000000000000000000000007dd583b08ada36f9307f2c154830322853d5b7b812d62bd0e5740a95ebb724c9e4d182c5d0d76be1ce6dcdc168167cbcaa63add800000000000000000000000000000000000000000000000000000000651666715879550e1de9b3a8c346ed13f9d6f199aa21be4b172d9fbd85d64af34bbd87d64978aef4929fb445314db3a2b1a741bfcbf22217225ff7a521a30abfb9e96744000000000000000000000000000000000000000000000000000000000000001b'
  at: 18239122
  from: '0xf4c47ac1f7291d66710527cdd8d9d1da9e4e6bfe'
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
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a3e2-1298-763f-a80c-499097e3947a, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The holder signs a transfer only the owner or a trustee can send, so its code cannot vouch; a test-key request passes, and the most derived transferFrom keeps direct transfers open with code at the holder."
  claims: "fb72dd85badcda134a2a8e7a88634ab9cf53d3d28bb3ae5403d5fadb57b1653a"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only family and copies changed, plus the notes sentence that says so: the address runs the same runtime code as feralfileexhibitionv3-2-c4f0ee96, whose list of 2 names both addresses, and the family is that code's hash. Every other claim is as before, and all 34 checks re-ran ok at the block."
  claims: "b020f5b870fa40ee8e0bec39a25922a52b66e20b8a5ef358f52d3e6fc4c29cb2"
related:
- feralfileexhibitionv3-2-c4f0ee96-signed-shortcut-lost
---

## What happens

The contract's owner or a trustee can move a token on its holder's signature. Once the holder's account takes real code, that request fails; a holder who is neither cannot send it, so cannot vouch for the signature. The path is open, and holders can still transfer directly.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632#code) recovers the signer with ECDSA and requires it to be the holder named in the request.
- [A trustee's transaction](https://etherscan.io/tx/0x9364ae7521320a7fec0836449dfaf1226c6294fc7e7dbf9c63d761298f83aff3) moved a token on its holder's signature; the same request sent by that holder is refused.
- [transferFrom](https://etherscan.io/address/0xe59b7d60d7d7183e09d8abb6df8b20eb4cf66632#code) lets a token's holder move it without a signature.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 2542-2549) is onlyAuthorized: the caller must be owner() or in the trustees mapping, which the owner alone fills with addTrustee (lines 726-737). For each request, _authorizedTransfer (lines 2551-2595) checks that the token exists, that `from` is its owner or approved, and that the request has not expired. isValidRequest then recovers the signer with ECDSA.recover and compares it with `from` (lines 2524-2538). _safeTransfer then requires `from` to own the token. When ecrecover returns nothing, ECDSA.recover reverts with 'ECDSA: invalid signature' and the batch with it. The signer is the holder, who loses the relayed transfer; a holder who is neither owner nor trustee does not send the call, so its code does not run first to vouch. A holder who is a trustee can send its own request: one trustee holds 44 of the 55 tokens at the block. transferFrom and safeTransferFrom remain, and the operator filter is skipped when the caller is the holder.

### Checks

- Header facts: this address alone, at block 26,660,000; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: isValidRequest compares the ECDSA result with the holder and has no other branch (lines 2524-2538).
- Ruled out: a holder sending the signed call: a current holder's call reverts at the block, and so does a real signed request sent by its signer one block before a trustee used it. The exception is a holder who is a trustee or the owner; the trustee checked holds 44 tokens.
- Ruled out: a closed path: 55 tokens exist, a trustee passes the caller check at the block, and the function has no pause or end date.
- Ruled out: funds locked: the holder's direct transferFrom passes at the block, and the operator filter does not apply to it (lines 776-784).
- Ruled out: a signature relied on earlier: the request is checked in the same call that moves the token.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards the remaining gas (line 2150).
- Ruled out: a full list of trustees is not known: addTrustee emits no event. One trustee is confirmed by a read.
- Ruled out: a signature only the real holder can make: a test key made the token's owner by a storage override signs a request a trustee sends.
- Ruled out: code at the holder breaking the direct path: its transferFrom passes with code at the account.
- Ruled out: the base transferFrom being replaced: the most derived override calls it (lines 2789-2795).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4594: filed on the lead's ruling as another exhibition running the code of feralfileexhibitionv3-2-c4f0ee96-signed-shortcut-lost, whose card gives the path; its state was read here.
- 2026-12-23: #4872: confirmed; added the test-key signed request and the direct transfer with code at the holder.
- 2026-12-24: #5007: family and copies set from the published list; 2 addresses run this code.
