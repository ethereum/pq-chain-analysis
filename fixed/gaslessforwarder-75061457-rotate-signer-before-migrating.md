---
id: gaslessforwarder-75061457-rotate-signer-before-migrating
format: 2
title: Forwarder stops relaying if its validators move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves to real code; the controller can replace validators first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7506145777371640e4a3642f5e34a9e0495e4591'
  name: GaslessForwarder
  code: verified
  code_url: https://etherscan.io/address/0x7506145777371640e4a3642f5e34a9e0495e4591#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new validator key with toggleValidator before any validator's account moves to real code, then remove
  the old one.
evidence_level: source
checks:
- id: stored
  source: '0x7506145777371640e4a3642f5e34a9e0495e4591'
  file: contracts/GaslessForwarder.sol
  line: 62
  has: require(validators[request.validator], 'GF_VAUTH');
  says: the request must name a stored validator
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x7506145777371640e4a3642f5e34a9e0495e4591'
  file: contracts/GaslessForwarder.sol
  lines:
  - 81
  - 83
  has: address signer = ECDSA.recover(
  says: the validator's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7506145777371640e4a3642f5e34a9e0495e4591'
  file: contracts/GaslessForwarder.sol
  line: 85
  has: require(signer != address(0) && signer == request.validator, 'GF_NV');
  says: the recovered address must be the named validator, else the relay reverts
  for:
  - evidence-1
  - justification
  - what
- id: toggle
  source: '0x7506145777371640e4a3642f5e34a9e0495e4591'
  file: contracts/GaslessForwarder.sol
  lines:
  - 134
  - 137
  has: validators[_validator] = _toggle;
  says: toggleValidator adds or removes a validator, gated by isAuthorizedController
  for:
  - action
  - evidence-2
  - justification
  - what
- id: controller
  call: '0x7506145777371640e4a3642f5e34a9e0495e4591'
  fn: controller()(address)
  is: '0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66'
  says: the controller at the block
  for:
  - action
  - evidence-2
  - what
- id: ctrl-eoa
  code: '0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66'
  is: empty
  says: the controller is an account with no code
  for:
  - what
- id: ctrl-nonce
  nonce: '0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66'
  is: 74
  says: the controller key has sent 74 transactions
  for:
  - what
- id: ctrl-validator
  call: '0x7506145777371640e4a3642f5e34a9e0495e4591'
  fn: validators(address)(bool)
  args:
  - '0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66'
  is: true
  says: the controller is itself a stored validator
  for:
  - what
- id: rotate-call
  call: '0x7506145777371640e4a3642f5e34a9e0495e4591'
  data: '0x4022509a00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66'
  is: 0x
  says: toggleValidator(0x1111…1111, true) sent by the controller succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-denied
  call: '0x7506145777371640e4a3642f5e34a9e0495e4591'
  data: '0x4022509a00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: KR_AC
  says: the same call from another address reverts KR_AC
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-75061457, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): the gasless forwarder relays a call only when a stored validator''s
    ECDSA signature matches (lines 62, 85), with no ERC-1271 or code-size branch; the controller (keyless, nonce
    74, itself a validator) can toggleValidator, which passes from it and reverts KR_AC from others. Other validators
    and use not established; holds 0 ETH. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "e755c772751df2f3a70ff7733e0349d4ac252d21453a4654f0c1de30371d3faf"
related: []
---

## What happens

This forwarder relays a call only when a stored validator signs the request with ECDSA. A validator whose account moves to real code can no longer sign; an EIP-7702 delegation keeps working. Its controller, a key without code that is also a validator, can replace validators.

## Evidence

- [executeCall](https://etherscan.io/address/0x7506145777371640e4a3642f5e34a9e0495e4591#code) requires a stored validator and an ECDSA signature that recovers to it.
- [toggleValidator](https://etherscan.io/address/0x7506145777371640e4a3642f5e34a9e0495e4591#code) lets the [controller](https://etherscan.io/address/0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66) add or remove validators.

## Reviewer notes

### Mechanism

executeCall (GaslessForwarder.sol, lines 55-103) requires validators[request.validator] (line 62), hashes the request with the chain id, sender and this address, recovers the signer with OpenZeppelin ECDSA.recover over the eth-signed hash (lines 81-83) and requires it to equal request.validator (line 85); then it calls the target with the sender appended. toggleValidator (lines 134-137) sets or clears a validator; it is gated by isAuthorizedController (line 144), msg.sender == controller, with no signature, so the controller keeps it even after moving its own account to code. At the block the controller is 0x3510d70e…ce66, an account with no code and nonce 74, and it is itself a validator. An eth_call of toggleValidator from the controller succeeds; from another address it reverts KR_AC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: executeCall has none (lines 81-85).
- Ruled out: a fixed gas amount for the recovery: the library calls ecrecover through Solidity's builtin, which forwards the gas left (ECDSA.sol line 67).
- Ruled out: a signature another party already holds and relies on: the validator signs a request at relay time, and a new signature from a new validator serves the same request, so this is a notice, not a rated finding.
- Ruled out: a proxy or an upgrade path: the tool read no proxy slots and no upgrade selector; the controller changes only validators, forwarders, the controller and the chain id.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
