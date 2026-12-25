---
id: committee-8a8e80e0-signer-key
format: 2
title: "StarkEx data committee attests on forgeable member signatures"
status: candidate
severity: LOW
justification: "A forged attestation only hides batch data; the exchange's operator still has to submit the batch."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1"
  name: "Committee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1#code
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
impact: liveness
action: "Replace the committee with one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1"
  file: "Committee.sol"
  has: "address recovered = ecrecover("
  says: "each signature is recovered with ECDSA"
  line: 80
  for: [evidence-1, what, justification, action]
- id: "member"
  source: "0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1"
  file: "Committee.sol"
  has: "require(isMember[recovered], \"AVAILABILITY_PROVER_NOT_IN_COMMITTEE\");"
  says: "the recovered address must be a member"
  line: 88
  for: [evidence-1, what, justification, action]
- id: "ctor"
  source: "0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1"
  file: "Committee.sol"
  has: "isMember[committeeMembers[idx]] = true;"
  says: "members are set in the constructor"
  lines: [32, 41]
  for: [evidence-1, justification]
- id: "noadd"
  selector: "0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1"
  fn: "addCommitteeMemeber(address)"
  absent: true
  says: "no function adds a member"
  for: [justification]
- id: "req"
  call: "0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1"
  fn: "signaturesRequired()(uint256)"
  is: 1
  says: "signatures required"
  for: [what]
- id: "fact"
  call: "0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1"
  fn: "hasRegisteredFact()(bool)"
  is: "false"
  says: "whether it has registered a fact"
  for: [what]
- id: "uses"
  call: "0xd54f502e184b6b739d7d27a6410a67dc462d69c8"
  fn: "isAvailabilityVerifier(address)(bool)"
  is: "true"
  says: "the dYdX exchange uses this committee"
  args: ["0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1"]
  for: [what, justification]
- id: "frozen"
  call: "0xd54f502e184b6b739d7d27a6410a67dc462d69c8"
  fn: "isFrozen()(bool)"
  is: "true"
  says: "that exchange is frozen"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- committee-8a8e80e0-fixed-signer
---

## What happens

This committee tells a StarkEx exchange that a batch's data is available when one of its members signs with ECDSA. A quantum attacker who derives that key can attest to data nobody has. No funds move on that attestation alone.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1#code) recovers each signature with ECDSA and requires a member set at deployment.

## Reviewer notes

### Mechanism

verifyAvailabilityProof recovers signaturesRequired signatures (1) over the claim hash with ecrecover, requires members in rising order and registers the fact. Members are written only in the constructor. The exchange also needs its operator's transaction and a STARK proof for a state update. Rated LOW (exposure rubric): an auxiliary check through which nothing can be taken; the exchange's governance can name another committee.

### Checks

- eth_getCode at block 26,700,000: 1,369 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x8a8e80e0762243f0df39f2847808b7f6d62e2bb1: verified, name Committee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a withdrawal on a committee signature: the committee holds and pays nothing.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
