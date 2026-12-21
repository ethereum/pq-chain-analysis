---
id: crecodileminter-0ec7c9b2-rotate-signer-before-migrating
format: 2
title: 'CrecodileMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintPreSaleWithMetadataStrict is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  name: CrecodileMinter
  code: verified
  code_url: https://etherscan.io/address/0x0ec7c9b2eda7d3f82a8919029c369a019e2be268#code
  copies: 1
  admin: '0x582d2cc12e24de9b9bf81dc146df294eaa8daa8d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  file: contracts/PresaleMinter.sol
  line: 93
  has: address _recovered = _msg.recover(signature);
  says: mintPreSaleWithMetadataStrict recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  file: contracts/PresaleMinter.sol
  line: 94
  has: require(verifier == _recovered, "Bad signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  file: contracts/PresaleMinter.sol
  line: 52
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  fn: verifier()(address)
  is: '0x4973382b60d1a9c7800725c3ada3d0730a6a9ef5'
  says: The signer it keeps in storage is 0x4973382b60d1a9c7800725c3ada3d0730a6a9ef5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4973382b60d1a9c7800725c3ada3d0730a6a9ef5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  file: 'PresaleMinter.sol'
  line: 84
  has: 'require(isPreSaleActive, "Presale is closed");'
  says: 'mintPreSaleWithMetadataStrict reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  fn: 'isPreSaleActive()(bool)'
  is: false
  says: 'isPreSaleActive at the block: mintPreSaleWithMetadataStrict is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  file: 'PresaleMinter.sol'
  lines: [56, 57]
  has: 'function setPreSaleActive(bool _state) public onlyOwner { isPreSaleActive = _state;'
  says: 'the owner can turn it on with setPreSaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x0ec7c9b2eda7d3f82a8919029c369a019e2be268'
  fn: 'owner()(address)'
  is: '0x582d2cc12e24de9b9bf81dc146df294eaa8daa8d'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 93-94 compare the recovered signer with the stored verifier and there is no 1271 path. Only the owner can call setVerifier (line 52), and verifier 0x4973\u20269ef5 has no code."
  claims: "a9d9fe03e5184a24df24600909bcf51ff0605eda555643503232a51704baa4c0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPreSaleWithMetadataStrict is shut at the block (PresaleMinter.sol:84); the owner can reopen it with setPreSaleActive (line 56)."
  claims: "531ba9565cb86da69b56b62e1aea46d207a5d074ea980eb1e37a3fe34fa343dd"
related: []
---

## What happens

CrecodileMinter's mintPreSaleWithMetadataStrict checks the stored signer's ECDSA signature and is shut at the block: isPreSaleActive is off. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [mintPreSaleWithMetadataStrict](https://etherscan.io/address/0x0ec7c9b2eda7d3f82a8919029c369a019e2be268#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier and setPreSaleActive](https://etherscan.io/address/0x0ec7c9b2eda7d3f82a8919029c369a019e2be268#code) change the signer and reopen mintPreSaleWithMetadataStrict, which is shut at the block.
- The signer at the block is [0x4973…9ef5](https://etherscan.io/address/0x4973382b60d1a9c7800725c3ada3d0730a6a9ef5), an account without code.

## Reviewer notes

### Mechanism

mintPreSaleWithMetadataStrict (contracts/PresaleMinter.sol, line 83) recovers a signer on line 93 and tests it on line 94 against the signer it keeps in storage (verifier() returns 0x4973382b60d1a9c7800725c3ada3d0730a6a9ef5). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/PresaleMinter.sol, line 52) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPreSaleActive() is false at the block, so mintPreSaleWithMetadataStrict reverts (line 84). The owner, an account without code that has sent transactions, can turn it on with setPreSaleActive (line 56); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
