---
id: contract-973e8678-wallets-fixed-signers
format: 2
title: Multisig wallet cannot replace owners who move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if more than four of its seven owners move their accounts to real code; nothing breaks
  by itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x973e86786a978c92884125a457eae427c8b3ee22'
  code: bytecode
  code_url: https://etherscan.io/address/0x973e86786a978c92884125a457eae427c8b3ee22#code
  copies: 2
  family: ea388d1aec10bc92f532225d51e60b5e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Move any funds to a wallet with replaceable owners before more than four of the seven owners move to real
  code.
evidence_level: bytecode
checks:
- id: code
  code: '0x973e86786a978c92884125a457eae427c8b3ee22'
  is: contract
  bytes: 2784
  says: the address runs 2,784 bytes of code
  for:
  - notes
- id: recover
  bytecode: '0x973e86786a978c92884125a457eae427c8b3ee22'
  has: 855afa1580156104f3573d5f5f3e3d5ffd
  says: each signature goes to the ecrecover precompile with all remaining gas, and a failed call reverts
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0x973e86786a978c92884125a457eae427c8b3ee22'
  has: 5b60015481101561057357
  says: the signature loop runs as many times as the threshold stored in slot 1
  for:
  - evidence-1
  - what
- id: ascending
  bytecode: '0x973e86786a978c92884125a457eae427c8b3ee22'
  has: 826001600160a01b0316816001600160a01b03161161053157
  says: each recovered address must be greater than the previous one
  for:
  - evidence-1
- id: is-owner
  bytecode: '0x973e86786a978c92884125a457eae427c8b3ee22'
  has: 5b6001600160a01b0381165f9081526002602052604090205460ff1661056957
  says: each recovered address must be set in the owner mapping at slot 2, or the call reverts
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x973e86786a978c92884125a457eae427c8b3ee22'
  fn: threshold()(uint256)
  is: 3
  says: three signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x973e86786a978c92884125a457eae427c8b3ee22'
  fn: getOwners()(address[])
  is:
  - '0x6c3a7707ba89822efd1f5c25e78c17d76850c296'
  - '0x81e1903d865d8fc077c3f526c59f40d051562a55'
  - '0x9edf184a7a5b142ac56324ca1f740f9f5280a281'
  - '0xb72747814ec293b9ea0a587fa55af450d9f73d54'
  - '0xbf5f5796004cc4dde41813250cce196d6396128e'
  - '0xc1c4d433755170d3d0682801f46a74e5602749c7'
  - '0xed388dc85b67abaf2b2e9263a3798f962b50fe1e'
  says: the wallet has seven owners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: never-run
  call: '0x973e86786a978c92884125a457eae427c8b3ee22'
  fn: nonce()(uint256)
  is: 0
  says: 'the wallet''s nonce is zero: execute has never succeeded'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x973e86786a978c92884125a457eae427c8b3ee22'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: no-add
  selector: '0x973e86786a978c92884125a457eae427c8b3ee22'
  fn: addOwner(address)
  absent: true
  says: no addOwner function
  for:
  - action
  - justification
  - what
- id: no-remove
  selector: '0x973e86786a978c92884125a457eae427c8b3ee22'
  fn: removeOwner(address)
  absent: true
  says: no removeOwner function
  for:
  - action
  - justification
  - what
- id: no-swap
  selector: '0x973e86786a978c92884125a457eae427c8b3ee22'
  fn: replaceOwner(address,address)
  absent: true
  says: no replaceOwner function
  for:
  - action
  - justification
  - what
- id: no-change-threshold
  selector: '0x973e86786a978c92884125a457eae427c8b3ee22'
  fn: changeRequirement(uint256)
  absent: true
  says: no changeRequirement function
  for:
  - action
  - justification
  - what
- id: o1
  code: '0x6c3a7707ba89822efd1f5c25e78c17d76850c296'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
- id: o2
  code: '0x81e1903d865d8fc077c3f526c59f40d051562a55'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
- id: o3
  code: '0x9edf184a7a5b142ac56324ca1f740f9f5280a281'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
- id: o4
  code: '0xb72747814ec293b9ea0a587fa55af450d9f73d54'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
- id: o5
  code: '0xbf5f5796004cc4dde41813250cce196d6396128e'
  is: empty
  says: owner 5 has no code
  for:
  - evidence-2
- id: o6
  code: '0xc1c4d433755170d3d0682801f46a74e5602749c7'
  is: empty
  says: owner 6 has no code
  for:
  - evidence-2
- id: o7
  code: '0xed388dc85b67abaf2b2e9263a3798f962b50fe1e'
  is: empty
  says: owner 7 has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-973e8678, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig-style wallet, 3 of 7 fixed owners: its only storage write is the nonce.
    Recovery forwards all gas, and the output word is zeroed so an owner with code recovers to 0. It locks only
    once more than four owners move to real code: a migration notice, INFORMATIONAL (was HIGH), PQ-17. Nonce 0,
    no ETH, all seven owners plain accounts with no transactions (presumed live). whose stays empty. The refuter
    agreed. A candidate on bytecode evidence.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, ascending, is-owner and threshold show 3-of-7 ECDSA owners; no-add, no-remove, no-swap and no-change-threshold show owners are fixed"
  claims: "0cb7894375d00ef8f25971db70e84da9bb6b97c62d68796ab7d5ca312c6dcaad"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; an owner sends execute (the signed executor argument names the sender, or zero for anyone) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet executes a transfer or call when three of its seven owners sign it with ECDSA. It has no function to replace an owner, and an owner whose account moves to real code stops counting; an EIP-7702 delegation keeps working. It has never executed a transaction and holds no ETH.

## Evidence

- The [bytecode](https://etherscan.io/address/0x973e86786a978c92884125a457eae427c8b3ee22#code) recovers each signature with ecrecover, in ascending order, and requires a stored owner; three are needed.
- [getOwners](https://etherscan.io/address/0x973e86786a978c92884125a457eae427c8b3ee22#readContract) returns seven plain accounts, none with code at the block.

## Reviewer notes

### Mechanism

execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) requires the executor argument to be the caller or zero, builds an EIP-712 hash over destination, value, data, nonce (slot 0), executor and gasLimit, then loops threshold (slot 1, value 3) times: each signature goes to the ecrecover precompile with all remaining gas (a failed call reverts), the recovered address must be greater than the previous one and set in the owner mapping (slot 2). It then increments the nonce, requires the destination to have code when data is non-empty, and calls it with the given gasLimit. The only storage write in the runtime code is that nonce increment; owners and threshold are set at construction. There is no ERC-1271 path. Calls with empty calldata only log a deposit; other unknown calldata reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS (bytes 855afa at the call), so nothing breaks by itself under EIP-8151.
- Ruled out: an ERC-1271 path or a code-size branch for owners with code: the runtime code calls only the precompile and the destination.
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL and the scaffold found the proxy slots empty.
- Ruled out: owners already with code: all seven owners have no code and have sent no transaction at the block.
- Ruled out: an implementation used only by proxies: the address holds its own owners (getOwners) and threshold, so it is a wallet of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
