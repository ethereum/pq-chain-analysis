---
id: contract-8dfbb7ee-signer-key
format: 2
title: "Exchange data committee attests on one member's forgeable signature"
status: confirmed
severity: LOW
justification: "A forged attestation only hides batch data; the exchange's operator still has to submit the batch."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df#code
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
evidence_level: bytecode
checks:
- id: "id"
  call: "0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df"
  fn: "identify()(string)"
  is: "ZkDex_Committee_2023_10"
  says: "the contract identifies itself as a StarkEx data committee"
  for: [what]
- id: "registered"
  call: "0x6b19ca7b1ba7c072b5c9eb486cb5aeab62e87999"
  fn: "isAvailabilityVerifier(address)(bool)"
  args: ["0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df"]
  is: "true"
  says: "the exchange lists this committee as an availability verifier"
  for: [what, justification, notes]
- id: "operator"
  bytecode: "0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df"
  has: "434f4d4d49545445455f4f4e4c595f4f50455241544f52"
  says: "proofs from anyone but the exchange's operator revert COMMITTEE_ONLY_OPERATOR"
  for: [what, notes]
- id: "required"
  call: "0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df"
  fn: "signaturesRequired()(uint256)"
  is: "1"
  says: "one member signature is required"
  for: [what, justification, action, notes]
- id: "ecrecover"
  bytecode: "0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df"
  has: "5afa158015610423"
  says: "the recovery call forwards all remaining gas"
  for: [evidence-1, what, justification, action, notes]
- id: "members"
  bytecode: "0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df"
  has: "601f1901516001600160a01b03811660009081526003602052919091205490925060ff16905061048a"
  says: "the recovered address is looked up in the member mapping (slot 3) and the call reverts if it is not a member"
  for: [evidence-1, what, notes]
- id: "member"
  call: "0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df"
  fn: "isMember(address)(bool)"
  args: ["0xf6569fedd0010f0e62ab432a8af77e9d108fbbb5"]
  is: "true"
  says: "0xf6569fed is a committee member"
  for: [what]
- id: "never-used"
  call: "0x6b19ca7b1ba7c072b5c9eb486cb5aeab62e87999"
  fn: "getSequenceNumber()(uint256)"
  is: "0"
  says: "the exchange has never had a state update"
  for: [what]
- id: "governance"
  call: "0x6b19ca7b1ba7c072b5c9eb486cb5aeab62e87999"
  fn: "registerAvailabilityVerifier(address,string)()"
  args: ["0x000000000000000000000000000000000000dEaD", "x"]
  reverts_with: "ONLY_GOVERNANCE"
  says: "the exchange registers availability verifiers only by its governance"
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: only the exchange's operator may ask (COMMITTEE_ONLY_OPERATOR); one member signature recovered via ecrecover; the exchange lists it and registers verifiers only by governance"
  claims: "e0e01d570be8be7d3b72d50a62295997d9e7c164af19445c34feb74cd76f039f"
related:
- contract-8dfbb7ee-fixed-signer
---

## What happens

This committee tells an exchange that a batch's data is available when its one member signs with ECDSA, and only the exchange's operator may ask. A quantum attacker who derives that key can attest to data nobody has. No funds move on that alone.

## Evidence

- The [contract's code](https://etherscan.io/address/0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df#code) recovers each signer and looks it up in its member list.

## Reviewer notes

### Mechanism

Unverified code. verifyAvailabilityProof asks the exchange whether the caller is its operator, needs one signature, recovers it with ecrecover over the claim hash, looks the address up in the member mapping and registers the fact. No function adds or removes a member. Rated LOW (exposure rubric): an auxiliary check through which nothing can be taken.

### Checks

- eth_getCode at block 26,700,000: 1,683 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x8dfbb7ee1979aa58ec0e56c9ea5f08b826f5e6df: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a withdrawal on a committee signature: the committee holds and pays nothing.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): kept to what the checks show; LOW stands.
