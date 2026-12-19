---
id: janitorsnft-21485993-rotate-signer-before-migrating
format: 2
title: 'JanitorsNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  name: JanitorsNFT
  code: verified
  code_url: https://etherscan.io/address/0x21485993acfb771113eb7f436fa8f21bbe86282f#code
  copies: 2
  family: 584fa1bb4a588fc99eb10f0b664feaed
  upgradeable: 'no'
  admin: '0x5532c142d0ae733c5f2d29c15ffefa3eeab0ae88'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with configure before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  file: contracts/JanitorsNFT.sol
  line: 74
  has: 'require(signature.length > 0 && recoverSignerAddress(_msgSender(), signature) == authorizedSigner, "tx sender '
  says: presale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  file: contracts/JanitorsNFT.sol
  line: 40
  has: function configure
  says: configure changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  fn: authorizedSigner()(address)
  is: '0x968f9abbff02589c9efda1dcffe1afb5d386e4c2'
  says: The signer it keeps in storage is 0x968f9abbff02589c9efda1dcffe1afb5d386e4c2 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x968f9abbff02589c9efda1dcffe1afb5d386e4c2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  file: 'JanitorsNFT.sol'
  line: 73
  has: 'require(block.timestamp >= presaleStartTimestamp && block.timestamp < publicSaleStartTimestamp, "Presale minting is not available");'
  says: 'presale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  fn: 'publicSaleStartTimestamp()(uint256)'
  is: 0
  says: 'publicSaleStartTimestamp at the block: presale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  file: 'JanitorsNFT.sol'
  lines: [40, 53]
  has: 'function configure('
  says: 'the owner can set new times with configure'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x21485993acfb771113eb7f436fa8f21bbe86282f'
  fn: 'owner()(address)'
  is: '0x5532c142d0ae733c5f2d29c15ffefa3eeab0ae88'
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
  note: "tools/verify_card.py, another model, from --prepare: presale is shut at the block (publicSaleStartTimestamp() read; JanitorsNFT.sol:73); the owner can reopen it with configure (line 40); recovery against the signer, no 1271 selector."
  claims: "02ecf9525035006f7d7e08799f3ef7279cb85ade2b928dffe5a11386187bca3e"
related: []
---

## What happens

JanitorsNFT's presale checks the stored signer's ECDSA signature and is shut at the block: the presale window is empty, since the public sale start is zero. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [presale](https://etherscan.io/address/0x21485993acfb771113eb7f436fa8f21bbe86282f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [configure and configure](https://etherscan.io/address/0x21485993acfb771113eb7f436fa8f21bbe86282f#code) change the signer and reopen presale, which is shut at the block.
- The signer at the block is [0x968f…e4c2](https://etherscan.io/address/0x968f9abbff02589c9efda1dcffe1afb5d386e4c2), an account without code.

## Reviewer notes

### Mechanism

presale (contracts/JanitorsNFT.sol, line 72) recovers a signer on line 74 and tests it on line 74 against the signer it keeps in storage (authorizedSigner() returns 0x968f9abbff02589c9efda1dcffe1afb5d386e4c2). Neither isValidSignature selector is in the code, so that account is never asked. configure (contracts/JanitorsNFT.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleStartTimestamp() is 0, so presale reverts at line 73. The owner, an account without code that has sent transactions, can set new times with configure (line 40); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
