---
id: cardborgminter-bf10a1c5-rotate-signer-before-migrating
format: 2
title: 'CardborgMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist limit is reached. If the owner raises the limit, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  name: CardborgMinter
  code: verified
  code_url: https://etherscan.io/address/0xbf10a1c578aea818d27b5457817bc43ab22a1165#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf703f7d2d41124b00de6899869bc69798ae6be1c'
value:
  usd: 577
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  file: contracts/CardborgMinter.sol
  line: 95
  has: return recover(hashStruct, sig) == signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  file: contracts/CardborgMinter.sol
  line: 75
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  fn: signer()(address)
  is: '0x8b0b32ab1888b98f21819549c5c98cfb7c3ae330'
  says: The signer it keeps in storage is 0x8b0b32ab1888b98f21819549c5c98cfb7c3ae330 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x8b0b32ab1888b98f21819549c5c98cfb7c3ae330'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  file: 'contracts/CardborgMinter.sol'
  line: 57
  has: 'require(whitelistMinted < whitelistLimit, "Over Whitelist Limit");'
  says: whitelistMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  fn: 'whitelistMinted()(uint16)'
  is: 800
  says: At the block whitelistMinted() is 800, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  file: 'contracts/CardborgMinter.sol'
  lines:
  - 85
  - 86
  has: 'function setWhitelistLimit(uint16 _limit)  external onlyOwner {'
  says: The owner can raise the limit with setWhitelistLimit
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  fn: 'owner()(address)'
  is: '0xf703f7d2d41124b00de6899869bc69798ae6be1c'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: limit
  call: '0xbf10a1c578aea818d27b5457817bc43ab22a1165'
  fn: 'whitelistLimit()(uint16)'
  is: 800
  says: The whitelist limit is 800, so whitelistMinted has reached it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(whitelistMinted < whitelistLimit, \"Over Whitelist Limit\");') that fails at the block ( fn: 'whitelistMinted()(uint16)'  is: 800 ); the owner, an account without code, can reopen it ('function setWhitelistLimit(uint16 _limit)  external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "4c2a63a31ddd04f0183c77ccc405dded572c1ac202bbd9b2526365ab2a584fb7"
related: []
---

## What happens

CardborgMinter checks the signer's ECDSA signature for whitelist mints, but the whitelist limit is reached. The owner can raise the limit; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0xbf10a1c578aea818d27b5457817bc43ab22a1165#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setWhitelistLimit](https://etherscan.io/address/0xbf10a1c578aea818d27b5457817bc43ab22a1165#code) change the signer and raise the whitelist limit, which is reached; only the owner can call them.
- The signer at the block is [0x8b0b…e330](https://etherscan.io/address/0x8b0b32ab1888b98f21819549c5c98cfb7c3ae330), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/CardborgMinter.sol, line 93) recovers a signer on line 95 and tests it on line 95 against the signer it keeps in storage (signer() returns 0x8b0b32ab1888b98f21819549c5c98cfb7c3ae330). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/CardborgMinter.sol, line 75) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMinted() is 800, the limit, so whitelistMint, the signed entry, reverts at line 57. The owner, an account without code that has sent transactions, can raise the limit with setWhitelistLimit (line 85); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
