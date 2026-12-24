---
id: p2plendingsecuritize-3257cd43-entry-by-own-signature-only
format: 2
title: Loan offers stop counting once a lender's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the borrower loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  name: P2PLendingSecuritize
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0x3257cd43de5f794f95da47bdc0c5561877116705#code
  copies: 1
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell lenders to keep accounts without real code to lend here, or deploy a version that accepts ERC-1271
  offer signatures.
evidence_level: source
checks:
- id: author
  source: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  file: contracts/P2PLendingSecuritize.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names Zharta as its author
  for:
  - project
  - what
- id: borrower-fixed
  source: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  file: contracts/P2PLendingSecuritize.vy
  line: 209
  has: 'borrower: public(immutable(address))'
  says: the borrower is an immutable set at deployment
  for:
  - what
- id: borrower-gate
  source: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  file: contracts/P2PLendingSecuritize.vy
  line: 384
  has: == borrower, "not authorized borrower"
  says: only the fixed borrower, directly or via an authorized proxy it originates, may send create_loan
  for:
  - justification
  - what
- id: usdc
  call: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  fn: payment_token()(address)
  args: []
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: loans are paid in USDC
  for:
  - what
- id: acred
  call: '0x17418038ecf73ba4026c4f428547bf099706f27b'
  fn: symbol()(string)
  args: []
  is: ACRED
  says: the collateral token is ACRED
  for:
  - what
- id: collateral-token
  call: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  fn: collateral_token()(address)
  args: []
  is: '0x17418038ecf73ba4026c4f428547bf099706f27b'
  says: the collateral token is 0x1741...f27b
  for:
  - what
- id: ecdsa
  source: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  file: contracts/P2PLendingBase.vy
  lines:
  - 230
  - 243
  has: ) == signed_offer.offer.lender
  says: the offer's signature is recovered with ecrecover and must equal the offer's lender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: create-check
  source: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  file: contracts/P2PLendingSecuritize.vy
  line: 381
  has: assert base._is_offer_signed_by_lender(offer, offer_sig_domain_separator), "offer not signed by lender"
  says: create_loan reverts unless the offer recovers to its lender
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  file: contracts/P2PLendingSecuritize.vy
  line: 442
  has: self._transfer_funds(loan.lender, loan.borrower, loan.amount - loan.origination_fee_amount)
  says: the principal moves from the lender's wallet to the borrower
  for:
  - evidence-1
  - whose
  - justification

- id: collateral-in
  source: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  file: contracts/P2PLendingSecuritize.vy
  line: 441
  has: self._receive_collateral(loan.borrower, loan.collateral_amount)
  says: the contract holds the borrower's collateral during a loan
  for:
  - whose
- id: no1271
  bytecode: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - what
- id: lender-rights
  source: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  file: contracts/P2PLendingBase.vy
  lines:
  - 290
  - 291
  has: return msg.sender == user or (self.authorized_proxies[msg.sender] and user == tx.origin)
  says: actions on existing loans check only the caller, not a signature
  for:
  - notes
- id: gas-all
  bytecode: '0x3257cd43de5f794f95da47bdc0c5561877116705'
  has: 60015afa
  says: the precompile at address 1 is called with all remaining gas
  for:
  - notes
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3257cd43de5f794f95da47bdc0c5561877116705'
  is: '0'
  says: the contract holds no USDC
  for:
  - notes
- id: bal-acred
  call: '0x17418038ecf73ba4026c4f428547bf099706f27b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3257cd43de5f794f95da47bdc0c5561877116705'
  is: '0'
  says: the contract holds no ACRED
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3257cd43, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: a lender''s wallet can vouch only if the borrower''s own transaction calls it before
    create_loan (only the borrower, a codeless EOA, may send it); the action should tell the team that the borrower
    must batch the lender wallet''s vouch call, not lenders alone (the card was edited after this answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zharta single-borrower lending: create_loan starts a loan only when the lender''s ECDSA offer signature
    recovers to the lender, and only the fixed borrower (directly or through a proxy it originates) sends it (check
    borrower-gate, line 384); existing loans check only the caller; 0 USDC and 0 ACRED held. PQ-21 INFORMATIONAL
    migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the signer loses
    and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected
    after the refuter: the action no longer says a vouching wallet is enough; it tells lenders to keep accounts
    without real code here, or the team to accept ERC-1271 offer signatures. The refinance facet was not read.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Zharta single-borrower lending: create_loan starts a loan only when the lender's ECDSA offer signature recovers to the lender, and only the fixed borrower (directly or through a proxy it originates) sends it (check borrower-gate, line 384); existing loans check only the caller; 0 USDC and 0 ACRED held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the refuter: the action no longer says a vouching wallet is enough; it tells lenders to keep accounts without real code here, or the team to accept ERC-1271 offer signatures. The refinance facet was not read."
  claims: "d06eeedfe41d18f782921da4a8742a79667ec137faca5bf997ebb9645f69c656"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the borrower sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the borrower loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "7423246700c886aff573772d8b5e770dd9dd81d012eb6e3676678e7b58e68cbf"

related: []
---

## What happens

This Zharta contract lends USDC to one fixed borrower against ACRED, on offers lenders sign with ECDSA. The borrower sends create_loan and loses the loan if the lender's signature fails, so it can call the lender's wallet first. An EIP-7702 delegation still works.

## Evidence

- [create_loan](https://etherscan.io/address/0x3257cd43de5f794f95da47bdc0c5561877116705#code) starts a loan only if the offer's signature recovers to its lender, then pulls the principal from the lender.
- The [contract's code](https://etherscan.io/address/0x3257cd43de5f794f95da47bdc0c5561877116705#code) has no ERC-1271 check, so a lender's wallet cannot approve an offer another way.

## Reviewer notes

### Mechanism

create_loan (P2PLendingSecuritize.vy line 381) asserts _is_offer_signed_by_lender, which (P2PLendingBase.vy lines 230-243) runs ecrecover over the EIP-712 hash of the offer and compares the result with offer.lender. Only the immutable borrower (line 384, directly or through an authorized proxy with tx.origin) may call it. On success the loan is recorded, the borrower's ACRED is pulled in (line 441) and the principal moves from the lender's wallet by transferFrom (line 442). Under EIP-8151 alone ecrecover returns no address for a lender with real code, so the comparison fails and that lender's offers cannot start loans. No function lets a lender lend by a direct call. Existing loans are unaffected: the lender's call_loan and claim_defaulted_loan_collateral, and the borrower's settle and collateral functions, check only the caller (_check_user, lines 290-291). The borrower sends the call and loses by it (the loan does not start); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the code calls the precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), and the code holds no 0x0bb8 gas constant.
- Ruled out: an ERC-1271 path for lenders with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the code.
- Ruled out: a signature others already relied on: the borrower holds the lender's offer but has acted on nothing before create_loan, and the lender can already revoke an unexpired offer by revoke_offer (lines 716-730) without migrating.
- Ruled out: replace_loan and replace_loan_lender delegate to the refinance facet 0x0c07266b7b9a22c2f678ed8bbc39ce325d663690, whose source is not in the dossier; it was not read. It also takes a new lender's signed offer and is another entry path, not an exit.
- Ruled out: the KYC validations are checked by the separate validator 0x87256242c6628b3627f3d96a6c8c567ce94ed2f1, a different signer and a different row.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
