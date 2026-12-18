---
id: jmdtsettlement-486d8485-rotate-signer-before-migrating
format: 2
title: "Batch settlement stalls when a committee member's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a committee member's account takes real code; the admins can replace the committee."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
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
action: "Replace committee members whose accounts will take real code before the migration, through the admins' setCommittee action."
evidence_level: source
checks:
- id: recover
  source: "0x486d8485990166744dff45a5d0dace82c0894275"
  file: "src/JMDTSettlement.sol"
  lines: [361, 362]
  has: "address rec = ecrecover(digest, v, r, s); if (rec == address(0) || rec != _committee[i]) revert SignerMismatch(i, rec);"
  says: "each batch signature must recover to its committee member"
  for: [what, evidence-1]
- id: setter
  source: "0x486d8485990166744dff45a5d0dace82c0894275"
  file: "src/JMDTSettlement.sol"
  line: 417
  has: "function setCommittee(address[] calldata members) external onlySelf {"
  says: "the committee is replaced through the contract's own admin action"
  for: [justification, action]
- id: committee
  call: "0x486d8485990166744dff45a5d0dace82c0894275"
  fn: "committee()(address[])"
  is: ["0x1f9577f2b6cd05354dcfe0274b45330e5a3ec103", "0xdd4fa0e62e28555b5c627f0254e743c67c5a2870", "0x0e48949dfacfc9d185c57ac67065d76a3b2e7a78", "0x7042a24a96b331c04894c5b2ae264c91972e5021"]
  says: "the committee has four members"
  for: [evidence-2]
- id: member-code
  code: "0x1f9577f2b6cd05354dcfe0274b45330e5a3ec103"
  is: "empty"
  says: "the first committee member is a plain key"
  for: [justification]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleBatch -> _verifyCommittee (361-362) requires ecrecover == _committee[i]; setCommittee (417) is onlySelf via 2-of-3 propose/confirm/execute; no ERC-1271 path."
  claims: "8272c5c327eccb53e85134bf1194283256bb0ca29eabeaee3b7ec1e2c6f482ef"
related: []
---

## What happens

This settlement contract accepts a batch only when a quorum of its committee signs it, each signature recovered with ecrecover and matched to a committee member. If a member's account takes real code its signatures stop counting, so batches stall until the admins set a new committee.

## Evidence

- [_verifyCommittee](https://etherscan.io/address/0x486d8485990166744dff45a5d0dace82c0894275#code) recovers each signature and requires the committee member at its bitmap slot.
- [setCommittee](https://etherscan.io/address/0x486d8485990166744dff45a5d0dace82c0894275#code) is reachable only through the admins' propose and confirm actions.

## Reviewer notes

### Mechanism

settleBatch (288-329) hashes the header and calls _verifyCommittee, which walks the signer bitmap, recovers each signature with ecrecover and requires it to equal _committee[i] (361-362). setCommittee (417-419) is onlySelf, so it runs only through the admins' proposed action (propose/confirm at 380-415) after the timelock. Under EIP-8151 a member whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 15 of the post-snapshot rows (#465, task #1436).
- The committee has four members, all plain keys with nonce 0; the contract is not paused.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
