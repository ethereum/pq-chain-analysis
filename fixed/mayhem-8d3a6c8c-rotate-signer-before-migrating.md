---
id: mayhem-8d3a6c8c-rotate-signer-before-migrating
format: 2
title: 'Mayhem: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist sale is off. If the owner turns it on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf'
  name: Mayhem
  code: verified
  code_url: https://etherscan.io/address/0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x18a3443b2f9646582ce52f1d6d8bddb1d2716bb5'
value:
  usd: 635
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf'
  file: contracts/Mayhem.sol
  line: 82
  has: return msgHash.toEthSignedMessageHash().recover(signature) == _signerAddress;
  says: _validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf'
  file: contracts/Mayhem.sol
  line: 109
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x18a3443b2f9646582ce52f1d6d8bddb1d2716bb5'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf'
  file: 'contracts/Mayhem.sol'
  line: 136
  has: 'require(whitelistActive, ''WHITELIST_NOT_ACTIVE'');'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf'
  fn: 'whitelistActive()(bool)'
  is: false
  says: 'At the block whitelistActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf'
  file: 'contracts/Mayhem.sol'
  lines:
  - 96
  - 97
  has: 'function setWhitelistActive(bool active) external onlyOwner {'
  says: 'The owner can turn it on with setWhitelistActive'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf'
  fn: 'owner()(address)'
  is: '0x18a3443b2f9646582ce52f1d6d8bddb1d2716bb5'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(whitelistActive, ''WHITELIST_NOT_ACTIVE'');') that fails at the block ( fn: 'whitelistActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setWhitelistActive(bool active) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "3b8efd68b1cc693fdfb43bb267471cea0147b44aeaf20b7228bbcd350d842336"
related: []
---

## What happens

Mayhem checks the signer's ECDSA signature for whitelist mints, but the whitelist sale is off. The owner can turn it on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validSignature](https://etherscan.io/address/0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setWhitelistActive](https://etherscan.io/address/0x8d3a6c8c8c511d3e904c8a9b9a0eeec88d738ccf#code) change the signer and turn the whitelist sale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x18a3…6bb5](https://etherscan.io/address/0x18a3443b2f9646582ce52f1d6d8bddb1d2716bb5), an account without code.

## Reviewer notes

### Mechanism

_validSignature (contracts/Mayhem.sol, line 80) recovers a signer on line 82 and tests it on line 82 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Mayhem.sol, line 109) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistActive() is false, so whitelistMint, the signed entry, reverts at line 136. The owner, an account without code that has sent transactions, can turn it on with setWhitelistActive (line 96); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
