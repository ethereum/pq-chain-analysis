---
id: committee-bf2f433d-signer-key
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
  address: "0xbf2f433d62456ca53e386d3dfd3000e4c497d377"
  name: "Committee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf2f433d62456ca53e386d3dfd3000e4c497d377#code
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
  source: "0xbf2f433d62456ca53e386d3dfd3000e4c497d377"
  file: "Committee.sol"
  line: 80
  has: "address recovered = ecrecover("
  says: "each signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "member"
  source: "0xbf2f433d62456ca53e386d3dfd3000e4c497d377"
  file: "Committee.sol"
  line: 88
  has: "require(isMember[recovered], \"AVAILABILITY_PROVER_NOT_IN_COMMITTEE\");"
  says: "the recovered address must be a member"
  for: [evidence-1, what, justification, action, notes]
- id: "ctor"
  source: "0xbf2f433d62456ca53e386d3dfd3000e4c497d377"
  file: "Committee.sol"
  lines: [32, 41]
  has: "isMember[committeeMembers[idx]] = true;"
  says: "members are set in the constructor"
  for: [evidence-1, justification, notes]
- id: "noadd"
  selector: "0xbf2f433d62456ca53e386d3dfd3000e4c497d377"
  fn: "addCommitteeMemeber(address)"
  absent: true
  says: "no function adds a member"
  for: [justification, notes]
- id: "req"
  call: "0xbf2f433d62456ca53e386d3dfd3000e4c497d377"
  fn: "signaturesRequired()(uint256)"
  is: "1"
  says: "signatures required"
  for: [what, notes]
- id: "fact"
  call: "0xbf2f433d62456ca53e386d3dfd3000e4c497d377"
  fn: "hasRegisteredFact()(bool)"
  is: "true"
  says: "whether it has registered a fact"
  for: [what, notes]
- id: "ident"
  call: "0xbf2f433d62456ca53e386d3dfd3000e4c497d377"
  fn: "identify()(string)"
  is: "StarkWare_Committee_2019_1"
  says: "the contract identifies as a StarkWare committee"
  for: [what]
- id: "m1"
  call: "0xbf2f433d62456ca53e386d3dfd3000e4c497d377"
  fn: "isMember(address)(bool)"
  args: ["0xb2849cbc25853685bfc4815ab51d28e810606a48"]
  is: "true"
  says: "0xb2849cbc, named at deployment, is a member"
  for: [what]
- id: "deploy"
  tx: "0x86eccd4b5eb339405a72c4d844e6b78310213d8c20e7c59242c8cb1a32e05bec"
  ok: true
  says: "the transaction that created the committee, whose arguments list one member and one signature required"
  for: [what]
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
  note: "tools/verify_card.py, another model, from --prepare: verifyAvailabilityProof recovers 1 required signature against its one constructor-set member (m1, deploy) and only registers a fact"
  claims: "edee2300756854d4f3c513457beeb84c57d80ec0a28f3b35209571bbd63adea8"
related:
- committee-bf2f433d-fixed-signer
---

## What happens

This committee tells a StarkEx exchange that a batch's data is available when its one member signs with ECDSA. A quantum attacker who derives that key can attest to data nobody has. No funds move on that attestation alone.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0xbf2f433d62456ca53e386d3dfd3000e4c497d377#code) recovers each signature with ECDSA and requires a member set at deployment.

## Reviewer notes

### Mechanism

verifyAvailabilityProof recovers signaturesRequired signatures (1) over the claim hash with ecrecover, requires members in rising order and registers the fact. Members are written only in the constructor. Rated LOW (exposure rubric): an auxiliary check through which nothing can be taken.

### Checks

- eth_getCode at block 26,700,000: 1,351 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xbf2f433d62456ca53e386d3dfd3000e4c497d377: verified, name Committee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a withdrawal on a committee signature: the committee holds and pays nothing.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): kept to what the checks show, the committee only registers a fact; LOW stands.
