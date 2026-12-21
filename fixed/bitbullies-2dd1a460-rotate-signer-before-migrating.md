---
id: bitbullies-2dd1a460-rotate-signer-before-migrating
format: 2
title: 'BitBullies: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist sale is off. If the owner turns it on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  name: BitBullies
  code: verified
  code_url: https://etherscan.io/address/0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59#code
  copies: 1
  upgradeable: 'no'
  admin: '0x827a8514e874b14ef9e7cf1d90ba3847f55cc81e'
value:
  usd: 108
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistVerification before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  file: contracts/BitBullies.sol
  line: 58
  has: return (_recover(hash, signature) == whiteListVerification);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  file: contracts/BitBullies.sol
  line: 141
  has: function setWhitelistVerification
  says: setWhitelistVerification changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  fn: whiteListVerification()(address)
  is: '0x6c1357f73e9218d6a9d4eec8dc7f9f93a6cbffae'
  says: The signer it keeps in storage is 0x6c1357f73e9218d6a9d4eec8dc7f9f93a6cbffae at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6c1357f73e9218d6a9d4eec8dc7f9f93a6cbffae'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  file: 'contracts/BitBullies.sol'
  line: 79
  has: 'require(isWhitelistSaleActive, "Whitelist Sale is Not Active");'
  says: mintWhitelist, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  fn: 'isWhitelistSaleActive()(bool)'
  is: false
  says: At the block isWhitelistSaleActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  file: 'contracts/BitBullies.sol'
  lines:
  - 129
  - 130
  has: 'function setWhitelistSaleActive(bool active_) external onlyOwner {'
  says: The owner can turn it on with setWhitelistSaleActive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59'
  fn: 'owner()(address)'
  is: '0x827a8514e874b14ef9e7cf1d90ba3847f55cc81e'
  says: The owner is an account without code that can reopen it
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isWhitelistSaleActive, \"Whitelist Sale is Not Active\");') that fails at the block ( fn: 'isWhitelistSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setWhitelistSaleActive(bool active_) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "7500f8259f2a7563c6beae76eaad800faeb6783e03bddc5998c264c9dbfcbdb1"
related: []
---

## What happens

BitBullies checks the signer's ECDSA signature for whitelist mints, but the whitelist sale is off. The owner can turn it on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistVerification and setWhitelistSaleActive](https://etherscan.io/address/0x2dd1a4604750a053d61f1d7ddd42a8f1c562be59#code) change the signer and turn the whitelist sale on, which is off; only the owner can call them.
- The signer at the block is [0x6c13…ffae](https://etherscan.io/address/0x6c1357f73e9218d6a9d4eec8dc7f9f93a6cbffae), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/BitBullies.sol, line 57) recovers a signer on line 58 and tests it on line 58 against the signer it keeps in storage (whiteListVerification() returns 0x6c1357f73e9218d6a9d4eec8dc7f9f93a6cbffae). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistVerification (contracts/BitBullies.sol, line 141) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isWhitelistSaleActive() is false, so mintWhitelist, the signed entry, reverts at line 79. The owner, an account without code that has sent transactions, can turn it on with setWhitelistSaleActive (line 129); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
