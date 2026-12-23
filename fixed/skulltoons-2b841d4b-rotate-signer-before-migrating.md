---
id: skulltoons-2b841d4b-rotate-signer-before-migrating
format: 2
title: 'Skulltoons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claim is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b841d4b7ca08d45cc3de814de08850dc3008c43'
  name: Skulltoons
  code: verified
  code_url: https://etherscan.io/address/0x2b841d4b7ca08d45cc3de814de08850dc3008c43#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc9148d7367283cf5dbce16673c4676e19b9cf761'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 147
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2b841d4b7ca08d45cc3de814de08850dc3008c43'
  file: contracts/VerifySignature.sol
  line: 30
  has: .recover(_signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2b841d4b7ca08d45cc3de814de08850dc3008c43'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2b841d4b7ca08d45cc3de814de08850dc3008c43'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2b841d4b7ca08d45cc3de814de08850dc3008c43'
  file: contracts/VerifySignature.sol
  line: 23
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc9148d7367283cf5dbce16673c4676e19b9cf761'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x2b841d4b7ca08d45cc3de814de08850dc3008c43'
  file: 'Skulltoons.sol'
  lines: [62, 63]
  has: 'if(currentState == ContractState.PAUSED || currentState == ContractState.REVEALED) revert SaleNotOpen();'
  says: 'claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x2b841d4b7ca08d45cc3de814de08850dc3008c43'
  fn: 'currentState()(uint8)'
  is: 4
  says: 'currentState at the block: claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x2b841d4b7ca08d45cc3de814de08850dc3008c43'
  file: 'Skulltoons.sol'
  lines: [90, 91]
  has: 'function changeContractState(ContractState _state) external onlyOwner { currentState = _state;'
  says: 'the owner can set the state it needs with changeContractState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x2b841d4b7ca08d45cc3de814de08850dc3008c43'
  fn: 'owner()(address)'
  is: '0xc9148d7367283cf5dbce16673c4676e19b9cf761'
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
  note: "tools/verify_card.py, another model, from --prepare: claim is shut at the block (currentState() read; Skulltoons.sol:62); the owner can reopen it with changeContractState (line 90); recovery against the signer, no 1271 selector."
  claims: "63555f911355de5bde44131296e15e2b6fdadef53158acb999171dc94c74b197"
related: []
---

## What happens

Skulltoons's claim checks the stored signer's ECDSA signature, and at the block claim is shut: currentState is not in the state claim needs. The owner can set the state it needs; then a signer that takes real code breaks claim. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x2b841d4b7ca08d45cc3de814de08850dc3008c43#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner and changeContractState](https://etherscan.io/address/0x2b841d4b7ca08d45cc3de814de08850dc3008c43#code) change the signer and reopen claim, which is shut at the block.
- The address recovered in its latest signature check on record is [0xc914…f761](https://etherscan.io/address/0xc9148d7367283cf5dbce16673c4676e19b9cf761), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/VerifySignature.sol, line 27) recovers a signer on line 30 and tests it on line 30 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/VerifySignature.sol, line 23) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentState() is 4 at the block, so claim reverts (line 62). The owner, an account without code that has sent transactions, can set the state it needs with changeContractState (line 90); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
