---
id: endemicexchange-6491f6f0-rotate-signer-before-migrating
format: 2
title: Approved signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The approved signer's signature is recovered with ECDSA; an owner function replaces it, so it can
  be rotated first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6491f6f0876d329baa8ccfc06970c70fc744148a'
  name: EndemicExchange
  code: verified
  code_url: https://etherscan.io/address/0xb2f37836f32adc00d7242371b22b22a150621d03#code
  proxy_of: '0xb2f37836f32adc00d7242371b22b22a150621d03'
  copies: 2
  family: 3c3e678e883ceae66bb97a8d5972d041
  upgradeable: 'yes'
  admin: '0xabf9bd38b968e6abba30736bb7ca93270fc023a0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the approved signer with updateConfiguration before moving that signer's account to real code.
evidence_level: source
checks:
- id: fin
  source: '0xb2f37836f32adc00d7242371b22b22a150621d03'
  file: contracts/exchange/mixins/auction/EndemicReserveAuction.sol
  line: 65
  has: _verifyApprovalSignature(v, r, s, auction, bid, info);
  says: finalizeReserveAuction calls the approval check
  for:
  - what
- id: recover
  source: '0xb2f37836f32adc00d7242371b22b22a150621d03'
  file: contracts/exchange/mixins/auction/EndemicReserveAuction.sol
  line: 181
  has: if (digest.recover(v, r, s) != approvedSigner) {
  says: the recovered address must equal approvedSigner
  for:
  - evidence-1
  - justification
  - what
- id: var
  source: '0xb2f37836f32adc00d7242371b22b22a150621d03'
  file: contracts/exchange/mixins/EndemicExchangeCore.sol
  line: 13
  has: address public approvedSigner;
  says: approvedSigner is a stored address
  for:
  - what
- id: setter
  source: '0xb2f37836f32adc00d7242371b22b22a150621d03'
  file: contracts/exchange/EndemicExchange.sol
  lines:
  - 43
  - 50
  has: function updateConfiguration(
  says: updateConfiguration sets the approved signer
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0xb2f37836f32adc00d7242371b22b22a150621d03'
  file: contracts/exchange/EndemicExchange.sol
  line: 47
  has: ) external onlyOwner {
  says: updateConfiguration is owner-only
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x6491f6f0876d329baa8ccfc06970c70fc744148a'
  fn: approvedSigner()(address)
  is: '0x4EE5655d7D10fd00a74E41b9A11E77b45cfd83a3'
  says: the stored signer at the block
  for:
  - what
- id: sigcode
  code: '0x4ee5655d7d10fd00a74e41b9a11e77b45cfd83a3'
  is: empty
  says: the signer's account holds no code
  for:
  - what
- id: signonce
  nonce: '0x4ee5655d7d10fd00a74e41b9a11e77b45cfd83a3'
  is: 112
  says: the signer's account has sent transactions
  for:
  - what
- id: owner
  call: '0x6491f6f0876d329baa8ccfc06970c70fc744148a'
  fn: owner()(address)
  is: '0x07B944877f088Fd88fd6d21081CFA2a193847eB9'
  says: the owner at the block
  for:
  - action
- id: set1
  source: '0xb2f37836f32adc00d7242371b22b22a150621d03'
  file: contracts/exchange/EndemicExchange.sol
  line: 49
  has: _updateExchangeConfiguration(_paymentManager, _approvedSigner);
  says: updateConfiguration passes the new approved signer to the internal setter
  for:
  - action
  - evidence-2
  - justification
- id: set2
  source: '0xb2f37836f32adc00d7242371b22b22a150621d03'
  file: contracts/exchange/mixins/EndemicExchangeCore.sol
  line: 138
  has: approvedSigner = _approvedSigner;
  says: the internal setter stores the new approvedSigner
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x6491f6f0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2/action: ''sets it'' (updateConfiguration assigns approvedSigner) is backed only by
    a check on the function header; add source checks on EndemicExchange.sol line 49 and EndemicExchangeCore.sol
    line 138 (wording/unproven) (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL card for the Endemic exchange: the signed path checks an approved signer
    set through updateConfiguration; the refuter objected only to a function name backed by its header alone, and
    the author added source checks on the setting lines.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (EndemicReserveAuction.sol:181) compares the ecrecover result with approvedSigner; updateConfiguration/onlyOwner/_updateExchangeConfiguration store it (set1, set2); signer has no code, nonce 112."
  claims: "46067f2e263747d99e67fd72d87d543237b71851803d21308049d064fcfe05bd"
related: []
---

## What happens

finalizeReserveAuction needs a signature that recovers to the stored approvedSigner. That signer's account holds no code and its nonce reads 112. If it takes real code, its signature stops being recovered.

## Evidence

- [The approval check](https://etherscan.io/address/0xb2f37836f32adc00d7242371b22b22a150621d03#code) compares the recovered address with approvedSigner.
- [updateConfiguration](https://etherscan.io/address/0xb2f37836f32adc00d7242371b22b22a150621d03#code) sets it and is restricted by onlyOwner.

## Reviewer notes

### Mechanism

recover compares the recovered address with approvedSigner; setter and guard show how approvedSigner is replaced; signer, sigcode, signonce read the signer's state. set1 and set2 show the new signer is stored.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The setter's owner is read by check owner; how that owner reaches the setter is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
