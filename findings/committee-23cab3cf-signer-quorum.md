---
id: committee-23cab3cf-signer-quorum
format: 2
title: "ApeX USDC data committee accepts ECDSA attestations"
status: confirmed
severity: LOW
justification: "Forged attestations could hide state data, but the exchange that uses the committee is frozen."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4"
  name: "Committee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4#code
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
  source: "0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4"
  file: "Committee.sol"
  has: "address recovered = ecrecover("
  says: "each signature is recovered with ECDSA"
  line: 77
  for:
  - evidence-1
  - what
- id: "member"
  source: "0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4"
  file: "Committee.sol"
  has: "require(isMember[recovered], \"AVAILABILITY_PROVER_NOT_IN_COMMITTEE\");"
  says: "the recovered address must be a member"
  line: 80
  for:
  - evidence-1
- id: "ctor"
  source: "0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4"
  file: "Committee.sol"
  has: "isMember[committeeMembers[idx]] = true;"
  says: "members are set in the constructor"
  lines: [31, 42]
  for:
  - evidence-1
  - evidence-2
- id: "noadd"
  selector: "0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4"
  fn: "addCommitteeMemeber(address)"
  absent: true
  says: "no function adds a member"
  for:
  - evidence-2
- id: "uses"
  call: "0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb"
  fn: "isAvailabilityVerifier(address)(bool)"
  is: "true"
  says: "the ApeX USDC exchange uses this committee"
  args: ["0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4"]
  for:
  - evidence-3
  - justification
  - action
- id: "frozen"
  call: "0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb"
  fn: "isFrozen()(bool)"
  is: "true"
  says: "that exchange is frozen"
  for:
  - evidence-3
  - what
  - justification
  - action
- id: "req"
  call: "0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4"
  fn: "signaturesRequired()(uint256)"
  is: 3
  says: "signatures required"
  for:
  - what
- id: "fact"
  call: "0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4"
  fn: "hasRegisteredFact()(bool)"
  is: "true"
  says: "whether it has registered a fact"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAvailabilityProof needs constructor-set members; the ApeX exchange that lists it is frozen at the block"
  claims: "c21301922cd040af966b4a65d3dcd045c54edc89e421a0de3fa2049d0a5ab3e1"
related:
- committee-23cab3cf-fixed-signer
---

## What happens

This committee confirms that the ApeX USDC exchange's data is available when three of its members sign with ECDSA. A quantum attacker who derives three keys could attest data nobody has. The exchange is frozen, so no new state is accepted today.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4#code) recovers each signature with ECDSA and requires a member set at deployment.
- Members are [written once](https://etherscan.io/address/0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4#code), at deployment.
- The exchange still [lists this committee](https://etherscan.io/address/0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4) and is frozen at the block.

## Reviewer notes

### Mechanism

verifyAvailabilityProof recovers signaturesRequired signatures over the claim hash with ecrecover and requires each recovered address to be in isMember, sorted ascending; then it registers the fact. isMember is written only in the constructor; the contract has no function to add or remove a member. Rated LOW (exposure rubric): the exchange is frozen, so a forged attestation changes nothing at the block. The path is dormant at the block: the exchange that lists this committee is frozen, so no new state it attests is accepted.

### Checks

- eth_getCode at block 26,700,000: 1,367 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x23cab3cf1aa7b929df5e9f3712aca3a6fb9494e4: verified, name Committee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the members, the exchange and its freeze read at the block; LOW kept (exposure rubric, step 3: a forged attestation changes nothing at the block).