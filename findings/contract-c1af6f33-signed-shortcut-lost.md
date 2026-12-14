---
id: contract-c1af6f33-signed-shortcut-lost
format: 2
title: Owners lose this contract's signed calls once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Owners keep the same calls by direct call after taking real code; only their signed shortcut stops.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  code: bytecode
  code_url: https://etherscan.io/address/0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c#code
  copies: 2
  family: 1f30c0ba22d078514cd9fbf990e87ffc
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each owner send trades as direct owner calls, not signed ones, before that owner's account takes real
  code.
evidence_level: bytecode
checks:
- id: codehash
  code: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  is: contract
  bytes: 21661
  says: the address holds contract code of 21,661 bytes
  for:
  - evidence-1
- id: ecrec
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 82805260015afa1561064657
  says: the runtime code holds a static call to address 1, the ECDSA recovery precompile, that reverts on failure
  for:
  - evidence-1
  - what
- id: ownersig
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 5b60018060a01b0382165f525f602052600160ff60405f2054161515036101e9576001600160a01b0382165f908152600160205260409020548111156133e057
  says: the code holds the bytes that require the signer's flag in mapping 0 and a nonce above its counter in mapping
    1
  for:
  - evidence-1
  - justification
  - what
- id: nonceset
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 6001600160a01b0382165f908152600160205260409020559056
  says: the runtime code holds the sequence that writes the nonce into the recovered address's counter in mapping
    slot 1
  for:
  - what
- id: signed1
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 5b610a3f610a0c366109af56
  says: the runtime code holds the entry of selector 0xe994e355, which decodes its arguments and continues at the
    signed-hash routine
  for:
  - what
- id: signedhash
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 4630888c8c8961143f565b03601f1981018352826108e4565b51902061336f56
  says: the runtime code holds the sequence that hashes the chain id, this address and the arguments and jumps to
    the recovery check
  for:
  - what
- id: signed1tail
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 61052898359101611318565b815251611d9a56
  says: the runtime code holds the end of selector 0xe994e355, which decodes the signed data and jumps to the trade
    routine at 0x1d9a
  for:
  - evidence-1
  - justification
  - what
- id: signed2
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 5b6103aa6105285f6104ff610add610a0c366109af565b50610d5256
  says: the runtime code holds the entry of selector 0xf4724de3, which runs the same signed-hash routine, then 0x0d52
    and returns to 0x04ff
  for:
  - evidence-1
  - what
- id: direct1
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 335f525f602052600160ff60405f2054161515036101e9576105285f6103aa926106a3610bea565b6106bf6106b86106b1610b6e565b93806112e3565b3691611318565b611d9a56
  says: 'the code holds the bytes of 0xbc73ddf0: caller must be flagged in mapping 0, then the trade routine at
    0x1d9a'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct2
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 5b90335f525f602052600160ff60405f2054161515036101e9575f6104ff6103aa9361052893610d5256
  says: 'the code holds the bytes of 0x8caeda0f: caller must be flagged in mapping 0, then 0x0d52 and 0x04ff'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addowner
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 5b335f525f602052600160ff60405f2054161515036101e9576001600160a01b03165f908152602081905260409020805460ff1916600117905500
  says: the code holds the bytes that require the caller's flag in mapping 0, then set the flag for the address
    passed
  for:
  - evidence-2
- id: removeowner
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 5b335f525f602052600160ff60405f2054161515036101e9576001600160a01b03165f908152602081905260409020805460ff1916905500
  says: the code holds the bytes that require the caller's flag in mapping 0, then clear the flag of the address
    passed
  for:
  - evidence-2
- id: seladd
  selector: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  fn: addOwner(address)
  says: the selector of addOwner(address) is in the runtime code
  for:
  - evidence-2
- id: selremove
  selector: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  fn: removeOwner(address)
  says: the selector of removeOwner(address) is in the runtime code
  for:
  - evidence-2
- id: no1271
  bytecode: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: own1
  call: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  fn: checkOwner(address)(bool)
  args:
  - '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: true
  says: checkOwner returns true for 0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c
  for:
  - action
  - evidence-2
  - what
- id: own2
  call: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  fn: checkOwner(address)(bool)
  args:
  - '0xe3d5e8d77dc4031013e6fa53c26164555dc273ad'
  is: true
  says: checkOwner returns true for 0xe3d5e8d77dc4031013e6fa53c26164555dc273ad
  for:
  - action
  - evidence-2
  - what
- id: slot1
  storage: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  slot: '0x9135cc7f92142a0ada8575ec306613f00c0bf66a464552903f87b43e0ca7a066'
  is: 1
  says: the slot of 0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c in mapping slot 0 holds 1
  for:
  - evidence-2
