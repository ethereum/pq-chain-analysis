---
id: yearnv2product-501ace86-rotate-signer-before-migrating
format: 2
title: Claim signatures are checked against a stored set of signer addresses
status: candidate
severity: INFORMATIONAL
justification: Claims rest on a stored signer set; a signer moved to real code stops being recovered.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  name: YearnV2Product
  code: verified
  code_url: https://etherscan.io/address/0x501ace86502900ec5f3e6a011004b7b9d04b8941#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: cname
  source: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  file: contracts/products/YearnV2Product.sol
  line: 13
  has: contract YearnV2Product is BaseProduct {
  says: the contract declaration
  for:
  - name
- id: hdr
  source: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  file: contracts/products/BaseProduct.sol
  line: 296
  has: function submitClaim(
  says: the signed claim function header
  for:
  - what
- id: ecdsa
  source: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  file: contracts/products/BaseProduct.sol
  line: 313
  has: address signer = ECDSA.recover(hash, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  file: contracts/products/BaseProduct.sol
  line: 314
  has: require(_isAuthorizedSigner[signer], "invalid signature");
  says: the recovered address must be an authorized signer
  for:
  - evidence-1
  - justification
  - what
- id: addsig
  source: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  file: contracts/products/BaseProduct.sol
  line: 445
  has: function addSigner(address signer) external onlyGovernance {
  says: addSigner is guarded by onlyGovernance
  for:
  - justification
- id: rmsig
  source: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  file: contracts/products/BaseProduct.sol
  line: 456
  has: function removeSigner(address signer) external onlyGovernance {
  says: removeSigner is guarded by onlyGovernance
  for:
  - notes
- id: gov
  call: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  fn: governance()(address)
  is: '0xc47911f768c6fE3a9fe076B95e93a33Ed45B7B34'
  says: the governance address at the block
  for:
  - justification
- id: grant
  logs: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  topics:
  - '0x000000000000000000000000a32b8838ba639a1a8a70c149a924c8bc07d803a7'
  from: 13463687
  to: 13463687
  count: 1
  says: a SignerAdded event for this signer in that block
  for:
  - notes
- id: signer
  call: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  fn: isAuthorizedSigner(address)(bool)
  args:
  - '0xa32b8838ba639a1a8a70c149a924c8bc07d803a7'
  is: true
  says: that address is an authorized signer at the block
  for:
  - what
- id: scode
  code: '0xa32b8838ba639a1a8a70c149a924c8bc07d803a7'
  is: empty
  says: the signer has no code
  for:
  - what
- id: snonce
  nonce: '0xa32b8838ba639a1a8a70c149a924c8bc07d803a7'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: cover
  call: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  fn: activeCoverAmount()(uint256)
  is: 1800000000000000000
  says: active cover amount at the block
  for:
  - what
- id: pausedsrc
  source: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  file: contracts/products/BaseProduct.sol
  line: 374
  has: function paused() external view override returns (bool) {
  says: paused() header
  for:
  - what
- id: paused
  call: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: pmsrc
  source: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  file: contracts/products/BaseProduct.sol
  line: 379
  has: function policyManager() external view override returns (address) {
  says: policyManager() header
  for:
  - what
- id: pm
  call: '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  fn: policyManager()(address)
  is: '0x501ace5e9f058bb2e851675bb3fa104da6e3a22c'
  says: the product's policy manager address
  for:
  - what
- id: pactive
  call: '0x501ace5e9f058bb2e851675bb3fa104da6e3a22c'
  fn: productIsActive(address)(bool)
  args:
  - '0x501ace86502900ec5f3e6a011004b7b9d04b8941'
  is: true
  says: the policy manager reports this product active
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x501ace86, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims rest on a stored signer set; a signer moved to real code stops being
    recovered. (candidate); the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitClaim (BaseProduct.sol:296-314) recovers with ECDSA and requires _isAuthorizedSigner; paused false, productIsActive true, cover 1.8e18, signer no code nonce 0 all read."
  claims: "052f377c400921acb576a48001df6782c2accd0f402f87a90c9d81fbd171c9c9"
related: []
---

## What happens

submitClaim recovers a signature with ECDSA and requires an authorized signer. paused() reads false; the policy manager reports the product active; active cover reads 1.8e18. The signer read has no code and nonce 0.

## Evidence

- [submitClaim](https://etherscan.io/address/0x501ace86502900ec5f3e6a011004b7b9d04b8941#code) recovers the signer with ECDSA and checks it against the authorized signers.

## Reviewer notes

### Mechanism

ecdsa and auth: submitClaim recovers the signer and requires it in the authorized mapping. addsig and rmsig show the setter guards; gov reads governance. paused, pm, pactive and cover read the product's pause flag, its policy manager, that manager's productIsActive and the active cover. signer, scode and snonce read one authorized signer from the grant log.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 call appears at the recovery lines (ecdsa, auth); the card makes no claim about other paths.

### Questions

- Governance reads a contract address; how it reaches addSigner and removeSigner is not read.
- Whether an unexpired policy of this product exists is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
