---
id: contract-c9ee081c-rotate-signer-before-migrating
format: 2
title: Market's price signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Quotes stop verifying once the signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  code: bytecode
  code_url: https://etherscan.io/address/0xc9ee081ca544dd69382bac08f72c1fb03af77aa4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd46239da5d7839a309bc05bea1d17df80ed3958a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the price signer with setPriceSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  has: 82805260015afa1561237857
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  has: 5b6004546001600160a01b0390811691160361153057
  says: the recovered address is compared with the address in slot 4, and a mismatch jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  has: 5b635cd5d23360e01b60005260046000fd
  says: the mismatch target reverts with BadSignature()
  for:
  - evidence-1
  - what
- id: signer
  call: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  fn: priceSigner()(address)
  is: '0xed67913313ebb647bba5d1a2e7e652dc2a5f0d30'
  says: the stored price signer at the block
  for:
  - what
- id: signer-code
  code: '0xed67913313ebb647bba5d1a2e7e652dc2a5f0d30'
  is: empty
  says: the price signer's account has no code yet
  for:
  - notes
- id: setter
  bytecode: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  has: 5b6003546001600160a01b031633036102e3576001600160a01b03168015610d5657600480546001600160a01b031916919091179055
  says: setPriceSigner requires the caller to be the owner in slot 3 and writes a non-zero new signer into slot
    4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-fn
  selector: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  fn: setPriceSigner(address)
  says: the code has setPriceSigner
  for:
  - notes
- id: owner
  call: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  fn: owner()(address)
  is: '0xd46239da5d7839a309bc05bea1d17df80ed3958a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xd46239da5d7839a309bc05bea1d17df80ed3958a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xd46239da5d7839a309bc05bea1d17df80ed3958a'
  is: 53
  says: the owner has sent transactions, so it is live
  for:
  - notes
- id: no-1271
  bytecode: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: window-count
  call: '0xc9ee081ca544dd69382bac08f72c1fb03af77aa4'
  fn: windowCount()(uint256)
  is: 0
  says: no market window has been created at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9ee081c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified price-window market: every signed path compares the ECDSA-recovered signer with the
    priceSigner in slot 4, no ERC-1271 path; the owner, a live account, can replace it with setPriceSigner. A key-rotation
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed; it notes the code pulls user
    deposits, so whose stays an open question on this candidate.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "321c26620b28016f2262c322a52e146b21a26d867f6eae86a7426d914cfc4a58"
related: []
---

## What happens

This market accepts a price quote when the stored price signer signed it, recovering the signer with ECDSA, and reverts otherwise. If that account takes real code, quotes fail until the owner sets a new signer; an EIP-7702 delegation keeps working. No window has been opened yet.

## Evidence

- The [deployed code](https://etherscan.io/address/0xc9ee081ca544dd69382bac08f72c1fb03af77aa4#code) recovers the quote's signer with ECDSA and reverts with BadSignature unless it is the stored price signer.
- Its [setPriceSigner](https://etherscan.io/address/0xc9ee081ca544dd69382bac08f72c1fb03af77aa4#code) lets the owner, an account without code, store a new price signer.

## Reviewer notes

### Mechanism

Unverified bytecode (EIP-712 domain ShortWindowMarket). A quote digest is recovered through OpenZeppelin-style ECDSA.recover: the precompile is called with all remaining gas (0x2a3c: PUSH1 0x01 GAS STATICCALL), a zero result reverts ECDSAInvalidSignature. The recovered address is compared with the low 160 bits of slot 4 (priceSigner(), packed with maxQuoteAge) at two sites, 0x137f (on the 0x042ac486 path, slot 4 loaded at 0x1288) and 0x2305 (a shared helper reached from two other signed entry points); a mismatch jumps to 0x1530, which reverts BadSignature(). setPriceSigner(address) at 0x0d06 requires CALLER == slot 3 (owner), a non-zero argument, and writes slot 4's address bits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the code makes one STATICCALL, the recovery.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a dead setter: the owner is an account without code that has sent 53 transactions; the price signer has no code and has sent none.
- Ruled out: the latest traced transactions (2026-10-23) are owner configuration calls (setPlatformWallet and selector 0x6767355f) with no recovery; no signed use was seen.

### Questions

- Who holds the price signer key 0xed67913313ebb647bba5d1a2e7e652dc2a5f0d30 (the team or a separate quote service)?
- Which token or asset do users stake into windows, and so whose money depends on the quotes (users, operator or mixed)? The code transfers ERC-20 tokens, but the token address was not traced in the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
