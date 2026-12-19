---
id: circlelinenft-225d3a61-rotate-signer-before-migrating
format: 2
title: 'CircleLineNFT: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'FreeMint is switched off at the block. If the owner reopens it, a signer with real code breaks it for good.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  name: CircleLineNFT
  code: verified
  code_url: https://etherscan.io/address/0x225d3a619c068ffe1ebd2940c268f0ad943dfd23#code
  copies: 1
  upgradeable: 'no'
  admin: '0x61e8dfcbde2a0fdcb70bf2f4c927d0f86d264151'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: contracts/CircleLineNFT.sol
  line: 75
  has: )).recover(_signature), "You are not in the Free Mint whitelist");
  says: freeMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: contracts/CircleLineNFT.sol
  line: 73
  has: 'require(_freeMintSignerAddress == keccak256(abi.encodePacked('
  says: the recovered address must be the signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: contracts/CircleLineNFT.sol
  line: 45
  has: '_freeMintSignerAddress = freeMintSignerAddress;'
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: 'CircleLineNFT.sol'
  line: 69
  has: 'require(!paused, "Transactions are paused");'
  says: 'freeMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: freeMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: 'CircleLineNFT.sol'
  lines: [134, 135]
  has: 'function setPaused(bool _status) external onlyOwner { paused = _status;'
  says: 'the owner can unpause it with setPaused'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  fn: 'owner()(address)'
  is: '0x61e8dfcbde2a0fdcb70bf2f4c927d0f86d264151'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-condition-2
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: 'CircleLineNFT.sol'
  line: 70
  has: 'require(preSaleActive, "Pre-Sale is not active");'
  says: 'freeMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag-2
  call: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  fn: 'preSaleActive()(bool)'
  is: false
  says: 'preSaleActive at the block: freeMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter-2
  source: '0x225d3a619c068ffe1ebd2940c268f0ad943dfd23'
  file: 'CircleLineNFT.sol'
  lines: [138, 139]
  has: 'function setPreSale(bool _status) external onlyOwner { preSaleActive = _status;'
  says: 'the owner can turn the pre-sale on with setPreSale'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: freeMint is shut at the block (paused() read; CircleLineNFT.sol:69); the owner can reopen it with setPaused (line 134); recovery against the signer, no 1271 selector."
  claims: "245dd1507d2f91d41d5dfc61c8e901501092438a7b0db5e4cb48ed6861e70eca"
- who: "parithosh:01a25aa1-836b, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeMint is shut by both flags (paused() true, preSaleActive() false, read on the node) and its signer is fixed at deployment (CircleLineNFT.sol:45, the only write), so the notice stands."
  claims: "a76e1c64d22588c8dfae4b46d8da9110acade5293735cb3f6bed082a66d1c8eb"
related: []
---

## What happens

CircleLineNFT's freeMint checks the ECDSA signature of a signer fixed at deployment and is shut at the block by two flags: the contract is paused and the pre-sale is off. The owner can reopen it; then a signer that takes real code breaks freeMint for good. EIP-7702 delegations still work.

## Evidence

- [freeMint](https://etherscan.io/address/0x225d3a619c068ffe1ebd2940c268f0ad943dfd23#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x225d3a619c068ffe1ebd2940c268f0ad943dfd23#code); the verified source has no function that writes it afterwards.
- At the block the contract is paused and the pre-sale is off; the owner can reopen freeMint with [setPaused](https://etherscan.io/address/0x225d3a619c068ffe1ebd2940c268f0ad943dfd23#code) and [setPreSale](https://etherscan.io/address/0x225d3a619c068ffe1ebd2940c268f0ad943dfd23#code).

## Reviewer notes

### Mechanism

freeMint (contracts/CircleLineNFT.sol, line 67) recovers a signer on line 75 and tests it on line 73 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _freeMintSignerAddress is written on line 45, at deployment; no other line of the verified source writes it, and the source holds no assembly, sstore or delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true and preSaleActive() is false at the block, so freeMint reverts (lines 69 and 70). The owner, an account without code that has sent transactions, can reopen it with setPaused (line 134) and setPreSale (line 138); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-09: a second reading of the #391 wording adds the pre-sale flag and finds the signer fixed at deployment; migration notice and rating stand.