- id: ctr1
  storage: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  slot: '0xb7d7173124451786a1b6f691f6f1e90d51d3cc1db10cb633e900e64605a28488'
  is: 0
  says: the slot of 0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c in mapping slot 1 holds 0
  for:
  - evidence-2
  - what
- id: ctr2
  storage: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  slot: '0xeafa7874ce3444b0667d7fbd9c7a6371c321784e51ff4c07fccd021a59ce6c01'
  is: 0
  says: the slot of 0xe3d5e8d77dc4031013e6fa53c26164555dc273ad in mapping slot 1 holds 0
  for:
  - evidence-2
  - what
- id: eoa1
  code: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: empty
  says: 0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c holds no code
  for:
  - evidence-2
- id: eoa2
  code: '0xe3d5e8d77dc4031013e6fa53c26164555dc273ad'
  is: empty
  says: 0xe3d5e8d77dc4031013e6fa53c26164555dc273ad holds no code
  for:
  - evidence-2
- id: rot1
  call: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  data: '0x7065cb48000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  is: ''
  says: addOwner(0x000000000000000000000000000000000000dEaD) called from 0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c
    returns without reverting
  for:
  - evidence-2
- id: rot2
  call: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  data: '0x173825d9000000000000000000000000595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c'
  from: '0xe3d5e8d77dc4031013e6fa53c26164555dc273ad'
  is: ''
  says: removeOwner(0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c) called from 0xe3d5e8d77dc4031013e6fa53c26164555dc273ad
    returns without reverting
  for:
  - evidence-2
- id: notowner
  call: '0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c'
  data: '0x7065cb48000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: NOT_OWNER
  says: addOwner called from 0x000000000000000000000000000000000000dEaD reverts with NOT_OWNER
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1af6f33, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL candidate on bytecode: owners can make the
    same trade calls directly; the signed path was never used. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "348d13b605d75d4e1b8bcb5e8dcbc12885f8d6eb9349719fb1a27dbdc1617af6"
related: []
---

## What happens

This unverified trading contract accepts two signed calls when ECDSA recovers one of its owners. An owner whose account takes real code stops signing here but can make the same calls directly; a 7702 delegation keeps signing. The signed path is dormant: its two known owners never used it.

## Evidence

- [Bytecode](https://etherscan.io/address/0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c#code): the signed calls 0xe994e355 and 0xf4724de3 recover with ECDSA and need an owner; owner-only direct calls 0xbc73ddf0 and 0x8caeda0f run the same trade code.
- Owners 0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c and 0xe3d5e8d77dc4031013e6fa53c26164555dc273ad hold no code, can add or remove owners by direct call today, and have zero signed-call counters ([code](https://etherscan.io/address/0xc1af6f33498692e230b3e6f31a73aeaf0ad0ca3c#code)).

## Reviewer notes

### Mechanism

Unverified code (21,661 bytes). Selectors 0xe994e355 and 0xf4724de3 take (bytes, uint256 nonce, bytes signature). Both decode at 0x09af, hash chainid, address(this) and the arguments (0x0a1f) and jump to 0x336f, which recovers the signer with OpenZeppelin-style tryRecover (staticcall to address 1 at 0x545e, reverts on a zero result or a bad length), requires the signer flagged in mapping slot 0 (the owner flag read by checkOwner, set by addOwner, cleared by removeOwner; NOT_OWNER at 0x01e9), requires nonce > the signer's counter in mapping slot 1 and stores it. 0xe994e355 then decodes the data and runs the trade routine at 0x1d9a; 0xf4724de3 runs 0x0d52 then 0x1d9a. The owner-only direct selectors 0xbc73ddf0 and 0x8caeda0f check msg.sender in mapping slot 0 and run the same routines. One owner signature is the fewest keys on each signed path. Any owner can add or remove owners by direct call (addOwner, removeOwner); simulated calls from both known owners succeed at the block. Owner changes emit no event. Counters of both known owners are zero, so neither has used a signed call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the code holds no isValidSignature selector, so no contract relies on an isValidSignature answer from here.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS (0x545d).
- Ruled out: PQ-17 (rotate the signer): an owner whose account takes real code still calls 0xbc73ddf0 and 0x8caeda0f directly, so nothing is lost but the signed shortcut; choosing between patterns gives PQ-19.
- Ruled out: an unset key: two owners are set and hold no code; a zero recovery reverts in tryRecover.
- Ruled out: 0x5cd3f3a1, callable by anyone, only decodes at 0x0d52 (no call or storage write) and returns.
- Ruled out: the one copy of this code in the study's family is not reviewed here.

### Questions

- Owner changes emit no event: are there owners besides 0x595caa1ce7d8cb5df54c017d07d86ed0e24a3b2c and 0xe3d5e8d77dc4031013e6fa53c26164555dc273ad (the creation transaction or a trace of addOwner calls would show), and has any of them used a signed call?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
