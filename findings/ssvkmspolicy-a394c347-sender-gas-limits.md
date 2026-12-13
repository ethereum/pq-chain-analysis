---
id: ssvkmspolicy-a394c347-sender-gas-limits
format: 2
title: SSV key registrations sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Two real key registrations left 793 gas to spare; a cold recovery costs 3,100 more, so both fail
  once it activates.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  name: SSVKMSPolicy
  code: verified
  code_url: https://etherscan.io/address/0xa394c347ba51f76a2d7fe270d92e1de3e9bce121#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the sender of key registrations, 0x42255b30, re-estimate their gas limits under EIP-8151's higher recovery
  price.
evidence_level: onchain
checks:
- id: reg
  source: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  file: src/SSVKMSPolicy.sol
  lines:
  - 281
  - 289
  has: recover(registrationDigest(key, owner, nonce), keySignature) != key
  says: registerKey accepts a key only when its signature recovers to the key itself
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  file: src/SSVKMSPolicy.sol
  lines:
  - 818
  - 827
  has: return ecrecover(digest, v, r, s);
  says: recover calls ecrecover directly, so no gas amount is fixed in the code
  for:
  - action
  - evidence-1
  - what
- id: sel
  selector: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  fn: registerKey(address,address,uint256,bytes)
  says: the runtime code holds registerKey's selector 0x67001bf7, the calldata of both calls
  for:
  - notes
- id: tx-one
  tx: '0x7c4bc37d330703d640c825db7ad6e16486f8e4eaa0e752518a8ce497f3ebac89'
  to: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  ok: true
  says: 'the first registration: from 0x42255b30, block 26,273,455, limit 53,789, used 52,996'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-two
  tx: '0x77c1581f305fcee04cdec18dfcaf9215c54c10f06242d427a41735583de4efa1'
  to: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  ok: true
  says: 'the second registration: from 0x42255b30, block 26,276,521, limit 53,777, used 52,984'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: log-one
  logs: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  topic: '0x05859bc90e4a684911ba3f3500245d5ae86aa9a7872b2d7fe0124a0c11ef79db'
  from: 26273455
  to: 26273455
  topics:
  - '0x000000000000000000000000e1443d42de9c5287240dd6cec88140dc8c25921c'
  count: 1
  says: the KeyRegistered event for that key, in the registration's own block
  for:
  - evidence-2
- id: log-two
  logs: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  topic: '0x05859bc90e4a684911ba3f3500245d5ae86aa9a7872b2d7fe0124a0c11ef79db'
  from: 26276521
  to: 26276521
  topics:
  - '0x000000000000000000000000595efe1e4f90d0e3900af28b96d6e1736001f2af'
  count: 1
  says: the KeyRegistered event for that key, in the registration's own block
  for:
  - evidence-3
- id: key-one
  code: '0xe1443d42de9c5287240dd6cec88140dc8c25921c'
  is: empty
  at: 26273455
  says: the key's account had no code when it registered, so the recovery returns it
  for:
  - what
- id: key-two
  code: '0x595efe1e4f90d0e3900af28b96d6e1736001f2af'
  is: empty
  at: 26276521
  says: the key's account had no code when it registered, so the recovery returns it
  for:
  - what
- id: owner-one
  call: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  fn: ownerOf(address)(address)
  args:
  - '0xe1443d42de9c5287240dd6cec88140dc8c25921c'
  is: '0x9ad22c6d17a975c259193941b5d09eda7afc32cc'
  says: the key is registered here with owner 0x9ad22c6d at the block
  for:
  - notes
