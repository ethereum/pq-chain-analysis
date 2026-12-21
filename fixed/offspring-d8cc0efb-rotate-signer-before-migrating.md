---
id: offspring-d8cc0efb-rotate-signer-before-migrating
format: 2
title: 'Offspring: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breeding is sold out and naming is closed at the block. If the owner reopens them, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  name: Offspring
  code: verified
  code_url: https://etherscan.io/address/0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  file: contracts/Breeding.sol
  line: 221
  has: return _hash.recover(_signature) == _SIGNER;
  says: checkHash recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  file: contracts/Breeding.sol
  line: 226
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  file: 'contracts/Breeding.sol'
  line: 156
  has: 'supply[_room].count < supply[_room].supply,'
  says: 'breed reverts unless the room has supply left'
  for: [what, justification, notes]
- id: shut-condition-multiple
  source: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  file: 'contracts/Breeding.sol'
  line: 133
  has: 'supply[_room].count + _quantity <= supply[_room].supply,'
  says: 'breedMultiple mints only within the room supply left'
  for: [what, justification, notes]
- id: shut-condition-naming
  source: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  file: 'contracts/Breeding.sol'
  line: 181
  has: 'require(NAMING_OPEN, "Naming  is Closed");'
  says: 'nameBaby reverts unless naming is open'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  fn: 'supply(uint8)(uint256,uint256,uint256)'
  args: [0]
  is: [0, 1500, 1500]
  says: 'room 0 (FIRE) has minted its whole supply at the block'
  for: [what, evidence-3, notes]
- id: shut-flag-1
  call: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  fn: 'supply(uint8)(uint256,uint256,uint256)'
  args: [1]
  is: [5000, 1500, 1500]
  says: 'room 1 (WATER) has minted its whole supply at the block'
  for: [what, evidence-3, notes]
- id: shut-flag-2
  call: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  fn: 'supply(uint8)(uint256,uint256,uint256)'
  args: [2]
  is: [10000, 1500, 1500]
  says: 'room 2 (EARTH) has minted its whole supply at the block'
  for: [what, evidence-3, notes]
- id: shut-flag-3
  call: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  fn: 'supply(uint8)(uint256,uint256,uint256)'
  args: [3]
  is: [15000, 1500, 1500]
  says: 'room 3 (AIR) has minted its whole supply at the block'
  for: [what, evidence-3, notes]
- id: shut-flag-naming
  call: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  fn: 'NAMING_OPEN()(bool)'
  is: false
  says: 'naming is closed at the block: nameBaby is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  file: 'contracts/Breeding.sol'
  line: 249
  has: 'function updateRoomSupply(ROOMS _room, uint256 _supply) external onlyOwner {'
  says: 'the owner can raise a room supply with updateRoomSupply'
  for: [what, evidence-3, notes]
- id: shut-setter-naming
  source: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  file: 'contracts/Breeding.sol'
  line: 273
  has: 'function setNamingState(bool _state) external onlyOwner {'
  says: 'the owner can open naming with setNamingState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2'
  fn: 'owner()(address)'
  is: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
  says: 'the owner is an account without code (signer-code reads its code)'
  for: [what, evidence-3, notes]
- id: shut-owner-live
  nonce: '0x42327ed1d94ba956cf82842b28e4f0262cc0d36c'
  min: 1
  says: 'the owner has sent transactions'
  for: [what, evidence-3, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkHash requires recover == stored _SIGNER (contracts/Breeding.sol:221), no 1271; rooms sold out and naming closed, but the live owner can reopen via updateRoomSupply/setNamingState"
  claims: "18ac407a429d111822d60e97e5efb528441e22ef99c6e1f1e4d0f09e897e2bb1"
related: []
---

## What happens

Offspring's breed, breedMultiple and nameBaby check the stored signer's ECDSA signature, and at the block they are shut: every room is sold out and naming is closed. The owner can raise a room's supply or open naming; then a signer that takes real code breaks them. The signer can be replaced first.

## Evidence

- [checkHash](https://etherscan.io/address/0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2#code) changes the signer; only the owner can call it.
- The owner and latest recovered signer on record, [0x4232…d36c](https://etherscan.io/address/0x42327ed1d94ba956cf82842b28e4f0262cc0d36c), has no code. Every room is sold out and naming is closed; the owner can reopen them with [updateRoomSupply](https://etherscan.io/address/0xd8cc0efbd1c7b0be32b5f4b3613ff3cc4d2af5f2#code) or setNamingState.

## Reviewer notes

### Mechanism

checkHash (contracts/Breeding.sol, line 212) recovers a signer on line 221 and tests it on line 221 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Breeding.sol, line 226) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: each room's count equals its supply (1,500) at the block, so breed (line 156) and breedMultiple (line 133) cannot mint, and NAMING_OPEN is false, so nameBaby reverts (line 181). The owner, an account without code that has sent transactions, can raise a room's supply with updateRoomSupply (line 249) or open naming with setNamingState (line 273); the path is not closed for good. A zero-quantity breedMultiple still checks the signature but mints nothing. It last recovered a signature on record on 2023-05-09, recovering 0x4232…d36c; 8 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
