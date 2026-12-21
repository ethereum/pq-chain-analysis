---
id: contract-8e2cf2d0-fixed-gas-recovery
format: 2
title: Random-number relay rejects every oracle proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its proof check gives the signature recovery a fixed 3,000 gas, so it always fails, and the code
  cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d'
  code: bytecode
  code_url: https://etherscan.io/address/0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d#code
  copies: 2
  family: 78f599adbc8ee614a469f09594a331c7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Stop requesting randomness from this contract before EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d'
  has: 60208160808360006001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callback
  bytecode: '0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d'
  has: 33600160a060020a03161415156101f257600080fd5b6101fd84848461051e565b60ff161561020a57600080fd
  says: the callback requires the oracle as sender and reverts unless the proof check returns 0
  for:
  - evidence-2
  - what
- id: deliver
  bytecode: '0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d'
  has: 6000908152600560205260409020805477ffffffffffffffffffffffffffffffffffffffffffffffff191663ffffffff
  says: a request stores a target address and selector per query id, which the callback later calls
  for:
  - what
- id: oracle
  bytecode: '0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize address resolver as a constant
  for:
  - what
- id: no-proxy
  storage: '0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: n-old-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the older callback sender's count at block 12,000,000
  for:
  - what
- id: n-old-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: nothing sent since'
  for:
  - what
- id: n-new-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the newer sender's count at block 13,000,000
  for:
  - what
- id: n-new-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count at block 14,000,000 (2022-01-13)
  for:
  - what
- id: n-new-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: nothing sent since January 2022'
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
- who: r-8e2cf2d0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize random-number relay: the only call to 0x01 has a constant 3,000 gas and the
    proof ignores its success flag, so every proof fails and the callback reverts under EIP-8151; no proxy, upgrade,
    DELEGATECALL or admin. PQ-14 CRITICAL, re-rated from MEDIUM. Holds /bin/bash; dormant (connector accepts no
    known sender, but its resolver can be reset). Refuter agreed; no corrections. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas confirms a literal 3,000-gas CALL to precompile 0x01 (610bb8f1) and no-proxy/no-upgrade leave no update path, so every proof fails under EIP-8151 (PQ-14)."
  claims: "2235613ab3372980fe46815889540e3f260a538f1d7b3aad75d200f844eda2a5"
related: []
---

## What happens

It asks Oraclize for random numbers and passes each to the requesting contract after checking the oracle's proof. The proof check gives the signature recovery a fixed 3,000 gas; under EIP-8151 every proof fails and delivery reverts. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d#code) calls the recovery precompile with a constant 3,000 gas inside its proof check.
- The [callback](https://etherscan.io/address/0x8e2cf2d061197e8eeccdbb292a4a61d8579cdd4d#code) reverts unless the oracle sends it and the proof check returns success.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. getRandom-style request (selector 0x63d4d870) charges the oracle price, queries the 'random' data source and stores the caller-given target address and 4-byte selector per query id (mapping at slot 5). The callback __callback(bytes32,string,bytes) (0x38bbfa50) requires msg.sender to be the oracle's callback address, runs the random-datasource proof check at 0x051e (returns 0 on success, 1 for a bad prefix, 2 for a failed proof) and reverts on anything but 0; it then calls the stored target with the stored selector. The two-argument callback forwards an empty proof, which fails. Inside the proof check, the routine at 0x22ab calls precompile 0x01 with gas PUSH2 0x0bb8 (3,000), stores the success flag and reads its output buffer, which is the input buffer (the hash) when the call fails; it is tried with v=27 and v=28 and compared with the address derived from the expected public key. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call runs out of gas, the comparison fails and the callback reverts for every honest proof. No proxy slot, no DELEGATECALL, no upgrade or owner function: the gas cannot be changed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and upgradeTo(address) is absent; the code has no DELEGATECALL.
- Ruled out: a delivery path that skips the proof: the only other callback, __callback(bytes32,string), forwards an empty proof, which the proof check rejects.
- Ruled out: a wrong verdict that pays out: a failed recovery leaves the hash in the output buffer, which does not match the expected key, so the check fails closed (revert), not open.
- Ruled out: consumers: the dossier lists no dependents and no calls in the last 90 days; which contracts requested randomness here would need logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
