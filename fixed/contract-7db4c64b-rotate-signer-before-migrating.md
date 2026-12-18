---
id: contract-7db4c64b-rotate-signer-before-migrating
format: 2
title: Bridge validators must rotate their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if validators move their accounts to real code; the owner can replace their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  code: bytecode
  code_url: https://etherscan.io/address/0x7db4c64b40f162b66c645515db1a8214c23884d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e66a5b2f5154835daccd7f0b9cfa278449649d5'
value:
  usd: 67
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace any validator key through the owner timelock before that validator's account moves to real code.
evidence_level: bytecode
checks:
- id: three
  bytecode: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  has: 5b6003811461261957
  says: the signature check requires exactly three signatures (else 'Exactly three signatures required')
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  has: 6001600160a01b03811660009081526001602052604090205490915060ff166127365760405162461bcd60e51b815260206004820152600e60248201526d24b73b30b634b21039b4b3b732b960911b
  says: each recovered address must be marked in the validator mapping at slot 1, else it reverts 'Invalid signer'
  for:
  - evidence-1
  - justification
  - what
- id: gasall
  bytecode: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  has: 81039080840390855afa15
  says: the recovery STATICCALL is given all remaining gas
  for:
  - justification
- id: no1271
  selector: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check in the code
  for:
  - what
- id: no1271-legacy
  selector: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 check in the code
  for:
  - what
- id: validators
  call: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  fn: getValidators()(address[])
  is:
  - '0x903aa7a6fc37f1947b6e4fc3832139a8d4152149'
  - '0x8a21fedfb1782f446c3b6d3062dd31e3b5392d4c'
  - '0x3fe6ed17fda54607f06e347158317a0bee1b1202'
  - '0x801e74047fdb7de035e81f3bc64e2c51661d5ba0'
  - '0x5a1833a4b204be2bab278886dcc25c2332dfaa63'
  says: five validators are stored at the block
  for:
  - what
- id: v1
  code: '0x903aa7a6fc37f1947b6e4fc3832139a8d4152149'
  is: empty
  says: validator 1 has no code
  for:
  - justification
- id: v2
  code: '0x8a21fedfb1782f446c3b6d3062dd31e3b5392d4c'
  is: empty
  says: validator 2 has no code
  for:
  - justification
- id: v3
  code: '0x3fe6ed17fda54607f06e347158317a0bee1b1202'
  is: empty
  says: validator 3 has no code
  for:
  - justification
- id: v4
  code: '0x801e74047fdb7de035e81f3bc64e2c51661d5ba0'
  is: empty
  says: validator 4 has no code
  for:
  - justification
- id: v5
  code: '0x5a1833a4b204be2bab278886dcc25c2332dfaa63'
  is: delegation
  target: '0x69007702764179f14f51cdce752f4f775d74e139'
  says: validator 5 holds an EIP-7702 delegation, which still recovers
  for:
  - justification
- id: setter
  bytecode: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  has: 5b6123796127a2565b6123816127cf565b610be182
  says: function 0xcfed2565 runs the owner check and the paused check, then installs the new validator list
  for:
  - action
  - evidence-2
  - justification
- id: owner-sets
  call: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  from: '0x7e66a5b2f5154835daccd7f0b9cfa278449649d5'
  data: '0xcfed25650000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000002222000000000000000000000000000000000000000000000000000000000000333300000000000000000000000000000000000000000000000000000000000044440000000000000000000000000000000000000000000000000000000000005555'
  is: 0x
  says: the owner can replace the five validators at the block
  for:
  - action
  - evidence-2
  - justification
- id: other-cannot
  call: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  from: '0x7697e90dd65d865e9bb44b3a8523a8e064de8aef'
  data: '0xcfed25650000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000002222000000000000000000000000000000000000000000000000000000000000333300000000000000000000000000000000000000000000000000000000000044440000000000000000000000000000000000000000000000000000000000005555'
  reverts_with: '0x118cdaa7'
  says: an account other than the owner (here the guardian Safe) cannot replace validators
  for:
  - evidence-2
