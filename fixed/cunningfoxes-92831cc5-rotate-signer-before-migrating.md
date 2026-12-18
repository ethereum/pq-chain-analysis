---
id: cunningfoxes-92831cc5-rotate-signer-before-migrating
format: 2
title: 'CunningFoxes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window is not open at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  name: CunningFoxes
  code: verified
  code_url: https://etherscan.io/address/0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0196873ada304a7bfb94ffd3db808c15f1fdfda3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  file: CunningFoxes.sol
  line: 2409
  has: recoverAddress(msg.sender, maxFreeMints, signature) == wlSigner,
  says: freeMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  file: CunningFoxes.sol
  line: 2470
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  fn: wlSigner()(address)
  is: '0xba755a81f0122ba0f88817f184c72e43361f0436'
  says: The signer it keeps in storage is 0xba755a81f0122ba0f88817f184c72e43361f0436 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xba755a81f0122ba0f88817f184c72e43361f0436'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  file: 'CunningFoxes.sol'
  line: 2407
  has: 'require(isPresaleActive(), "Pre sale not started");'
  says: 'freeMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: 'isPresaleActive at the block: freeMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  file: 'CunningFoxes.sol'
  lines: [2437, 2442]
  has: 'function setDates( uint256 _presaleStart, uint256 _saleStart, uint256 _saleEnd ) external onlyOwner { presaleStart = _presaleStart;'
  says: 'the owner can set new dates with setDates'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9'
  fn: 'owner()(address)'
  is: '0x0196873ada304a7bfb94ffd3db808c15f1fdfda3'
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
  note: "tools/verify_card.py, another model, from --prepare: freeMint is shut at the block (isPresaleActive() read; CunningFoxes.sol:2407); the owner can reopen it with setDates (line 2437); recovery against the signer, no 1271 selector."
  claims: "9c22f25f5625def393bca9d11cf30b21b1397dd9c39c80bc108f5242550da126"
related: []
---

## What happens

CunningFoxes's freeMint checks the stored signer's ECDSA signature, and at the block freeMint is shut: the presale window is not open. The owner can set new dates; then a signer that takes real code breaks freeMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [freeMint](https://etherscan.io/address/0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setDates](https://etherscan.io/address/0x92831cc5632f1f8fd4fc1754a86ae2f2e0dfeed9#code) change the signer and reopen freeMint, which is shut at the block.
- The signer at the block is [0xba75…0436](https://etherscan.io/address/0xba755a81f0122ba0f88817f184c72e43361f0436), an account without code.

## Reviewer notes

### Mechanism

freeMint (CunningFoxes.sol, line 2406) recovers a signer on line 2409 and tests it on line 2409 against the signer it keeps in storage (wlSigner() returns 0xba755a81f0122ba0f88817f184c72e43361f0436). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (CunningFoxes.sol, line 2470) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false at the block, so freeMint reverts (line 2407). The owner, an account without code that has sent transactions, can set new dates with setDates (line 2437); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
