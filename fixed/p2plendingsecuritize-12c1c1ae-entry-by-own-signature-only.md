---
id: p2plendingsecuritize-12c1c1ae-entry-by-own-signature-only
format: 2
title: Lenders lose signed loan offers if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a lender with real code; the borrower sends and loses the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12c1c1aeca59d19230e7e86f8455c4ae97d7b23d'
  name: P2PLendingSecuritize
  code: verified
  code_url: https://etherscan.io/address/0x12c1c1aeca59d19230e7e86f8455c4ae97d7b23d#code
  copies: 1
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell lenders to have their offers filled before their account takes real code; the borrower sends create_loan.
evidence_level: source
checks:
- id: loan
  source: '0x12c1c1aeca59d19230e7e86f8455c4ae97d7b23d'
  file: contracts/P2PLendingSecuritize.vy
  lines:
  - 362
  - 381
  has: assert base._is_offer_signed_by_lender(offer, offer_sig_domain_separator), "offer not signed by lender"
  says: create_loan requires the lender's signature on the offer
  for:
  - evidence-1
  - evidence-3
  - what
- id: offer
  source: '0x12c1c1aeca59d19230e7e86f8455c4ae97d7b23d'
  file: contracts/P2PLendingBase.vy
  lines:
  - 227
  - 243
  has: == signed_offer.offer.lender
  says: _is_offer_signed_by_lender recovers with ecrecover and requires offer.lender
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: borrower
  source: '0x12c1c1aeca59d19230e7e86f8455c4ae97d7b23d'
  file: contracts/P2PLendingSecuritize.vy
  lines:
  - 384
  - 384
  has: assert (msg.sender if not base.authorized_proxies[msg.sender] else tx.origin) == borrower, "not authorized
    borrower"
  says: only the borrower sends create_loan
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: record
  source: '0x12c1c1aeca59d19230e7e86f8455c4ae97d7b23d'
  file: contracts/P2PLendingSecuritize.vy
  lines:
  - 419
  - 420
  has: lender=offer.offer.lender,
  says: the loan records offer.lender as its lender
  for:
  - evidence-3
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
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
- who: r-12c1c1ae, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: P2PLendingSecuritize, verified source: lenders sign offers; create_loan checks the lender''s offer
    signature with ecrecover (P2PLendingSecuritize.vy 381; P2PLendingBase.vy 227-243) and requires the caller to
    be the borrower (line 384), then records the loan. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: the
    borrower sends create_loan, so a lender whose account takes real code cannot vouch and loses the loan; its funds
    stay in its wallet. Refuter agreed; draft written in this lane''s author session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create_loan checks the lender's offer signature and requires the borrower as caller; checks pass."
  claims: "cc1c411e01b85de3cc56b93e1174ed3effa90e2929cfd6289d7ea842a5ace184"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the borrower sends the call and loses the loan when the lender's signature fails, so it calls the lender's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The borrower sends the call and loses the loan if the lender's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "e7fb33d47440b1a8fdb6cfbb577ea3a3ed4c022541a5fe45f427722a3ac41b60"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrower shows only the borrower sends create_loan and loses the loan when the lender's offer signature fails, so it calls that wallet first: covered"
  claims: "e7fb33d47440b1a8fdb6cfbb577ea3a3ed4c022541a5fe45f427722a3ac41b60"
related: []
---

## What happens

Lenders sign offers that a borrower fills through create_loan, which must recover the lender with ecrecover. The borrower sends the call and loses the loan if that signature fails, so it can call the lender's wallet first, which vouches.

## Evidence

- [create_loan](https://etherscan.io/address/0x12c1c1aeca59d19230e7e86f8455c4ae97d7b23d#code) requires _is_offer_signed_by_lender and the caller to be the borrower.
- [_is_offer_signed_by_lender](https://etherscan.io/address/0x12c1c1aeca59d19230e7e86f8455c4ae97d7b23d#code) returns ecrecover(...) == offer.lender.
- [create_loan](https://etherscan.io/address/0x12c1c1aeca59d19230e7e86f8455c4ae97d7b23d#code) records the loan with offer.lender as lender; the borrower sends it.

## Reviewer notes

### Mechanism

create_loan first calls base._is_offer_signed_by_lender(offer, offer_sig_domain_separator), which checks s is in the lower half and returns ecrecover over the EIP-712 offer digest == signed_offer.offer.lender. It then requires the caller (or tx.origin when the caller is an authorized proxy) to equal borrower, validates KYC for offer.lender, and records the loan with lender = offer.offer.lender. The borrower sends the call and loses the loan when the lender's signature fails, so it can call the lender's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: _is_offer_signed_by_lender calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call by the lender to fill its own offer: create_loan requires the caller to be the borrower.
- Ruled out: Lender funds stay in its wallet and move only when create_loan passes.
- Ruled out: State at the block: a signed offer that is not revoked, has available liquidity and a valid expiry is open to the borrower.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
