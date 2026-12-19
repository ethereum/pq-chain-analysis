---
id: hunkyheroes-3197314b-rotate-signer-before-migrating
format: 2
title: 'HunkyHeroes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the team reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  name: HunkyHeroes
  code: verified
  code_url: https://etherscan.io/address/0x3197314b6fe911e0f5f26193ddd161e1bfd18280#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMsgSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  file: contracts/HunkyHeroes.sol
  line: 287
  has: address recoveredSigner = ECDSA.recover(ethHash, _sig);
  says: legitSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  file: contracts/HunkyHeroes.sol
  line: 288
  has: return (recoveredSigner == msgSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  file: contracts/HunkyHeroes.sol
  line: 200
  has: function setMsgSigner
  says: setMsgSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  fn: msgSigner()(address)
  is: '0x2498281f2f30a5aef5de4411dad21978eab969d2'
  says: The signer it keeps in storage is 0x2498281f2f30a5aef5de4411dad21978eab969d2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2498281f2f30a5aef5de4411dad21978eab969d2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  file: 'HunkyHeroes.sol'
  line: 62
  has: 'require(presaleLive == true, "Presale is not live");'
  says: 'herolistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleLive at the block: herolistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  file: 'HunkyHeroes.sol'
  lines: [183, 184]
  has: 'function togglePresale() public onlyTeam { presaleLive = !presaleLive;'
  says: 'the team can turn it on with togglePresale'
  for: [what, evidence-2, notes]
- id: shut-team
  call: '0x3197314b6fe911e0f5f26193ddd161e1bfd18280'
  fn: 'teamMap(address)(bool)'
  args: ['0x2498281f2f30a5aef5de4411dad21978eab969d2']
  is: true
  says: 'the deployer is on the team'
  for: [what, notes]
- id: shut-team-code
  code: '0x2498281f2f30a5aef5de4411dad21978eab969d2'
  is: 'empty'
  says: 'that team member is an account without code'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: legitSigner compares ECDSA.recover to stored msgSigner (lines 287-288), no 1271 selector; setMsgSigner (line 200) is onlyTeam and signer 0x2498\u202669d2, a codeless live key, is a team member."
  claims: "e5630688f7d8eaf2ba869aa0b2c6df74f10cad225b95e2cd2f67cb50b5ce6cc4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: herolistMint is shut at the block (presaleLive() read; HunkyHeroes.sol:62); the team can reopen it with togglePresale (line 183); recovery against the signer, no 1271 selector."
  claims: "9b11b8daf23e2b48a93a0484ad7d95d8c76f1bb68caec556264f56837d88f16f"
related: []
---

## What happens

HunkyHeroes's herolistMint checks the stored signer's ECDSA signature, and at the block herolistMint is shut: the presale is off. The team can turn it on; then a signer that takes real code breaks herolistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [legitSigner](https://etherscan.io/address/0x3197314b6fe911e0f5f26193ddd161e1bfd18280#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMsgSigner and togglePresale](https://etherscan.io/address/0x3197314b6fe911e0f5f26193ddd161e1bfd18280#code) change the signer and reopen herolistMint, which is shut at the block.
- The signer at the block is [0x2498…69d2](https://etherscan.io/address/0x2498281f2f30a5aef5de4411dad21978eab969d2), an account without code.

## Reviewer notes

### Mechanism

legitSigner (contracts/HunkyHeroes.sol, line 274) recovers a signer on line 287 and tests it on line 288 against the signer it keeps in storage (msgSigner() returns 0x2498281f2f30a5aef5de4411dad21978eab969d2). Neither isValidSignature selector is in the code, so that account is never asked. setMsgSigner (contracts/HunkyHeroes.sol, line 200) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleLive() is false, so herolistMint reverts in presaleIsLive (line 62). A team member can turn it on with togglePresale (line 183); the deployer 0x2498…69d2, an account without code that has sent transactions, is one. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
