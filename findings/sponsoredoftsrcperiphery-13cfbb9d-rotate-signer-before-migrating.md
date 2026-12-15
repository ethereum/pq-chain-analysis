---
id: sponsoredoftsrcperiphery-13cfbb9d-rotate-signer-before-migrating
format: 2
title: Quote signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Quotes are accepted only from one stored key; the owner can replace it before that account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564'
  name: SponsoredOFTSrcPeriphery
  code: verified
  code_url: https://etherscan.io/address/0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c45f70b1d9a7a6d1984daccad74d0e973b73f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  line: 212
  has: QuoteSignLib.isSignatureValid($.signer, quote.signedParams, signature)
  says: the quote signature is checked against the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564'
  file: contracts/periphery/mintburn/sponsored-oft/QuoteSignLib.sol
  lines:
  - 55
  - 61
  has: return recoverSigner(p, signature) == expectedSigner;
  says: validity is the ECDSA-recovered address equal to the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: recoverfn
  source: '0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564'
  file: contracts/periphery/mintburn/sponsored-oft/QuoteSignLib.sol
  lines:
  - 46
  - 52
  has: return digest.recover(signature);
  says: recoverSigner returns the address recovered from the digest and signature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564'
  file: contracts/periphery/mintburn/sponsored-oft/SponsoredOFTSrcPeriphery.sol
  lines:
  - 226
  - 228
  has: function setSigner(address _newSigner) external onlyOwner {
  says: setSigner replaces the stored signer and only the owner may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564'
  fn: owner()(address)
  args: []
  is: '0x4c45F70B1d9a7A6D1984daccAd74D0E973B73F01'
  says: owner() reads this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564'
  fn: signer()(address)
  args: []
  is: '0xDDB199Ca909901299aDcAB370C3C8212cea80AFE'
  says: the stored signer reads this address
  for:
  - what
- id: signercode
  code: '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signernonce
  nonce: '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x13cfbb9d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a deposit needs a quote whose signature recovers to the stored signer, which
    the owner (a Safe) replaces with setSigner; the refuter agreed with no objections; the reviewer''s first rejection
    (no source check of the recovery body, a wording that implied the path is live) was fixed by the author afterwards.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateQuote (SponsoredOFTSrcPeriphery.sol:212) checks the stored signer via ECDSA recover (QuoteSignLib.sol:46-61); setSigner (226-228) is onlyOwner; owner and signer reads match."
  claims: "a373bb6d2ecceca16cb64311f7829e8c33baaf1a2c15219b198fc0f3b6c1f645"
related: []
---

## What happens

A deposit needs a quote whose signature recovers to the stored signer. An account that takes real code stops being recovered; the owner can replace the signer.

## Evidence

- [Deposit validation](https://etherscan.io/address/0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564#code) checks the quote signature against the stored signer.
- [setSigner](https://etherscan.io/address/0x13cfbb9d894e98f40f978b184eb7bb1fe6c2f564#code) is owner-only and replaces the stored signer.

## Reviewer notes

### Mechanism

verify: validation compares the recovered address with the stored signer. recoverfn: recoverSigner recovers it from the digest and signature. recover: validity is that address equal to the expected one. setter: setSigner is owner-only. owner: owner() reads an address. signer, signercode, signernonce: the stored signer has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The signer account has no code and has sent no transaction (signercode, signernonce).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
