---
id: factorypresale-174d29b0-rotate-signer-before-migrating
format: 2
title: 'FactoryPresale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Presale is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  name: FactoryPresale
  code: verified
  code_url: https://etherscan.io/address/0x174d29b03527cc04763ff8342f97af82ce508de2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19c9d02d17e9e43ebb27918aabd6171374a0d0ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  file: FactoryPresale.sol
  line: 3973
  has: address signer = ECDSA.recover(digest, signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  file: FactoryPresale.sol
  line: 3974
  has: return signer == verifier;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  file: FactoryPresale.sol
  line: 3982
  has: function changeVerifier
  says: changeVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  fn: verifier()(address)
  is: '0x8fa8a73ab10dc19a36ff998d5a20c24332fed397'
  says: The signer it keeps in storage is 0x8fa8a73ab10dc19a36ff998d5a20c24332fed397 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8fa8a73ab10dc19a36ff998d5a20c24332fed397'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  file: FactoryPresale.sol
  line: 3922
  has: require(isPresaleActive, "Presale is not active");
  says: presale, through its activePresale modifier, runs only while the presale is on
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-off
  call: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  fn: isPresaleActive()(bool)
  is: false
  says: The presale is off at the block
  for:
  - what
  - evidence-3
  - notes
- id: presale-setter
  source: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  file: FactoryPresale.sol
  lines:
  - 3978
  - 3979
  has: function togglePresale() external onlyOwner { isPresaleActive = !isPresaleActive;
  says: The owner can turn the presale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  fn: owner()(address)
  is: '0x19c9d02d17e9e43ebb27918aabd6171374a0d0ee'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: sold
  call: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  fn: totalSold()(uint256)
  is: 245
  says: Presale tokens are left to sell
  for:
  - notes
- id: shut-condition
  source: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  file: 'FactoryPresale.sol'
  line: 3922
  has: 'require(isPresaleActive, "Presale is not active");'
  says: 'presale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: 'isPresaleActive at the block: presale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  file: 'FactoryPresale.sol'
  lines: [3978, 3979]
  has: 'function togglePresale() external onlyOwner { isPresaleActive = !isPresaleActive;'
  says: 'the owner can turn it on with togglePresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x174d29b03527cc04763ff8342f97af82ce508de2'
  fn: 'owner()(address)'
  is: '0x19c9d02d17e9e43ebb27918aabd6171374a0d0ee'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (FactoryPresale.sol:3973-3974) compares ECDSA.recover with the stored verifier, there is no 1271 path, changeVerifier (3982) is onlyOwner, and verifier 0x8fa8\u2026d397 has no code."
  claims: "1ec70d36da423516f2d96339b4562df9ab6cfa2f43b59569402b31e2e202731d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale needs isPresaleActive (FactoryPresale.sol:3922), which is false at the block; the owner can turn it on with togglePresale (line 3978)."
  claims: "104f44f571309a6a57da0c309a25e05f873286cc98782f3f8efe4dfbaf05efe1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale is shut at the block (isPresaleActive() read; FactoryPresale.sol:3922); the owner can reopen it with togglePresale (line 3978); recovery against the signer, no 1271 selector."
  claims: "fa003e7a36735a13b60a0b1ccdb559eff9cd8ca3f38138d0e0fae17612ad5e06"
related: []
---

## What happens

FactoryPresale's presale checks the stored signer's ECDSA signature, and at the block presale is shut: isPresaleActive is off. The owner can turn it on; then a signer that takes real code breaks presale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presale](https://etherscan.io/address/0x174d29b03527cc04763ff8342f97af82ce508de2#code) runs only while the presale is on, then recovers the signature with ECDSA against the stored signer.
- At the block isPresaleActive is off; the owner can turn it on with [togglePresale](https://etherscan.io/address/0x174d29b03527cc04763ff8342f97af82ce508de2#code).
- The presale is off; the owner is [0x19c9…d0ee](https://etherscan.io/address/0x19c9d02d17e9e43ebb27918aabd6171374a0d0ee), an account without code.

## Reviewer notes

### Mechanism

verifySignature (FactoryPresale.sol, line 3970) recovers a signer on line 3973 and tests it on line 3974 against the signer it keeps in storage (verifier() returns 0x8fa8a73ab10dc19a36ff998d5a20c24332fed397). Neither isValidSignature selector is in the code, so that account is never asked. changeVerifier (FactoryPresale.sol, line 3982) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false (line 3922). The owner, an account without code that has sent transactions, can turn it on with togglePresale (line 3978); totalSold() is 245, below the cap, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: isPresaleActive() is false at the block, so presale reverts (line 3922). The owner, an account without code that has sent transactions, can turn it on with togglePresale (line 3978); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale that is off and the owner's way to turn it on; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
