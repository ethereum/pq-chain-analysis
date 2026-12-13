---
id: avoqnumbers-668479e9-rotate-signer-before-migrating
format: 2
title: "Number assignments stop if the allocator key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the allocator's account takes real code; governance can set another allocator.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  name: "AvoqNumbers"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x668479e9dc67daff404bffeb22368ba45bfc6c98#code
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
action: "Have the governor propose a fresh allocator before the current allocator key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  file: AvoqNumbers.sol
  line: 625
  has: 'if (err != ECDSA.RecoverError.NoError || signer != allocator) revert BadAllocatorSignature();'
  says: the assignment path recovers the allocator with ECDSA and requires it to equal the stored allocator
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: supply-guard
  source: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  file: AvoqNumbers.sol
  line: 629
  has: 'if (publicRoom() == 0) revert SupplyExhausted();'
  says: the assignment path's global guard beside the per-assignment checks is the supply cap
  for: [what]
- id: room
  call: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  fn: publicRoom()(uint256)
  is: 99977
  says: 99,977 public numbers of room remain at the block, so the signed path runs
  for: [what]
- id: signer-key
  call: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  fn: allocator()(address)
  is: "0x34da8cb756c530c7c8acf4dc6e6dd1c5e6b15461"
  says: the stored allocator at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0x34da8cb756c530c7c8acf4dc6e6dd1c5e6b15461"
  is: empty
  says: the allocator's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  file: AvoqNumbers.sol
  line: 421
  has: 'function proposeAllocator(address newAllocator) external onlyGovernor {'
  says: proposeAllocator queues a fresh allocator and only the governor can call it
  for: [action, evidence-2, justification]
- id: setter-gate
  source: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  file: AvoqNumbers.sol
  line: 417
  has: 'if (msg.sender != governor) revert NotGovernor();'
  says: the setter's gate accepts only the governor
  for: [action, justification]
- id: governor
  call: "0x668479e9dc67daff404bffeb22368ba45bfc6c98"
  fn: governor()(address)
  is: "0xecc9ef338687bda3d0c639cf19e3936ff0a9c676"
  says: the address holding the governor role at the block
  for: [action]
- id: governor-contract
  code: "0xecc9ef338687bda3d0c639cf19e3936ff0a9c676"
  is: contract
  says: the governor role is held by a contract, so the fix runs through that contract's own governance
  for: [action]
sources:
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "skylenet:T-01a261d8-cdfb-7694-8f39-e9ea814d49bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the supply-room read, the plain-key allocator and the governor-only setter all read as the card states."
  claims: "40924e83d5e26fac338099478f97284672fdf7cfa82ceb5c073dde1c00093616"
related: []
---

## What happens

This NFT number contract assigns numbers only with a signature from its allocator key, recovered with ECDSA. The path is live at the block: the allocator is a plain key and supply remains. If that key's account takes real code, assignments stop until governance sets another allocator.

## Evidence

- [the assignment](https://etherscan.io/address/0x668479e9dc67daff404bffeb22368ba45bfc6c98#code) recovers the allocator with ECDSA and requires it to equal the stored allocator (line 625).
- [the contract](https://etherscan.io/address/0x668479e9dc67daff404bffeb22368ba45bfc6c98#readContract) names its allocator, a plain key; a governor proposes another and a timelock applies it.

## Reviewer notes

### Mechanism

_checkAllocatorSignature (src/AvoqNumbers.sol, line 612) recovers at line 624 and requires signer == allocator (line 625). Its guards are per-assignment (deadline, wallet) plus the supply cap, publicRoom() > 0 (line 629). proposeAllocator (line 421, onlyGovernor) queues a change, applyAllocator (line 428) applies it after TIMELOCK, and revokeAllocator (line 446, onlyGovernor) clears it. allocator() is 0x34dA...5461; governor() is 0xeCc9...C676, a contract. Under EIP-8151 a signer whose account has real code is not recovered, so assignments revert BadAllocatorSignature.

### Checks

- Header facts at block 26,590,000; row 631 of the post-snapshot rows (#465, task #1437), family 0xbcd768cb.
- allocator() is 0x34dA...5461, a plain key with nonce 0; publicRoom() is 99,977, so the supply guard has room; governor() is 0xeCc9...C676, a contract.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (the allocator is a plain key, publicRoom() is 99,977, governor() is set to a contract) and filed from checks re-run there.
