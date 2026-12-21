---
id: contract-857ad4f3-fixed-gas-recovery
format: 2
title: Oraclize random-number consumer's proof check fails for every callback
status: candidate
severity: CRITICAL
justification: The proof check gives the recovery a fixed 3,000 gas and the contract has no function to change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x857ad4f3f15c65f5519eedf5f904a499a1658c32'
  code: bytecode
  code_url: https://etherscan.io/address/0x857ad4f3f15c65f5519eedf5f904a499a1658c32#code
  copies: 2
  family: 38524b81aa3f3a76260e149967d9a2d4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x857ad4f3f15c65f5519eedf5f904a499a1658c32'
  has: 60006001610bb8f1
  says: a CALL to precompile 0x01 with a constant gas of 3,000
  for:
  - evidence-1
  - justification
  - what
- id: proof
  selector: '0x857ad4f3f15c65f5519eedf5f904a499a1658c32'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Oraclize callback that carries a proof, __callback(bytes32,string,bytes)
  for:
  - justification
  - what
- id: query
  selector: '0x857ad4f3f15c65f5519eedf5f904a499a1658c32'
  fn: update()
  says: update() sends the Oraclize query
  for:
  - justification
  - what
- id: oar
  storage: '0x857ad4f3f15c65f5519eedf5f904a499a1658c32'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 0 holds the Oraclize address resolver
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x857ad4f3f15c65f5519eedf5f904a499a1658c32'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: oldone
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce at block 12,000,000
  for:
  - what
- id: oldnow
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'same nonce at the block: no transaction since'
  for:
  - what
- id: newone
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: Provable sender nonce at block 14,000,000 (January 2022)
  for:
  - what
- id: newnow
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'same nonce at the block: no transaction since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-857ad4f3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize random-number consumer: the callback''s proof check calls the recovery precompile
    with a constant 3,000 gas; only both __callback variants and update(), no owner, setter, withdrawal or proxy,
    so nothing changes the gas: re-rated from MEDIUM to CRITICAL PQ-14. Holds 0 ETH; the oracle''s senders unchanged
    since January 2022 (nonces 584,553 and 63,426). Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code has the bytes 60006001610bb8f1 (a CALL to 0x01 with a constant 3,000 gas); the callback and update selectors, the slot 0 resolver, zero ETH and the frozen sender nonces all match on the node."
  claims: "760c12196af83eb79442d44bfb2a2b48f6330c6f95b3ed71806b8c23fcd465af"
related: []
---

## What happens

It asks Oraclize for a random number and checks the proof on the callback. Its signature recovery gets a fixed 3,000 gas, too little after the change, so every proved callback fails. It holds nothing, and the oracle's known callback senders have sent nothing since January 2022.

## Evidence

- The [contract's code](https://etherscan.io/address/0x857ad4f3f15c65f5519eedf5f904a499a1658c32#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Decompiled bytecode (unverified). update() (0xa2e62045) sends an Oraclize random query through the resolver stored in slot 0 (0x1d3b2638..., the Oraclize address resolver). __callback(bytes32,string,bytes) (0x38bbfa50) requires msg.sender == the connector's cbAddress() and runs the random-datasource proof check, which verifies ECDSA signatures by a CALL to precompile 0x01 with gas pushed as the constant 0x0bb8 (bytes 60006001610bb8f1). The dispatcher has three selectors only: __callback(bytes32,string) 0x27dc297e, __callback(bytes32,string,bytes) 0x38bbfa50, update() 0xa2e62045. None writes a gas value; the gas is a code constant; the contract is not a proxy and has no DELEGATECALL, so nothing can change it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an owner path that settles without the proof: no owner, setter or withdraw selector in the dispatcher (three functions only).
- Ruled out: an upgrade: not a proxy, no DELEGATECALL (scaffold facts).
- Ruled out: funds locked: the address holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
