---
id: baporchestrator-b53a7d68-rotate-signer-before-migrating
format: 2
title: 'BAPOrchestrator: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: BAPGenesis now accepts another orchestrator. If its owner points it back, a signer with real code breaks buys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd'
  name: BAPOrchestrator
  code: verified
  code_url: https://etherscan.io/address/0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd#code
  copies: 1
  admin: '0x3b6e43e88464d4faf423fca72b3116ce0277e069'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistedAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd'
  file: contracts/NewBAPOrchestrator.sol
  line: 414
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd'
  file: contracts/NewBAPOrchestrator.sol
  line: 416
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd'
  file: contracts/NewBAPOrchestrator.sol
  line: 155
  has: function setWhitelistedAddress
  says: setWhitelistedAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd'
  fn: secret()(address)
  is: '0xb1bbe302bb74f45564258a8eb00e7852230a33ff'
  says: The signer it keeps in storage is 0xb1bbe302bb74f45564258a8eb00e7852230a33ff at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb1bbe302bb74f45564258a8eb00e7852230a33ff'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-call
  source: '0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd'
  file: 'contracts/NewBAPOrchestrator.sol'
  line: 249
  has: 'bapGenesis.breedBulls(bull1, bull2);'
  says: 'buyIncubator, the signed entry, calls BAPGenesis''s breedBulls'
  for:
  - what
  - justification
  - notes
- id: genesis
  call: '0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd'
  fn: 'bapGenesisAddr()(address)'
  is: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  says: 'The BAPGenesis it calls is 0x2cf6…8819'
  for:
  - what
  - evidence-2
  - notes
- id: guard-condition
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: 'contracts/BAPGenesis.sol'
  lines:
  - 54
  - 57
  has: 'orchestrator == _msgSender(),'
  says: 'breedBulls accepts only BAPGenesis''s orchestrator'
  for:
  - what
  - justification
  - notes
- id: guard-modifier
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: 'contracts/BAPGenesis.sol'
  lines:
  - 79
  - 81
  has: 'onlyOrchestrator'
  says: 'breedBulls carries onlyOrchestrator'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  call: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  fn: 'orchestrator()(address)'
  is: '0x4afd163f281ed126cb07eaf99f52d8a083e135e3'
  says: 'At the block BAPGenesis''s orchestrator is 0x4afd…35e3, not this contract'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: 'contracts/BAPGenesis.sol'
  line: 228
  has: 'function setOrchestrator(address newOrchestrator) external onlyOwner {'
  says: 'BAPGenesis''s owner can point it back with setOrchestrator'
  for:
  - what
  - evidence-2
  - notes
- id: genesis-owner
  call: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  fn: 'owner()(address)'
  is: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  says: 'BAPGenesis''s owner is 0x3689…71c2'
  for:
  - what
  - evidence-2
  - notes
- id: genesis-owner-code
  code: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  is: 'empty'
  says: 'BAPGenesis''s owner is an account without code'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The node and the source settle every claim: line 414 calls ecrecover, line 416 compares the result with secret, and the onlyOwner setWhitelistedAddress at line 155 sets it; secret() is 0xb1bb\u202633ff, with no code."
  claims: "45f5c963319bac340fad3771c9dd1300f0a6f54ef80d9fb906cb15219a64e972"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: buyIncubator, the signed entry, calls BAPGenesis's breedBulls; breedBulls accepts only BAPGenesis's orchestrator; At the block BAPGenesis's orchestrator is 0x4afd\u202635e3, not this contract; BAPGenesis's owner can point it back with setOrchestrator; BAPGenesis's owner is 0x3689\u202671c2. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "62a361bc66881a3c790aaaf3c7d3817a0ee6059dd641ae35be2ecb7c85d82270"
related: []
---

## What happens

NewBAPOrchestrator checks the signer's ECDSA signature for incubator buys, but each buy calls BAPGenesis, which now accepts only another orchestrator. Its owner can point it back; then a signer that takes real code breaks buys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistedAddress](https://etherscan.io/address/0xb53a7d681ae5bec68d4540a93c95f9d49e7e1dcd#code) changes the signer, and only the owner can call it; [BAPGenesis](https://etherscan.io/address/0x2cf6be9aac1c7630d5a23af88c28275c70eb8819#code) now accepts another orchestrator, and its owner can point it back.
- The signer at the block is [0xb1bb…33ff](https://etherscan.io/address/0xb1bbe302bb74f45564258a8eb00e7852230a33ff), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/NewBAPOrchestrator.sol, line 389) recovers a signer on line 414 and tests it on line 416 against the signer it keeps in storage (secret() returns 0xb1bbe302bb74f45564258a8eb00e7852230a33ff). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistedAddress (contracts/NewBAPOrchestrator.sol, line 155) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buyIncubator, the signed entry, calls bapGenesis.breedBulls (line 249), which accepts only BAPGenesis's orchestrator (BAPGenesis.sol, lines 54-57), now 0x4afd…35e3, so every buy reverts. BAPGenesis's owner, an account without code that has sent transactions, can point it back with setOrchestrator (BAPGenesis.sol, line 228); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and who can reopen it; migration notice and rating stand.
