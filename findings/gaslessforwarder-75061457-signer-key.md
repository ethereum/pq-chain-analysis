---
id: gaslessforwarder-75061457-signer-key
format: 2
title: "Gasless forwarder relays any call on one validator's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged key can speak for any user at contracts that trust the forwarder; its controller can change keys."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7506145777371640e4a3642f5e34a9e0495e4591"
  name: "GaslessForwarder"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7506145777371640e4a3642f5e34a9e0495e4591#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the contracts that trust this forwarder switch to one with a post-quantum check."
evidence_level: source
checks:
- id: "stored"
  source: "0x7506145777371640e4a3642f5e34a9e0495e4591"
  file: "contracts/GaslessForwarder.sol"
  line: 62
  has: "require(validators[request.validator], 'GF_VAUTH');"
  says: "the request must name a stored validator"
  for:
  - evidence-1
  - what
- id: "ecdsa"
  source: "0x7506145777371640e4a3642f5e34a9e0495e4591"
  file: "contracts/GaslessForwarder.sol"
  lines: [81, 83]
  has: "address signer = ECDSA.recover("
  says: "the validator's signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x7506145777371640e4a3642f5e34a9e0495e4591"
  file: "contracts/GaslessForwarder.sol"
  line: 85
  has: "require(signer != address(0) && signer == request.validator, 'GF_NV');"
  says: "the recovered address must be the named validator, else the relay reverts"
  for:
  - evidence-1
  - what
- id: "toggle"
  source: "0x7506145777371640e4a3642f5e34a9e0495e4591"
  file: "contracts/GaslessForwarder.sol"
  lines: [134, 137]
  has: "validators[_validator] = _toggle;"
  says: "toggleValidator adds or removes a validator, gated by isAuthorizedController"
  for:
  - evidence-2
  - what
- id: "controller"
  call: "0x7506145777371640e4a3642f5e34a9e0495e4591"
  fn: "controller()(address)"
  is: "0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66"
  says: "the controller at the block"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "rotate-call"
  call: "0x7506145777371640e4a3642f5e34a9e0495e4591"
  data: "0x4022509a00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001"
  from: "0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66"
  is: "0x"
  says: "toggleValidator(0x1111…1111, true) sent by the controller succeeds at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "rotate-denied"
  call: "0x7506145777371640e4a3642f5e34a9e0495e4591"
  data: "0x4022509a00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "KR_AC"
  says: "the same call from another address reverts KR_AC"
  for:
  - evidence-2
- id: "ctrl-validator"
  call: "0x7506145777371640e4a3642f5e34a9e0495e4591"
  fn: "validators(address)(bool)"
  args: ["0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66"]
  is: true
  says: "the controller is itself a stored validator"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeCall requires a stored validator (62) whose ECDSA signature recovers to it (81-85); the controller toggles validators by direct call, as the rotate calls show"
  claims: "c8417380ffa372536f937d2e6eaa1ca4582aa612cfec6459488e74a5af4410e0"
related:
- gaslessforwarder-75061457-rotate-signer-before-migrating
---

## What happens

This forwarder calls a contract for a user and adds the user's address to the call when a listed validator signed the request. A quantum attacker who derives a validator key can act as any user at every contract that trusts this forwarder.

## Evidence

- [executeCall](https://etherscan.io/address/0x7506145777371640e4a3642f5e34a9e0495e4591#code) requires a stored validator and an ECDSA signature that recovers to it.
- [toggleValidator](https://etherscan.io/address/0x7506145777371640e4a3642f5e34a9e0495e4591#code) lets the [controller](https://etherscan.io/address/0x3510d70e9ffcf31c2cb7c000cd65b0ff2272ce66) add or remove validators.

## Reviewer notes

### Mechanism

executeCall (GaslessForwarder.sol, lines 55-103) requires validators[request.validator] (line 62), hashes the request with the chain id, sender and this address, recovers the signer with OpenZeppelin ECDSA.recover over the eth-signed hash (lines 81-83) and requires it to equal request.validator (line 85); then it calls the target with the sender appended. toggleValidator (lines 134-137) sets or clears a validator; it is gated by isAuthorizedController (line 144), msg.sender == controller, with no signature, so the controller keeps it even after moving its own account to code. An eth_call of toggleValidator from the controller succeeds; from another address it reverts KR_AC. executeCall has no pause, so the path is live. Rated MEDIUM (exposure rubric, step 3): the contracts that trust it have to switch to a new forwarder.

### Checks

- eth_getCode at block 26,700,000: 4,901 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x7506145777371640e4a3642f5e34a9e0495e4591: verified, name GaslessForwarder
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
