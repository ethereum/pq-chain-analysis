---
id: angrypitbullclub-05fee3b8-rotate-signer-before-migrating
format: 2
title: 'AngryPitbullClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist stage is over. If the owner sets the stage back, a signer with real code breaks whitelist claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05fee3b8e939acbb4e8073d784e3ec0977509770'
  name: AngryPitbullClub
  code: verified
  code_url: https://etherscan.io/address/0x05fee3b8e939acbb4e8073d784e3ec0977509770#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf8834d600fa3555719ecb39e4775028945fdf76'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 58
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x05fee3b8e939acbb4e8073d784e3ec0977509770'
  file: contracts/AngryPitbullClub.sol
  line: 57
  has: .recover(signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x05fee3b8e939acbb4e8073d784e3ec0977509770'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x05fee3b8e939acbb4e8073d784e3ec0977509770'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x05fee3b8e939acbb4e8073d784e3ec0977509770'
  file: contracts/AngryPitbullClub.sol
  line: 50
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xaf8834d600fa3555719ecb39e4775028945fdf76'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x05fee3b8e939acbb4e8073d784e3ec0977509770'
  file: '/contracts/AngryPitbullClub.sol'
  line: 65
  has: 'require(currentState == ContractState.PRESALE, "The whitelist is not active yet. Stay tuned.");'
  says: claimAngryPitbulls, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x05fee3b8e939acbb4e8073d784e3ec0977509770'
  fn: 'currentState()(uint8)'
  is: 2
  says: At the block currentState() is 2, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x05fee3b8e939acbb4e8073d784e3ec0977509770'
  file: '/contracts/AngryPitbullClub.sol'
  lines:
  - 60
  - 61
  has: 'function changeContractState(ContractState _state) external onlyOwner {'
  says: The owner can set the stage back with changeContractState
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x05fee3b8e939acbb4e8073d784e3ec0977509770'
  fn: 'owner()(address)'
  is: '0xaf8834d600fa3555719ecb39e4775028945fdf76'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(currentState == ContractState.PRESALE, \"The whitelist is not active yet. S) that fails at the block ( fn: 'currentState()(uint8)'  is: 2 ); the owner, an account without code, can reopen it ('function changeContractState(ContractState _state) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "33abc1e33bc4ffccf465dc69365e0beb7620b6416e959802724ae2ab82d9f56c"
related: []
---

## What happens

AngryPitbullClub checks the signer's ECDSA signature for whitelist claims, but the whitelist stage is over. The owner can set the stage back; then a signer that takes real code breaks whitelist claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x05fee3b8e939acbb4e8073d784e3ec0977509770#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner and changeContractState](https://etherscan.io/address/0x05fee3b8e939acbb4e8073d784e3ec0977509770#code) change the signer and set the stage back to the whitelist, which is over; only the owner can call them.
- The address recovered in its latest signature check on record is [0xaf88…df76](https://etherscan.io/address/0xaf8834d600fa3555719ecb39e4775028945fdf76), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/AngryPitbullClub.sol, line 54) recovers a signer on line 57 and tests it on line 57 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/AngryPitbullClub.sol, line 50) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentState() is 2, past the presale stage, so claimAngryPitbulls, the signed entry, reverts at line 65. The owner, an account without code that has sent transactions, can set the stage back with changeContractState (line 60); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
