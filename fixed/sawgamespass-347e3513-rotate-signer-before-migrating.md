---
id: sawgamespass-347e3513-rotate-signer-before-migrating
format: 2
title: 'SAWGamesPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'AllowlistMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb'
  name: SAWGamesPass
  code: verified
  code_url: https://etherscan.io/address/0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x96c80ab80a920efd32485bc2fb9dfec601f357e6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 141
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb'
  file: contracts/SAW.sol
  line: 50
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb'
  file: contracts/SAW.sol
  line: 133
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa2ae2a63306f9410b341b82789a119f80a8f25f3'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb'
  file: 'SAW.sol'
  line: 101
  has: 'require(allowlistOpen, "Private sale not open");'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb'
  fn: 'allowlistOpen()(bool)'
  is: false
  says: 'allowlistOpen at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb'
  file: 'SAW.sol'
  lines: [129, 130]
  has: 'function toggleAllowlist() external onlyOwner { allowlistOpen = !allowlistOpen;'
  says: 'the owner can turn it on with toggleAllowlist'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb'
  fn: 'owner()(address)'
  is: '0x96c80ab80a920efd32485bc2fb9dfec601f357e6'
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
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (allowlistOpen() read; SAW.sol:101); the owner can reopen it with toggleAllowlist (line 129); recovery against the signer, no 1271 selector."
  claims: "7efa35adf9dffbc7735acdf3c961cc78dfd626cf26daeecaba29dfbc89f52fe6"
related: []
---

## What happens

SAWGamesPass's allowlistMint checks the stored signer's ECDSA signature, and at the block allowlistMint is shut: allowlistOpen is off. The owner can turn it on; then a signer that takes real code breaks allowlistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleAllowlist](https://etherscan.io/address/0x347e3513ca6d5118cb2df3bc386eade1e8f25ceb#code) change the signer and reopen allowlistMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xa2ae…25f3](https://etherscan.io/address/0xa2ae2a63306f9410b341b82789a119f80a8f25f3), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/SAW.sol, line 49) recovers a signer on line 50 and tests it on line 50 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/SAW.sol, line 133) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistOpen() is false at the block, so allowlistMint reverts (line 101). The owner, an account without code that has sent transactions, can turn it on with toggleAllowlist (line 129); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
