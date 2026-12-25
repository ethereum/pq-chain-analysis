---
id: jmdtsettlement-486d8485-signer-quorum
format: 2
title: "JMDT settlement records batches on committee ECDSA signatures"
status: confirmed
severity: LOW
justification: "Forged committee keys record a false batch; the contract holds no funds and its admins can set a new anchor."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x486d8485990166744dff45a5d0dace82c0894275"
  name: "JMDTSettlement"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x486d8485990166744dff45a5d0dace82c0894275#code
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
action: "Deploy a settlement contract that checks post-quantum committee signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x486d8485990166744dff45a5d0dace82c0894275"
  file: "src/JMDTSettlement.sol"
  lines: [361, 362]
  has: "address rec = ecrecover(digest, v, r, s); if (rec == address(0) || rec != _committee[i]) revert SignerMismatch(i, rec);"
  says: "each batch signature must recover to its committee member"
  for:
  - evidence-1
  - what
- id: "committee"
  call: "0x486d8485990166744dff45a5d0dace82c0894275"
  fn: "committee()(address[])"
  is: ["0x1f9577f2b6cd05354dcfe0274b45330e5a3ec103", "0xdd4fa0e62e28555b5c627f0254e743c67c5a2870", "0x0e48949dfacfc9d185c57ac67065d76a3b2e7a78", "0x7042a24a96b331c04894c5b2ae264c91972e5021"]
  says: "the committee has four members"
  for:
  - evidence-2
  - what
- id: "records"
  source: "0x486d8485990166744dff45a5d0dace82c0894275"
  file: "src/JMDTSettlement.sol"
  lines: [307, 314]
  has: "settlementOf[h.batchIndex] = sh"
  says: "once the committee check passes, the batch's hash is recorded"
  for:
  - what
- id: "reanchor"
  source: "0x486d8485990166744dff45a5d0dace82c0894275"
  file: "src/JMDTSettlement.sol"
  line: 466
  has: "function reanchor("
  says: "the admins can set a new anchor"
  for:
  - notes
  - justification
  - action
- id: "setter"
  source: "0x486d8485990166744dff45a5d0dace82c0894275"
  file: "src/JMDTSettlement.sol"
  line: 417
  has: "function setCommittee(address[] calldata members) external onlySelf {"
  says: "the committee is replaced through the contract's own admin action"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: _verifyCommittee requires each ecrecover result to equal its committee member (361-362) before a batch hash is recorded (307-314); setCommittee is onlySelf through the admins' actions"
  claims: "fb00dd3c52a252bd71b4790943c315f37e7a93fe004ddfe255b693ed912ee98b"
related:
- jmdtsettlement-486d8485-rotate-signer-before-migrating
---

## What happens

This contract records settled batches of the JMDT chain when a quorum of its committee has signed them with ECDSA. A quantum attacker who derives those keys can record a false batch. No funds move here.

## Evidence

- [_verifyCommittee](https://etherscan.io/address/0x486d8485990166744dff45a5d0dace82c0894275#code) recovers each signature and requires the committee member at its bitmap slot.
- [setCommittee](https://etherscan.io/address/0x486d8485990166744dff45a5d0dace82c0894275#code) is reachable only through the admins' propose and confirm actions.

## Reviewer notes

### Mechanism

settleBatch (288-329) hashes the header and calls _verifyCommittee, which walks the signer bitmap, recovers each signature with ecrecover and requires it to equal _committee[i] (361-362). setCommittee (417-419) is onlySelf, so it runs only through the admins' proposed action (propose/confirm at 380-415) after the timelock. Rated LOW (exposure rubric): the check records a batch header and moves nothing.

### Checks

- eth_getCode at block 26,700,000: 13,757 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x486d8485990166744dff45a5d0dace82c0894275: verified, name JMDTSettlement
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
