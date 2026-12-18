---
id: carbonnft-50987200-rotate-signer-before-migrating
format: 2
title: Signed mint approvals are checked against a verifier the owner can change
status: confirmed
severity: INFORMATIONAL
justification: A stored verifier key signs approvals; the owner can replace it with setVerifier.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  name: CarbonNFT
  code: verified
  code_url: https://etherscan.io/address/0x50987200bb1bfb56939eb7b8965c3033d7e82cf8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x732ebd7b8c50a8e31eab04af774f4160c8c22dd6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 29
  has: contract CarbonNFT is
  says: the contract line names CarbonNFT
  for:
  - name
- id: sigfn
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 222
  has: function approveMintWithSignature(
  says: the signed function's header
  for:
  - what
- id: recover
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 249
  has: address signer = digest.recover(signature);
  says: the signer is recovered from the digest and signature
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 250
  has: if (signer != verifier) revert InvalidSignature();
  says: the recovered signer is compared with the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 382
  has: function setVerifier(address newVerifier) external onlyOwner {
  says: setVerifier is restricted to onlyOwner
  for:
  - justification
  - what
- id: assign
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 385
  has: verifier = newVerifier;
  says: setVerifier stores the new verifier
  for:
  - justification
  - what
- id: vcall
  call: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  fn: verifier()(address)
  is: '0x2C49BAe358c14cB0F4b2Eb8BdD468cCb11E88Ed8'
  says: the stored verifier at the block
  for:
  - what
- id: vcode
  code: '0x2c49bae358c14cb0f4b2eb8bdd468ccb11e88ed8'
  is: empty
  says: the verifier address has no code
  for:
  - what
- id: vnonce
  nonce: '0x2c49bae358c14cb0f4b2eb8bdd468ccb11e88ed8'
  is: 24
  says: the verifier address has sent 24 transactions
  for:
  - what
- id: owner
  call: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  fn: owner()(address)
  is: '0x732eBd7B8c50A8e31EAb04aF774F4160C8c22Dd6'
  says: the owner at the block
  for:
  - justification
- id: ocode
  code: '0x732ebd7b8c50a8e31eab04af774f4160c8c22dd6'
  is: empty
  says: the owner address has no code
  for:
  - notes
- id: using
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 31
  has: using ECDSA for bytes32;
  says: recover on bytes32 is the ECDSA library's
  for:
  - what
- id: direct
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 201
  has: function approveMint(
  says: approveMint header; the next lines require onlyVerifier and call _createApproval
  for:
  - what
- id: dguard
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 208
  has: ) external onlyVerifier {
  says: approveMint is restricted to onlyVerifier
  for:
  - what
- id: dcall
  source: '0x50987200bb1bfb56939eb7b8965c3033d7e82cf8'
  file: Mint_NFT.sol
  line: 209
  has: _createApproval(recipient, carbonType, tons, durationDays, tokenURI, expiry);
  says: approveMint creates the approval with no signature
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
- who: r-0x50987200, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A stored verifier key signs approvals; the owner can replace it with setVerifier.;
    the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: Mint_NFT.sol:249-250 recover/compare to verifier, :208-209 onlyVerifier approveMint, :382 onlyOwner setVerifier, verifier code empty and nonce 24."
  claims: "039b698e78c0495b9697f7148144db92e9884bde6b284a4cf6a76504b7d44498"
related: []
---

## What happens

approveMintWithSignature recovers the signer with ECDSA and requires it to equal the stored verifier. approveMint, restricted to onlyVerifier, makes the same approval with no signature. The verifier address has no code and has sent 24 transactions; setVerifier, restricted to onlyOwner, replaces it.

## Evidence

- [approveMintWithSignature](https://etherscan.io/address/0x50987200bb1bfb56939eb7b8965c3033d7e82cf8#code) compares the recovered address with the stored verifier.

## Reviewer notes

### Mechanism

Checks sigfn, using, recover and compare show the signed path; direct, dguard and dcall show the direct approveMint; vcall, vcode and vnonce read the current signer; setter, assign, owner and ocode show who replaces it.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
