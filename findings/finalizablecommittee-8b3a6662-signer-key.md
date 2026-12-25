---
id: finalizablecommittee-8b3a6662-signer-key
format: 2
title: "StarkEx data committee attests on one member's forgeable signature"
status: confirmed
severity: LOW
justification: "A forged attestation only registers a false data-availability fact; this contract moves no funds."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8b3a6662809195453645e37c2005d655f57ca818"
  name: "FinalizableCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b3a6662809195453645e37c2005d655f57ca818#code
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
  source: "0x8b3a6662809195453645e37c2005d655f57ca818"
  file: "Committee.sol"
  has: "address recovered = ecrecover(claimHash, v, r, s);"
  says: "each signature is recovered with ECDSA"
  line: 77
  for: [evidence-1, what, justification, action, notes]
- id: "member"
  source: "0x8b3a6662809195453645e37c2005d655f57ca818"
  file: "Committee.sol"
  has: "require(isMember[recovered], \"AVAILABILITY_PROVER_NOT_IN_COMMITTEE\");"
  says: "the signer must be a member"
  line: 80
  for: [what, justification, action, notes]
- id: "add"
  source: "0x8b3a6662809195453645e37c2005d655f57ca818"
  file: "FinalizableCommittee.sol"
  has: "function addCommitteeMemeber(address newMember) external notFinalized onlyAdmin {"
  says: "an admin adds members until finalized"
  lines: [45, 51]
  for: [evidence-1, justification, notes]
- id: "req"
  call: "0x8b3a6662809195453645e37c2005d655f57ca818"
  fn: "signaturesRequired()(uint256)"
  is: 1
  says: "one signature is required"
  for: [what, notes]
- id: "fin"
  call: "0x8b3a6662809195453645e37c2005d655f57ca818"
  fn: "isFinalized()(bool)"
  is: "false"
  says: "not finalized"
  for: [what, justification, notes]
- id: "admin"
  call: "0x8b3a6662809195453645e37c2005d655f57ca818"
  fn: "isAdmin(address)(bool)"
  is: "true"
  says: "the deployer is an admin"
  args: ["0x5751a83170bea11fe7cda5d599b04153c021f21a"]
  for: [what, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAvailabilityProof recovers 1 required signature against members the admin adds until finalize (not finalized); it only registers a fact"
  claims: "16605f0241d9cbe5ea712de4fc2a5e76f7affba17caf9ff67a120ea8cf25f79d"
related:
- finalizablecommittee-8b3a6662-rotate-signer-before-migrating
---

## What happens

This committee tells a StarkEx exchange that a batch's data is available when its one member signs with ECDSA. A quantum attacker who derives that key can attest to data nobody has. No funds move on that attestation alone.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x8b3a6662809195453645e37c2005d655f57ca818#code) recovers each signature with ECDSA; the admin adds members until finalize.

## Reviewer notes

### Mechanism

verifyAvailabilityProof recovers signaturesRequired signatures (1) over the claim hash with ecrecover, requires members in rising order and registers the fact. Its admin adds members until finalize is called; none can be removed. Rated LOW (exposure rubric): an auxiliary check through which nothing can be taken.

### Checks

- eth_getCode at block 26,700,000: 3,260 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x8b3a6662809195453645e37c2005d655f57ca818: verified, name FinalizableCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a withdrawal on a committee signature: the committee holds and pays nothing.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): kept to what the checks show, the committee only registers a fact; LOW stands.
