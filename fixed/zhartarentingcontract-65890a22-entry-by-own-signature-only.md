---
id: zhartarentingcontract-65890a22-entry-by-own-signature-only
format: 2
title: NFT owners whose accounts take real code can no longer list rentals
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an NFT owner moves its account to real code; it then cannot list, and keeps
  what it holds.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  name: ZhartaRentingContract
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0x65890a223713895dbe0232daa79947e4ef50b2aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell NFT owners that an account with real code cannot sign listings here; withdrawing and revoking still
  work by direct call.
evidence_level: source
checks:
- id: own
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  lines:
  - 1229
  - 1243
  has: 'def _is_listing_signed_by_owner(signed_listing: SignedListing, owner: address) -> bool:'
  says: the owner check is an ecrecover of the listing signature compared with the owner address, with no ERC-1271
    path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: check
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 1217
  has: assert self._is_listing_signed_by_owner(signed_listing, nft_owner), "invalid owner signature"
  says: a listing must be signed by the NFT's owner
  for:
  - evidence-1
  - what
- id: start
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(context.token_context.token_id, context.signed_listing, signature_timestamp, context.token_context.nft_owner)
  says: start_rentals checks the owner's signed listing
  for:
  - justification
  - what
- id: extend
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(context.token_context.token_id, context.signed_listing, signature_timestamp, context.token_context.nft_owner)
  says: extend_rentals checks the owner's signed listing
  for:
  - what
- id: withdraw
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  lines:
  - 716
  - 720
  has: assert msg.sender == token_context.nft_owner, "not owner"
  says: withdraw is a direct call by the owner, with no signature
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 476
  has: assert token_context.nft_owner == msg.sender, "not owner"
  says: revoke_listing is a direct call by the owner
  for:
  - action
  - what
- id: gate
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 493
  has: self._check_not_paused()
  says: start_rentals refuses while the market is paused
  for:
  - what
- id: unpause
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  lines:
  - 989
  - 1001
  has: assert msg.sender == self.protocol_admin, "not protocol admin"
  says: the protocol admin sets the paused flag
  for:
  - what
- id: paused
  call: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  fn: paused()(bool)
  is: 'true'
  says: the market is paused at the block
  for:
  - what
- id: admin
  call: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  fn: protocol_admin()(address)
  is: '0x5723759D679662cf931d686f129E3296D9545190'
  says: the protocol admin at the block
  for:
  - what
- id: adminlive
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  min: 1442
  says: the protocol admin is an account that has sent 1,442 transactions
  for:
  - what
- id: ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  is: '27696600000000000000'
  says: the market holds 27.6966 APE
  for:
  - whose
- id: fees
  call: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  fn: protocol_fees_amount()(uint256)
  is: '0'
  says: none of what it holds is accrued protocol fees
  for:
  - whose
- id: team
  source: '0x65890a223713895dbe0232daa79947e4ef50b2aa'
  file: ZhartaRentingContract.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65890a22-e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. Zharta''s renting contract 0x65890a22 starts or extends a rental only
    with a listing the NFT''s owner signed with ECDSA, with no ERC-1271 path, so an owner whose account takes real
    code can no longer list; withdraw and revoke_listing stay direct calls, so nothing the owner holds is locked:
    PQ-21, INFORMATIONAL. The market is paused, but its admin (1,442 transactions) can unpause; the 27.7 APE held
    is users'' (protocol fees 0). This row was added in this lane as the contract''s second issue. The refuter agreed
    with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: start_rentals/extend_rentals require _is_listing_signed_by_owner, a bare ecrecover == owner (lines 1217, 1229-1243); no direct listing; withdraw/revoke check msg.sender"
  claims: "d42c9f3482d25d9394a886dc14a9502b5eee69e85a579ffc23a4a93bddb73007"
related: []
---

## What happens

Zharta's renting market starts or extends a rental only with a listing the NFT's owner signed with ECDSA. An owner whose account takes real code can no longer list; withdrawing and revoking still work by direct call. The market is paused at the block; its admin can unpause it.

## Evidence

- [_is_listing_signed_by_owner](https://etherscan.io/address/0x65890a223713895dbe0232daa79947e4ef50b2aa#code) recovers the listing signature with ecrecover and requires the NFT's owner.

## Reviewer notes

### Mechanism

start_rentals (line 509) and extend_rentals (line 636) call _check_valid_listing with the nft_owner of the stored token context. _check_valid_listing (line 1217) asserts _is_listing_signed_by_owner, which returns ecrecover(EIP-712 digest of the listing, v, r, s) == owner (lines 1229-1243); there is no ERC-1271 path and no function that lists by a direct call. Under EIP-8151 an owner whose account has real code recovers to nothing, so no renter can start or extend a rental of its NFT. The owner's other acts are direct calls checked on msg.sender: withdraw (lines 716-720) and revoke_listing (line 476). start_rentals also requires the market not to be paused (line 493, _check_not_paused at line 1182); paused() is true at the block, and the protocol admin (an EOA with 1,442 transactions) can lift it with set_paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for owners with code: _is_listing_signed_by_owner is a bare ecrecover comparison (lines 1229-1243).
- Ruled out: funds or NFTs locked: withdraw needs only msg.sender to be the owner (lines 716-720), so nothing held is affected; this is why it is entry, not an exit.
- Ruled out: a signature another party already acted on: the owner signature is checked in the same call that starts or extends the rental, beside an admin signature valid for 120 seconds, so it is not a re-checked signature.
- Ruled out: the protocol admin's own signature, also checked by ecrecover (line 1248), is a separate issue of this contract (a stored, replaceable signer) and is not folded into this card.
- Ruled out: an owner with real code could still move its rental token to another account and call claim_token_ownership (line 934), but that is a move to another account, not a direct listing path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
