---
id: youtubeuniversity-adb855d1-rotate-signer-before-migrating
format: 2
title: 'YouTubeUniversity: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signature check is off at the block. The owner or developer can turn it on; a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  name: YouTubeUniversity
  code: verified
  code_url: https://etherscan.io/address/0xadb855d1b107af999999efe40e7323ab72e90a50#code
  copies: 1
  admin: '0x0eb13144843d8399a9a1f4edf8a97f43edd915df'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  file: contract/src/SignedMinting/SignedMinting.sol
  line: 36
  has: address _signer = messageHash.recover(signature);
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  file: contract/src/SignedMinting/SignedMinting.sol
  line: 37
  has: return mintingSigner == _signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  file: contract/src/YouTubeUniversity.sol
  line: 118
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  fn: mintingSigner()(address)
  is: '0x70b1be4eb9f0ee28e66e1199d83619fae2f25295'
  says: The signer it keeps in storage is 0x70b1be4eb9f0ee28e66e1199d83619fae2f25295 at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0x70b1be4eb9f0ee28e66e1199d83619fae2f25295'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: sig-condition
  source: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  file: contract/src/YouTubeUniversity.sol
  line: 72
  has: require(!signatureRequired || validateSignature(_signature, _to));
  says: mint checks the signature only when signatureRequired is set
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sig-off
  call: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  fn: signatureRequired()(bool)
  is: false
  says: the signature check is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-state
  call: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  fn: saleState()(uint8)
  is: 2
  says: the sale is public at the block, so mint runs without a signature
  for:
  - what
  - notes
- id: sig-setter
  source: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  file: contract/src/YouTubeUniversity.sol
  lines:
  - 107
  - 111
  has: function setSignatureRequired(bool _signatureRequired) public onlyAuthorized { signatureRequired = _signatureRequired;
  says: setSignatureRequired turns the check on or off
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: authorized
  source: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  file: contract/src/YouTubeUniversity.sol
  lines:
  - 162
  - 165
  has: function checkAuthorized() private view { require( _msgSender() == owner() || _msgSender() == developer,
  says: only the owner or the developer passes onlyAuthorized
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  fn: owner()(address)
  is: '0x0eb13144843d8399a9a1f4edf8a97f43edd915df'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x0eb13144843d8399a9a1f4edf8a97f43edd915df'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x0eb13144843d8399a9a1f4edf8a97f43edd915df'
  min: 1
  says: the owner's account has sent transactions, so it can turn the check on
  for:
  - what
  - action
  - notes
- id: developer
  call: '0xadb855d1b107af999999efe40e7323ab72e90a50'
  fn: developer()(address)
  is: '0x73765d2afb34033f8376ed93fc7c0f9bb89c0b81'
  says: the developer at the block
  for:
  - what
  - evidence-3
  - notes
- id: developer-code
  code: '0x73765d2afb34033f8376ed93fc7c0f9bb89c0b81'
  is: empty
  says: the developer is an account without code
  for:
  - evidence-3
  - notes
- id: developer-live
  nonce: '0x73765d2afb34033f8376ed93fc7c0f9bb89c0b81'
  min: 1
  says: the developer's account has sent transactions
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (YouTubeUniversity.sol:72) checks the stored signer's ECDSA signature only when signatureRequired is set; it is false at the block, and owner/developer can set it and setMintSigner"
  claims: "63fdf5ba335f63f0124ac7946647fc40fce84b2a2de533ac7c710bec9c904d2c"
related: []
---

## What happens

YouTubeUniversity can require the stored signer's ECDSA signature for mints, but at the block it does not: signatureRequired is off, so mint takes no signature. The owner or developer can turn it on; then a signer that takes real code breaks mints. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xadb855d1b107af999999efe40e7323ab72e90a50#code) checks a signature only when signatureRequired is set, then recovers it with ECDSA against the stored signer; the code never asks that account.
- [setSignatureRequired and setMintSigner](https://etherscan.io/address/0xadb855d1b107af999999efe40e7323ab72e90a50#code) turn the check on and replace the signer; only the owner or the developer can call them.
- signatureRequired is false at the block; the owner [0x0eb1…15df](https://etherscan.io/address/0x0eb13144843d8399a9a1f4edf8a97f43edd915df) and the developer [0x7376…0b81](https://etherscan.io/address/0x73765d2afb34033f8376ed93fc7c0f9bb89c0b81) have no code.

## Reviewer notes

### Mechanism

validateSignature (contract/src/SignedMinting/SignedMinting.sol, line 30) recovers a signer on line 36 and tests it on line 37 against the signer it keeps in storage (mintingSigner() returns 0x70b1be4eb9f0ee28e66e1199d83619fae2f25295). Neither isValidSignature selector is in the code, so that account is never asked. _setMintingSigner (contract/src/SignedMinting/SignedMinting.sol, line 18) writes it, called by setMintSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint requires !signatureRequired || validateSignature(_signature, _to) (line 72), and signatureRequired() is false at the block while saleState() is 2 (public), so mint runs without a signature. The owner and the developer, accounts without code that have sent transactions, can set it with setSignatureRequired (line 107, onlyAuthorized: owner or developer, line 162); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#520) states the signature check that is off and the owner's or developer's way to turn it on; migration notice and rating stand.
