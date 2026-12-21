---
id: s2ticket-e8d86c21-rotate-signer-before-migrating
format: 2
title: 'S2Ticket: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'AllowlistMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8d86c216439a50eba1ea01007addfde17fd471f'
  name: S2Ticket
  code: verified
  code_url: https://etherscan.io/address/0xe8d86c216439a50eba1ea01007addfde17fd471f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x96c80ab80a920efd32485bc2fb9dfec601f357e6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 34
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe8d86c216439a50eba1ea01007addfde17fd471f'
  file: contracts/S2.sol
  line: 45
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe8d86c216439a50eba1ea01007addfde17fd471f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe8d86c216439a50eba1ea01007addfde17fd471f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe8d86c216439a50eba1ea01007addfde17fd471f'
  file: contracts/S2.sol
  line: 97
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
  source: '0xe8d86c216439a50eba1ea01007addfde17fd471f'
  file: 'S2.sol'
  line: 65
  has: 'require(allowlistOpen, "Private sale not open");'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe8d86c216439a50eba1ea01007addfde17fd471f'
  fn: 'allowlistOpen()(bool)'
  is: false
  says: 'allowlistOpen at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe8d86c216439a50eba1ea01007addfde17fd471f'
  file: 'S2.sol'
  lines: [93, 94]
  has: 'function toggleAllowlist() external onlyOwner { allowlistOpen = !allowlistOpen;'
  says: 'the owner can turn it on with toggleAllowlist'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe8d86c216439a50eba1ea01007addfde17fd471f'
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
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (allowlistOpen() read; S2.sol:65); the owner can reopen it with toggleAllowlist (line 93); recovery against the signer, no 1271 selector."
  claims: "2090e198fb548e3b4982157cef4db6d04da5d2a9669777dfff6c5a510e93e821"
related: []
---

## What happens

S2Ticket's allowlistMint checks the stored signer's ECDSA signature, and at the block allowlistMint is shut: allowlistOpen is off. The owner can turn it on; then a signer that takes real code breaks allowlistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xe8d86c216439a50eba1ea01007addfde17fd471f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleAllowlist](https://etherscan.io/address/0xe8d86c216439a50eba1ea01007addfde17fd471f#code) change the signer and reopen allowlistMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xa2ae…25f3](https://etherscan.io/address/0xa2ae2a63306f9410b341b82789a119f80a8f25f3), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/S2.sol, line 44) recovers a signer on line 45 and tests it on line 45 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/S2.sol, line 97) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistOpen() is false at the block, so allowlistMint reverts (line 65). The owner, an account without code that has sent transactions, can turn it on with toggleAllowlist (line 93); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
