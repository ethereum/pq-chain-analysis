---
id: buycharactersphased-3b4232d5-rotate-signer-before-migrating
format: 2
title: 'BuyCharactersPhased: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is paused. If the owner starts phase one, a signer with real code breaks phase-one purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  name: BuyCharactersPhased
  code: verified
  code_url: https://etherscan.io/address/0x3b4232d50774cab12d3cc4bf87b8d7b113878d61#code
  copies: 1
  admin: '0x0c9960400c05861daaef5f95f083b81d3c593bc0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  file: contracts/Minters/BuyCharactersPhased.sol
  line: 115
  has: address signingAddress = messagehash.toEthSignedMessageHash().recover(signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  file: contracts/Minters/BuyCharactersPhased.sol
  line: 117
  has: return signingAddress == authority;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  file: contracts/Minters/BuyCharactersPhased.sol
  line: 124
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  file: 'contracts/Minters/BuyCharactersPhased.sol'
  line: 64
  has: 'if (currentPhase == PHASE.ONE)'
  says: buy, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  fn: 'currentPhase()(uint8)'
  is: 0
  says: At the block currentPhase() is 0, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  file: 'contracts/Minters/BuyCharactersPhased.sol'
  lines:
  - 142
  - 143
  has: 'function startPhaseOne() external onlyOwner {'
  says: The owner can start phase one with startPhaseOne
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x3b4232d50774cab12d3cc4bf87b8d7b113878d61'
  fn: 'owner()(address)'
  is: '0x0c9960400c05861daaef5f95f083b81d3c593bc0'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature recovers with ECDSA (line 115) and compares to stored authority (line 117), no 1271 selector; the owner can call setSigner (line 124), and the owner is a live account with no code."
  claims: "fede472022cd5c3ab8f3e9455bb8433ca0eabf6dead3015b6a5bdbb9a988ea90"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (currentPhase == PHASE.ONE)') that fails at the block ( fn: 'currentPhase()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function startPhaseOne() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "011be6d109702f33ac78dd0c3c89e138c1e4e599cb92156b24d2b41c0e5896c2"
related: []
---

## What happens

BuyCharactersPhased checks the signer's ECDSA signature for phase-one purchases, but the sale is paused. The owner can start phase one; then a signer that takes real code breaks phase-one purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x3b4232d50774cab12d3cc4bf87b8d7b113878d61#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and startPhaseOne](https://etherscan.io/address/0x3b4232d50774cab12d3cc4bf87b8d7b113878d61#code) change the signer and start phase one, while the sale is paused; only the owner can call them.

## Reviewer notes

### Mechanism

verifySignature (contracts/Minters/BuyCharactersPhased.sol, line 109) recovers a signer on line 115 and tests it on line 117 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Minters/BuyCharactersPhased.sol, line 124) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentPhase() is 0, PAUSED, so buy, the signed entry, reverts at line 64. The owner, an account without code that has sent transactions, can start phase one with startPhaseOne (line 142); the path is not closed for good. buy checks the signature only in phase one (line 66).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
