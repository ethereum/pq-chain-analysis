---
id: zhartarentingcontract-2ef699b5-rotate-signer-before-migrating
format: 2
title: Zharta NFT rentals stop if the admin key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin account takes real code; the admin can hand the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  name: ZhartaRentingContract
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Hand the protocol admin role to a new key with propose_admin and claim_ownership before moving the admin
  account to real code.
evidence_level: source
checks:
- id: team
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as its author
  for:
  - project
  - what
- id: admin-sig
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  line: 1230
  has: assert self._is_listing_signed_by_admin(signed_listing, signature_timestamp), "invalid admin signature"
  says: every listing check requires the admin's signature
  for:
  - evidence-1
  - justification
  - what
- id: admin-cmp
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  lines:
  - 1260
  - 1272
  has: ) == self.protocol_admin
  says: the admin signature is recovered with ecrecover and compared with the stored protocol_admin
  for:
  - evidence-1
  - what
- id: start-check
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(context.token_context.token_id, context.signed_listing, signature_timestamp, context.token_context.nft_owner)
  says: start_rentals checks the signed listing
  for:
  - what
- id: extend-check
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(context.token_context.token_id, context.signed_listing, signature_timestamp, context.token_context.nft_owner)
  says: extend_rentals checks the signed listing
  for:
  - what
- id: propose
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  lines:
  - 1019
  - 1031
  has: assert msg.sender == self.protocol_admin, "not the admin"
  says: propose_admin lets the current admin name a new admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  lines:
  - 1042
  - 1045
  has: self.protocol_admin = self.proposed_admin
  says: claim_ownership, called by the proposed admin, makes it the protocol admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  fn: protocol_admin()(address)
  is: '0x5723759D679662cf931d686f129E3296D9545190'
  says: the protocol admin at the block
  for:
  - action
  - evidence-2
- id: admin-eoa
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  min: 1442
  says: the admin is an account that has sent 1,442 transactions
  for:
  - evidence-2
- id: paused
  call: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused at the block
  for:
  - what
- id: pause-gate
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  line: 493
  has: self._check_not_paused()
  says: start_rentals refuses while paused
  for:
  - what
- id: set-paused
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  lines:
  - 989
  - 1001
  has: assert msg.sender == self.protocol_admin, "not protocol admin"
  says: set_paused lets the admin pause or unpause
  for:
  - what
- id: holds
  source: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  file: ZhartaRentingContract.vy
  line: 7
  has: it holds the rentals values and the protocol fees (payment tokens)
  says: the payment tokens held are rental payments and protocol fees
  for:
  - whose
- id: fees
  call: '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  fn: protocol_fees_amount()(uint256)
  is: '0'
  says: no protocol fees are held, so what it holds is rental money
  for:
  - whose
- id: ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94'
  is: '36850000000000000000'
  says: it holds 36.85 APE, its payment token
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ef699b5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zharta renting market (verified): start and extend rentals need an ECDSA signature matching protocol_admin
    (live EOA), no ERC-1271; the admin hands over the role with propose_admin and claim_ownership; signatures expire
    in 120 s. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. The owners'' own listing signatures are a separate
    issue. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _check_valid_listing (ZhartaRentingContract.vy:1230, 1260-1272) needs an ecrecover match with protocol_admin; propose_admin/claim_ownership (1019-1045) rotate it; node reads match"
  claims: "0876321c8171768f0e100e271c1011f90cbbaf8fe8cb63f8cf8a815a9aecddda"
related: []
---

## What happens

This Zharta market starts and extends NFT rentals only on listings co-signed by its protocol admin with ECDSA. If the admin account takes real code, no listing passes until the role moves to a new key; an EIP-7702 delegation still works. It is paused, stopping new rentals; the admin can unpause it.

## Evidence

- The [verified source](https://etherscan.io/address/0x2ef699b51ca996c224bbe51cdbfcc2a1a7284d94#code) requires an ECDSA signature that recovers the stored protocol admin on every listing used to rent.
- The [admin](https://etherscan.io/address/0x5723759D679662cf931d686f129E3296D9545190) can propose a new admin, who takes the role by calling claim_ownership.

## Reviewer notes

### Mechanism

start_rentals (paused-gated, line 493) and extend_rentals (no pause check) both call _check_valid_listing (lines 509, 636), which asserts _is_listing_signed_by_owner and _is_listing_signed_by_admin (lines 1229-1230). _is_listing_signed_by_admin recovers an EIP-191 version-0 hash over this contract, the owner's signature and a timestamp and compares the result with the stored protocol_admin (line 1272); the timestamp must be within 120 seconds, so the admin signs fresh for each rental. protocol_admin is replaced in two steps: propose_admin (admin only, lines 1019-1031) then claim_ownership by the proposed address (line 1045). close_rentals, withdraw and claim need no signature, so owners and renters can still exit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: _is_listing_signed_by_admin only compares the ecrecover result with protocol_admin (lines 1259-1272).
- Ruled out: a rated issue: the admin signature must be at most 120 seconds old, so nobody holds an old admin signature that the contract re-checks later; no fixed gas is given to the recovery.
- Ruled out: funds locked: close_rentals, withdraw and claim need no signature and no admin action.
- Ruled out: path closed: the contract is paused, but the admin, an EOA with nonce 1442 at the block, can unpause it with set_paused; extend_rentals does not check the pause.
- Ruled out: the other recovery here, the NFT owner's signature on a listing (line 1229), is a separate issue for the owners, not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
