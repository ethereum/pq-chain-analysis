---
id: committee-7249082b-signer-quorum
format: 2
title: "ApeX USDT data committee accepts ECDSA attestations"
status: confirmed
severity: LOW
justification: "Forged attestations could hide state data, but the exchange that uses the committee is frozen."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7249082bfafe9bca502d38a686ef3df37a0cf800"
  name: "Committee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7249082bfafe9bca502d38a686ef3df37a0cf800#code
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
action: "Before any restart, register a committee contract that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x7249082bfafe9bca502d38a686ef3df37a0cf800"
  file: "Committee.sol"
  has: "address recovered = ecrecover("
  says: "each signature is recovered with ECDSA"
  line: 77
  for:
  - evidence-1
  - what
- id: "member"
  source: "0x7249082bfafe9bca502d38a686ef3df37a0cf800"
  file: "Committee.sol"
  has: "require(isMember[recovered], \"AVAILABILITY_PROVER_NOT_IN_COMMITTEE\");"
  says: "the recovered address must be a member"
  line: 80
  for:
  - evidence-1
- id: "ctor"
  source: "0x7249082bfafe9bca502d38a686ef3df37a0cf800"
  file: "Committee.sol"
  has: "isMember[committeeMembers[idx]] = true;"
  says: "members are set in the constructor"
  lines: [31, 42]
  for:
  - evidence-1
  - evidence-2
- id: "noadd"
  selector: "0x7249082bfafe9bca502d38a686ef3df37a0cf800"
  fn: "addCommitteeMemeber(address)"
  absent: true
  says: "no function adds a member"
  for:
  - evidence-2
- id: "uses"
  call: "0xe53a6ed882eb3f90cce0390ddb04c876c5482e6b"
  fn: "isAvailabilityVerifier(address)(bool)"
  is: "true"
  says: "the ApeX USDT exchange uses this committee"
  args: ["0x7249082bfafe9bca502d38a686ef3df37a0cf800"]
  for:
  - evidence-3
  - justification
  - action
- id: "frozen"
  call: "0xe53a6ed882eb3f90cce0390ddb04c876c5482e6b"
  fn: "isFrozen()(bool)"
  is: "true"
  says: "that exchange is frozen"
  for:
  - evidence-3
  - what
  - justification
  - action
- id: "req"
  call: "0x7249082bfafe9bca502d38a686ef3df37a0cf800"
  fn: "signaturesRequired()(uint256)"
  is: 3
  says: "signatures required"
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
  note: "tools/verify_card.py, another model, from --prepare: verifyAvailabilityProof recovers with ecrecover (line 77) and needs members set only in the constructor (31-42); the exchange lists it and is frozen"
  claims: "bbba07f375b92370d03b85c8701a5d8199be10de0bfe97b955565519141bd045"
related:
- committee-7249082b-fixed-signer
---

## What happens

This committee confirms that the ApeX USDT exchange's data is available when three of its members sign with ECDSA. A quantum attacker who derives three keys could attest data nobody has. The exchange is frozen, so no new state is accepted today.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x7249082bfafe9bca502d38a686ef3df37a0cf800#code) recovers each signature with ECDSA and requires a member set at deployment.
- Members are [written once](https://etherscan.io/address/0x7249082bfafe9bca502d38a686ef3df37a0cf800#code), at deployment.
- The exchange still [lists this committee](https://etherscan.io/address/0x7249082bfafe9bca502d38a686ef3df37a0cf800) and is frozen at the block.

## Reviewer notes

### Mechanism

verifyAvailabilityProof recovers signaturesRequired signatures over the claim hash with ecrecover and requires each recovered address to be in isMember, sorted ascending; then it registers the fact. isMember is written only in the constructor; the contract has no function to add or remove a member. Rated LOW (exposure rubric): the exchange is frozen, so a forged attestation changes nothing at the block.

### Checks

- eth_getCode at block 26,700,000: 1,367 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x7249082bfafe9bca502d38a686ef3df37a0cf800: verified, name Committee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
