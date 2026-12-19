---
id: inception-2ba3acef-rotate-signer-before-migrating
format: 2
title: 'Inception: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The insider mint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  name: Inception
  code: verified
  code_url: https://etherscan.io/address/0x2ba3acef58bbb51916ef49ecbc64074c083b2440#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d125cf05a9c9485131e932fdb41b0679cea0d3b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  file: contracts/Inception.sol
  line: 271
  has: address _signerAddress = ECDSA.recover(signatureHash, signature);
  says: isSignatureValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  file: contracts/Inception.sol
  line: 272
  has: require(signerAddress == _signerAddress, "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  file: contracts/Inception.sol
  line: 200
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  fn: signerAddress()(address)
  is: '0x0cf9314c9a21252ab3c8945f56b40e14c0194969'
  says: The signer it keeps in storage is 0x0cf9314c9a21252ab3c8945f56b40e14c0194969 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x0cf9314c9a21252ab3c8945f56b40e14c0194969'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  file: 'Inception.sol'
  line: 53
  has: 'require(saleState == 1, "insider mint is not active");'
  says: 'insiderMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  fn: 'saleState()(uint256)'
  is: 4
  says: 'saleState at the block: insiderMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  file: 'Inception.sol'
  lines: [192, 193]
  has: 'function changeState(uint256 _saleState) external onlyOwner { saleState = _saleState;'
  says: 'the owner can set it with changeState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  fn: 'owner()(address)'
  is: '0x9d125cf05a9c9485131e932fdb41b0679cea0d3b'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x2ba3acef58bbb51916ef49ecbc64074c083b2440'
  file: 'Inception.sol'
  line: 69
  has: 'require(saleState == 2, "fellow mint is not active");'
  says: 'fellowMint, another signed entry, reverts unless this holds'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: insiderMint is shut at the block (saleState() read; Inception.sol:53); the owner can reopen it with changeState (line 192); recovery against the signer, no 1271 selector."
  claims: "802fde0bdbece2fc28ca70b1d33c170bb89f90846ac01fca966a90e328138d08"
related: []
---

## What happens

Inception's insiderMint checks the stored signer's ECDSA signature, and at the block insiderMint is shut: the insider mint is not the active state. The owner can set it; then a signer that takes real code breaks insiderMint. The signer can be replaced first.

## Evidence

- [isSignatureValid](https://etherscan.io/address/0x2ba3acef58bbb51916ef49ecbc64074c083b2440#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and changeState](https://etherscan.io/address/0x2ba3acef58bbb51916ef49ecbc64074c083b2440#code) change the signer and reopen insiderMint, which is shut at the block.
- The signer at the block is [0x0cf9…4969](https://etherscan.io/address/0x0cf9314c9a21252ab3c8945f56b40e14c0194969), an account without code.

## Reviewer notes

### Mechanism

isSignatureValid (contracts/Inception.sol, line 264) recovers a signer on line 271 and tests it on line 272 against the signer it keeps in storage (signerAddress() returns 0x0cf9314c9a21252ab3c8945f56b40e14c0194969). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/Inception.sol, line 200) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 4 at the block, so insiderMint reverts (line 53). The owner, an account without code that has sent transactions, can set it with changeState (line 192); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
