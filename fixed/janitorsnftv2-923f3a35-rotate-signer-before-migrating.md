---
id: janitorsnftv2-923f3a35-rotate-signer-before-migrating
format: 2
title: 'JanitorsNFTV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  name: JanitorsNFTV2
  code: verified
  code_url: https://etherscan.io/address/0x923f3a35d00044d451b9bde610e800c11ee089eb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8cddc2dc479b460eaed6468c73c820a3f89f2d3'
value:
  usd: 51
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with configure before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  file: contracts/JanitorsNFTV2.sol
  line: 76
  has: 'require(signature.length > 0 && recoverSignerAddress(_msgSender(), signature) == authorizedSigner, "tx sender '
  says: presale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  file: contracts/JanitorsNFTV2.sol
  line: 40
  has: function configure
  says: configure changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  fn: authorizedSigner()(address)
  is: '0x1439bb6aa01238b5e2797f25feeaa06aa92e454c'
  says: The signer it keeps in storage is 0x1439bb6aa01238b5e2797f25feeaa06aa92e454c at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x1439bb6aa01238b5e2797f25feeaa06aa92e454c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  file: 'JanitorsNFTV2.sol'
  line: 75
  has: 'require(block.timestamp >= presaleStartTimestamp && block.timestamp < publicSaleStartTimestamp, "Presale minting is not available");'
  says: 'presale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  fn: 'publicSaleStartTimestamp()(uint256)'
  is: 1660068000
  says: 'publicSaleStartTimestamp at the block: presale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  file: 'JanitorsNFTV2.sol'
  lines: [40, 55]
  has: 'function configure('
  says: 'the owner can set new times with configure'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x923f3a35d00044d451b9bde610e800c11ee089eb'
  fn: 'owner()(address)'
  is: '0xa8cddc2dc479b460eaed6468c73c820a3f89f2d3'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale is shut at the block (publicSaleStartTimestamp() read; JanitorsNFTV2.sol:75); the owner can reopen it with configure (line 40); recovery against the signer, no 1271 selector."
  claims: "83ea9afd00da9d41a193f6e802995e78a2f6e194e30786959b006f12f88fc5e1"
related: []
---

## What happens

JanitorsNFTV2's presale checks the stored signer's ECDSA signature, and at the block presale is shut: the presale window ended in August 2022. The owner can set new times; then a signer that takes real code breaks presale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presale](https://etherscan.io/address/0x923f3a35d00044d451b9bde610e800c11ee089eb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [configure and configure](https://etherscan.io/address/0x923f3a35d00044d451b9bde610e800c11ee089eb#code) change the signer and reopen presale, which is shut at the block.
- The signer at the block is [0x1439…454c](https://etherscan.io/address/0x1439bb6aa01238b5e2797f25feeaa06aa92e454c), an account without code.

## Reviewer notes

### Mechanism

presale (contracts/JanitorsNFTV2.sol, line 74) recovers a signer on line 76 and tests it on line 76 against the signer it keeps in storage (authorizedSigner() returns 0x1439bb6aa01238b5e2797f25feeaa06aa92e454c). Neither isValidSignature selector is in the code, so that account is never asked. configure (contracts/JanitorsNFTV2.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleStartTimestamp() is 1660068000 (August 2022), which ends the presale, so presale reverts at line 75. The owner, an account without code that has sent transactions, can set new times with configure (line 40); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
