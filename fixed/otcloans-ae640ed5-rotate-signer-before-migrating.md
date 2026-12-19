---
id: otcloans-ae640ed5-rotate-signer-before-migrating
format: 2
title: OtcLoans quotes stop if the price signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A quote needs the stored price signer's ECDSA signature, and the owner can replace that key through
  the extension.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae640ed5a9ab33efe7f15c84cfa3a03bd918c499'
  name: OtcLoans
  code: verified
  code_url: https://etherscan.io/address/0x82115a96a1f2c2d0146f831cacba83c28f1d5b9b#code
  proxy_of: '0x82115a96a1f2c2d0146f831cacba83c28f1d5b9b'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate the price signer with proposeSigner and executeSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: quote-recover
  source: '0x82115a96a1f2c2d0146f831cacba83c28f1d5b9b'
  file: src/OtcLoansBase.sol
  line: 416
  has: address who = ecrecover(digest, v, r, s);
  says: the quote signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: quote-signer
  source: '0x82115a96a1f2c2d0146f831cacba83c28f1d5b9b'
  file: src/OtcLoansBase.sol
  line: 417
  has: if (who == address(0) || who != priceSigner) revert BadQuote();
  says: the recovery must equal the stored price signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-now
  call: '0xae640ed5a9ab33efe7f15c84cfa3a03bd918c499'
  fn: priceSigner()(address)
  is: '0xEb11C1D14592beF356fe550b1103DE9Fb67c4751'
  says: the price signer set at the block
  for:
  - notes
- id: ext-propose
  selector: '0xcc1f0017b3d7fb5a03da9748506dbc3703722db5'
  fn: proposeSigner(address)
  says: the extension carries the owner's first rotation step
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ext-execute
  selector: '0xcc1f0017b3d7fb5a03da9748506dbc3703722db5'
  fn: executeSigner(address)
  says: the extension carries the owner's second rotation step
  for:
  - action
  - evidence-2
  - what
- id: loan-count
  call: '0xae640ed5a9ab33efe7f15c84cfa3a03bd918c499'
  fn: loanCount()(uint256)
  is: 0
  says: no loan has been quoted at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ae640ed5-2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OtcLoans checks each quote with ecrecover against the stored priceSigner, and the owner replaces
    that key through the proxy''s extension in two steps (proposeSigner then executeSigner). PQ-17 migration notice,
    severity moved from the study''s LOW to INFORMATIONAL. Correction from the refuter: the key is not fixed by
    the constructor alone; the extension''s proposeSigner and executeSigner rotate it, so the action names them
    instead of an upgrade, and the card says loanCount is 0.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OtcLoansBase compares the quote recovery with priceSigner (lines 416-417), and the extension carries proposeSigner and executeSigner, the owner's two rotation steps."
  claims: "a9d8f3a1cd2c0902512bcfdeb6e7afd83d942a2d4cea5dcc0362638b6b5b971d"
related: []
---

## What happens

OtcLoans accepts a quote only when its signature recovers to the stored price signer; the owner can replace that key through the extension. If that key takes real code, every quote is refused until the owner rotates it; no loan has been quoted yet (loanCount is 0).

## Evidence

- [OtcLoansBase.sol](https://etherscan.io/address/0x82115a96a1f2c2d0146f831cacba83c28f1d5b9b#code) recovers the quote signature with ecrecover and refuses it unless it equals priceSigner.
- [The extension](https://etherscan.io/address/0xcc1f0017b3d7fb5a03da9748506dbc3703722db5#code) carries proposeSigner and executeSigner, the owner's two steps for replacing that key.

## Reviewer notes

### Mechanism

OtcLoansBase's quote check (lines 410-418) recovers the signer with ecrecover at line 416 and reverts BadQuote unless it equals priceSigner at line 417; priceSigner is set in the constructor (OtcLoans.sol line 47). The proxy's fallback runs the extension 0xcc1f0017b3d7fb5a03da9748506dbc3703722db5, whose code carries proposeSigner (0x3f8a2b2c) and executeSigner(address) (0xfcdc5d1f), so the owner replaces the key in two owner-only steps rather than by upgrading. At the block priceSigner is 0xEb11C1D14592beF356fe550b1103DE9Fb67c4751 and loanCount is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no way to rotate: the extension's proposeSigner and executeSigner give the owner a two-step replacement.
- Ruled out: a signature check on the signer's code: no ERC-1271 path exists in the source.
- Ruled out: a dead path: the quote check is on the live loan path of the proxy.
- Ruled out: a fault usable today: a quote only prices a loan the borrower takes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
