---
id: demigodsuniverse-8b27a351-rotate-signer-before-migrating
format: 2
title: 'DemiGodsUniverse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b27a351690e62b623a7630c5294e7dac5371723'
  name: DemiGodsUniverse
  code: verified
  code_url: https://etherscan.io/address/0x8b27a351690e62b623a7630c5294e7dac5371723#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd328af0fdd5906e68f87e2fca9fb380a5f5072ac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8b27a351690e62b623a7630c5294e7dac5371723'
  file: contracts/DemiGodsUniverse.sol
  line: 57
  has: .recover(signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8b27a351690e62b623a7630c5294e7dac5371723'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8b27a351690e62b623a7630c5294e7dac5371723'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8b27a351690e62b623a7630c5294e7dac5371723'
  file: contracts/DemiGodsUniverse.sol
  line: 50
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x306d2cedfff34f968c303da07a511dbdcd5c6049'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x8b27a351690e62b623a7630c5294e7dac5371723'
  file: 'DemiGodsUniverse.sol'
  lines: [77, 79]
  has: 'require( (currentState == ContractState.PRESALE_ONE || currentState == ContractState.PRESALE_TWO), "The whitelist is not active yet. Stay tuned.");'
  says: 'claimDemiGods reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x8b27a351690e62b623a7630c5294e7dac5371723'
  fn: 'currentState()(uint8)'
  is: 0
  says: 'currentState at the block: claimDemiGods is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x8b27a351690e62b623a7630c5294e7dac5371723'
  file: 'DemiGodsUniverse.sol'
  lines: [60, 61]
  has: 'function changeContractState(ContractState _state) external onlyOwner { currentState = _state;'
  says: 'the owner can set a presale state with changeContractState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x8b27a351690e62b623a7630c5294e7dac5371723'
  fn: 'owner()(address)'
  is: '0xd328af0fdd5906e68f87e2fca9fb380a5f5072ac'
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
  note: "tools/verify_card.py, another model, from --prepare: claimDemiGods is shut at the block (currentState() read; DemiGodsUniverse.sol:77); the owner can reopen it with changeContractState (line 60); recovery against the signer, no 1271 selector."
  claims: "983ebd671d2ba708fed2554ab529220556df0f3f78493555b34921e246c06aa5"
related: []
---

## What happens

DemiGodsUniverse's claimDemiGods checks the stored signer's ECDSA signature and is shut at the block: the sale state is not a presale. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verify](https://etherscan.io/address/0x8b27a351690e62b623a7630c5294e7dac5371723#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner and changeContractState](https://etherscan.io/address/0x8b27a351690e62b623a7630c5294e7dac5371723#code) change the signer and reopen claimDemiGods, which is shut at the block.
- The address recovered in its latest signature check on record is [0x306d…6049](https://etherscan.io/address/0x306d2cedfff34f968c303da07a511dbdcd5c6049), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/DemiGodsUniverse.sol, line 54) recovers a signer on line 57 and tests it on line 57 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/DemiGodsUniverse.sol, line 50) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentState() is 0, not a presale, so claimDemiGods reverts at line 77. The owner, an account without code that has sent no transaction and is presumed live, can set a presale state with changeContractState (line 60); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