- id: owner
  call: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  fn: owner()(address)
  is: '0x7e66a5b2f5154835daccd7f0b9cfa278449649d5'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: timelock-delay
  call: '0x7e66a5b2f5154835daccd7f0b9cfa278449649d5'
  fn: getMinDelay()(uint256)
  is: 172800
  says: the owner is a timelock with a two-day minimum delay
  for:
  - action
  - evidence-2
- id: proposer
  call: '0x7e66a5b2f5154835daccd7f0b9cfa278449649d5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x7697e90dd65d865e9bb44b3a8523a8e064de8aef'
  is: true
  says: the guardian Safe can propose operations to the timelock
  for:
  - evidence-2
- id: paused
  call: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause
  call: '0x7db4c64b40f162b66c645515db1a8214c23884d1'
  from: '0x7e66a5b2f5154835daccd7f0b9cfa278449649d5'
  data: '0x3f4ba83a'
  is: 0x
  says: the owner can unpause the contract at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7db4c64b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bridge contract, judged from bytecode (candidate): a message is accepted only when
    3 distinct validators of 5 stored ones sign with ECDSA (ascending order, no ERC-1271, all gas to the recovery).
    The owner, a two-day timelock run by a live Safe, replaces the validator set while the contract is paused (selector
    0xcfed2565); the contract is paused at the block and the owner can unpause it. A migration notice, INFORMATIONAL
    PQ-17 (was LOW). Correction of the old note by the author: setPauseGuardian does not replace the validators.
    whose left empty (0.0373 ETH of pool liquidity, owner not shown). No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three/recover/no1271 bytecode checks plus 'Signatures not ordered' string, five validators, owner-only setter 0xcfed2565 and timelock owner able to unpause all hold at the block"
  claims: "50798895cdd1d11be661f960cfa6d26044515b49b8b51dbf990783aff9295fd1"
related: []
---

## What happens

This bridge contract accepts a signed message only when three distinct validators from its stored list of five sign it with ECDSA. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is paused; its owner, a timelock, can unpause it.

## Evidence

- [The code](https://etherscan.io/address/0x7db4c64b40f162b66c645515db1a8214c23884d1#code) requires exactly three signatures, recovers each with ecrecover and rejects a signer not in its validator list.
- [Its owner](https://etherscan.io/address/0x7e66a5b2f5154835daccd7f0b9cfa278449649d5), a timelock with a two-day delay, can install five new validators while the contract is paused.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Two signed functions (selectors 0x03bf93a7, a pending-deposit step, and 0x4685cfa1, a release step) pass an array of signatures to one internal check. That check requires exactly three signatures, hashes the message with the Ethereum signed-message prefix, recovers each with the ECDSA library (a STATICCALL to the precompile with all remaining gas), requires the recovered address to be marked in the validator mapping (slot 1, else 'Invalid signer') and requires the recovered addresses in ascending order ('Signatures not ordered'), so three distinct validators. The validator list (getValidators) holds five addresses at the block. Function 0xcfed2565 is onlyOwner and whenPaused: it clears the old mapping entries, requires exactly five non-zero, distinct new addresses and stores them. The owner is a TimelockController (two-day minimum delay); the guardian Safe 0x7697e90dd65d865e9bb44b3a8523a8e064de8aef holds its proposer role. The contract is paused at the block; pause() is open to the owner or the guardian, unpause() to the owner, and an eth_call of both the validator update and unpause from the owner succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with real code: neither isValidSignature selector is in the code, and the only STATICCALL is the recovery.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas (GAS opcode), so nothing fails with nobody migrating.
- Ruled out: a signature checked again after others relied on it: the validators' signatures are checked in the same call that acts on them.
- Ruled out: validators already unable to sign: four validators have no code and the fifth holds an EIP-7702 delegation, which still recovers.
- Ruled out: a path closed for good: the owner can unpause the contract and replace validators at the block (both eth_calls from the owner succeed).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
