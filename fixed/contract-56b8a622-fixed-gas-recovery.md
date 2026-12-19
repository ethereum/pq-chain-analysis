---
id: contract-56b8a622-fixed-gas-recovery
format: 2
title: Random-number contract can no longer accept any oracle proof under EIP-8151
status: candidate
severity: CRITICAL
justification: Every oracle proof fails once the check costs more, and nothing can change the gas amount or the
  code.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  code: bytecode
  code_url: https://etherscan.io/address/0x56b8a62208835dfad921882d80e014c8e0363fe4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop using this contract for random numbers; deploy a replacement whose signature check is given enough
  gas.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  has: 6001610bb8f1
  says: the call to the signature precompile gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  has: '1614156117935760019750'
  says: the recovered address is compared with the expected key's address and the check passes only on a match
  for:
  - justification
  - what
- id: gate
  bytecode: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  has: 60ff161561022e576102cd56
  says: the callback skips to its end when the proof check returns a nonzero code
  for:
  - evidence-1
  - what
- id: emit
  bytecode: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  has: 7fb084d8f103616749e12a8d363f0b50f8bb8568b4086c093bd88140c74042c47a
  says: the code emits newRandomNumber_uint(uint256), the logged random number
  for:
  - evidence-1
  - what
- id: callback
  selector: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the oracle's proof callback
  for:
  - notes
- id: owner-only
  bytecode: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  has: 600554600160a060020a031633146102f957
  says: generateN reverts unless the caller is the owner stored in slot 5
  for:
  - evidence-2
  - what
  - whose
- id: owner
  call: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  fn: owner()(address)
  args: []
  is: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  says: the owner at the block
  for:
  - evidence-2
  - whose
- id: owner-nonce
  nonce: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  min: 758
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-2
  - what
  - whose
- id: request-reverts
  call: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  fn: generateN(uint256)()
  args:
  - 1
  from: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  reverts: true
  says: a request from the owner reverts at the block
  for:
  - evidence-2
  - what
- id: connector
  storage: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  slot: '0x1'
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the contract's oracle connector
  for:
  - notes
- id: price
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: getPrice(string)(uint256)
  args:
  - random
  from: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  is: 4042379346001950
  says: the connector quotes about 0.004 ETH for a random query from this contract
  for:
  - notes
- id: cb-1
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  args: []
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: this known callback sender is not registered at the connector
  for:
  - notes
- id: cb-2
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  args: []
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: this known callback sender is not registered at the connector
  for:
  - notes
- id: oraclize-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known callback sender's count at block 12,000,000
  for:
  - what
- id: oraclize-a-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: nothing sent since'
  for:
  - what
- id: oraclize-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the second known callback sender's count in January 2022
  for:
  - what
- id: oraclize-b-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: nothing sent since'
  for:
  - what
- id: no-proxy
  storage: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x56b8a62208835dfad921882d80e014c8e0363fe4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-56b8a622, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: an Oraclize-dependent card must say the oracle''s known callback senders have sent nothing
    since January 2022; add it to What happens (the author''s nonce checks already back it) (the card was edited
    after this answer)'
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize random-number example: its own code''s proof check calls the recovery with
    a fixed 3,000 gas and the callback logs the number only on a passing proof; no proxy or upgrade. Re-rated MEDIUM
    to CRITICAL, PQ-14. The refuter''s objection was accepted: What happens now says Oraclize''s known senders have
    been silent since January 2022 (the author''s nonce checks back it); the first sentence was shortened to fit.
    Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Oraclize random-number example: its own code's proof check calls the recovery with a fixed 3,000 gas and the callback logs the number only on a passing proof; no proxy or upgrade. Re-rat..."
  claims: "3e71fe17220f227772c0750a038d15e3ea2defdc45e6a37e89b8dcd25d282032"
related: []
---

## What happens

For its owner, it asks Oraclize for a random number and logs it only if the proof passes signature checks given a fixed 3,000 gas. Under EIP-8151 each check costs more, so every proof fails. It is dormant: no ETH, a request reverts, and Oraclize's known senders are silent since January 2022.

## Evidence

- The [bytecode](https://etherscan.io/address/0x56b8a62208835dfad921882d80e014c8e0363fe4#code) calls the signature check with a constant 3,000 gas and logs the number only when the proof check passes.
- The [bytecode](https://etherscan.io/address/0x56b8a62208835dfad921882d80e014c8e0363fe4#code) lets only its owner request a number; at the block it holds no ETH and the owner's request reverts.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly and a decompiler. It is the Oraclize random-number example: generateN(uint256) (owner-only, CALLER compared with slot 5) stores the range in slot 6 (10 at the block) and sends a random query through the connector in slot 1. __callback(bytes32,string,bytes) requires the connector's callback address as sender, runs the randomDS proof check (0x515) and, only when it returns 0, emits newRandomNumber_uint(keccak(result) % range); on a nonzero code it returns without effect (60ff161561022e576102cd56). The proof check recovers signatures through the routine at 0x2030, which calls 0x01 with a constant 3,000 gas (6001610bb8f1) and reads the output buffer, where the hash was written, as the signer; it compares that with the address of the expected public key, first with v=27, then v=28 (1614156117935760019750). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the buffer still holds the hash, the comparison fails and every proof is rejected. Dormancy: balance 0, the connector quotes about 0.004 ETH for a random query, and generateN from the owner reverts at the block, consistent with the unpaid fee. The owner is a live EOA (nonce 758) and could restart requests if the contract got ETH; the dispatcher has no payable function or fallback.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 slot is empty, there is no upgrade selector, and the only admin function besides generateN is transferOwnership.
- Ruled out: a recovery only in creation code: the 3,000-gas call is in this address's runtime code and is reached from the callback's proof check.
- Ruled out: a result that gates nothing: the random number is logged only on a passing proof; a failing proof leaves the callback with no effect.
- Ruled out: the oracle's two known callback senders: neither is registered at this contract's connector at the block (cbAddress() returns zero for both), and both have sent nothing since January 2022; another registered sender cannot be listed without logs.
- Ruled out: funds at stake: the contract holds no ETH or priced tokens; its only output is the logged number its owner reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