- id: owner-two
  call: '0xa394c347ba51f76a2d7fe270d92e1de3e9bce121'
  fn: ownerOf(address)(address)
  args:
  - '0x595efe1e4f90d0e3900af28b96d6e1736001f2af'
  is: '0x09196292a9c266ca1f23ef142ecc9cb288ac08b6'
  says: the key is registered here with owner 0x09196292 at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery costs 3,100 more for a cold address, 6,100 instead of 3,000
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a394c347, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: SSVKMSPolicy''s registerKey takes a dKMS key only when the key''s own ECDSA signature recovers to
    it, through a plain ecrecover that forwards all gas, so no gas amount is fixed and the sender''s limit decides.
    Two real registrations (0x7c4bc37d and 0x77c1581f) used 52,996 of 53,789 and 52,984 of 53,777, leaving 793 gas
    against the 3,100 a cold recovery adds under EIP-8151, so both fail at their limit; the fix is the gas limit
    the sender 0x42255b30 (an EOA, the contract''s creator) sends them with. Kept LOW PQ-18; candidate because no
    eip8151_more_gas run is recorded. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two real registerKey transactions used 52,996 and 52,984 of 53,789 and 53,777, leaving 793 gas against the 3,100 a cold recovery adds, and the code forwards all gas so the sender's limit is the fix."
  claims: "35af223f58bcc7928554a300d80d5511989e3916a5e475e5fb9b3fbdd0e39eeb"
related: []
---

## What happens

SSV's key policy registers a dKMS key when the key's own ECDSA signature recovers to it. Two real registrations left 793 gas to spare; under EIP-8151 a cold recovery costs 3,100 more, so both would run out of gas.

## Evidence

- [registerKey](https://etherscan.io/address/0xa394c347ba51f76a2d7fe270d92e1de3e9bce121#code) accepts a key only if the signature recovers to the key itself, through a plain ecrecover with no fixed gas.
- [The first registration](https://etherscan.io/tx/0x7c4bc37d330703d640c825db7ad6e16486f8e4eaa0e752518a8ce497f3ebac89) set a 53,789 gas limit and used 52,996.
- [The second](https://etherscan.io/tx/0x77c1581f305fcee04cdec18dfcaf9215c54c10f06242d427a41735583de4efa1) set 53,777 and used 52,984, below the 3,100 a cold recovery adds.

## Reviewer notes

### Mechanism

registerKey (SSVKMSPolicy.sol, lines 281-289) sets ownerOf[key] only when recover(registrationDigest(key, owner, nonce), keySignature) equals key. recover (lines 818-827) calls ecrecover(digest, v, r, s) directly, so no gas amount is fixed in the code and the sender's limit decides. Each registration is a direct call from 0x42255b30 to this address carrying one registerKey (selector 0x67001bf7): tx 0x7c4bc37d... in block 26,273,455 set gasLimit 53,789 and used 52,996; tx 0x77c1581f... in block 26,276,521 set 53,777 and used 52,984. Neither key's account has code (nonce 0, no balance) and registerKey touches it only through ownerOf[key] and the comparison, so the recovery is the first access to it: cold, 6,100 gas instead of 3,000, 3,100 more than the 793 left. A higher limit lets both pass: the recovery needs 6,100 gas, the call gives it all but 1/64 of what remains, and it is the sender's limit that runs out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed on the way to the recovery: recover calls ecrecover directly (lines 818-827), so no amount is fixed in the code and the sender's limit decides.
- Ruled out: another signed step in either transaction: each is a direct call to this address carrying one registerKey (selector 0x67001bf7); the only recovery is the key's own.
- Ruled out: a key whose account has code, which would make the recovery return nothing instead of costing more: both keys are empty accounts at their own block (no code, nonce 0, no balance).
- Ruled out: the owner-signed configuration sent by the same address in block 26,273,456 (tx 0x4196478088f0edadc74476a30d453f2a2b609d17730eef0e4d7abd62917d36c8): limit 540,756 against 535,340 used, 5,416 to spare, above 3,100, so it is not one of the failing calls.
- Ruled out: dormancy: both keys have an owner here at the block, and the last registration is 23 days before it.
- Ruled out: a migration notice beside this one: the only raw recovery is registerKey, which compares with the key being registered, not with a stored key; a key whose account takes real code cannot register, which is that entry path's own notice and not this gas limit.

### Questions

- The study's record holds no replay of these transactions with more gas, so that a higher limit lets them pass rests on the code giving the recovery all remaining gas (lines 818-827), not on a measured run; the gas figures here come from the two receipts (limits 53,789 and 53,777, used 52,996 and 52,984).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
