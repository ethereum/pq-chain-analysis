---
id: ringsubmitter-87f5d224-signed-shortcut-lost
format: 2
title: Loopring ring orders signed by accounts with real code stop counting
status: confirmed
severity: INFORMATIONAL
justification: Only the signed order path is lost; the owner can still register the order hash by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87f5d2243c2a2ae2d8934626739df6c5239d14ad'
  name: RingSubmitter
  code: verified
  code_url: https://etherscan.io/address/0x87f5d2243c2a2ae2d8934626739df6c5239d14ad#code
  copies: 2
  family: 4b62d0939d2d0354ada1017232d547d7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register order hashes on chain, or submit rings directly, instead of signing, after moving to real code.
evidence_level: source
checks:
- id: ownersig
  source: '0x87f5d2243c2a2ae2d8934626739df6c5239d14ad'
  file: RingSubmitter.sol
  lines:
  - 1575
  - 1590
  has: ctx.orderRegistry.isOrderHashRegistered(
  says: an unsigned order counts if its owner registered the hash; a signed one is checked with verifySignature
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x87f5d2243c2a2ae2d8934626739df6c5239d14ad'
  file: RingSubmitter.sol
  line: 987
  has: return signer == ecrecover(
  says: the signature check compares the ECDSA-recovered address with the signer
  for:
  - evidence-1
  - what
- id: register
  source: '0x87f5d2243c2a2ae2d8934626739df6c5239d14ad'
  file: RingSubmitter.sol
  lines:
  - 365
  - 367
  has: msg.sender needs to be the broker of the order.
  says: the registry registers an order hash for the caller, with no signature
  for:
  - action
  - justification
  - what
- id: regaddr
  call: '0x87f5d2243c2a2ae2d8934626739df6c5239d14ad'
  fn: orderRegistryAddress()(address)
  is: '0x362eD516f2E8eEab895043AF976864126BdD9C7b'
  says: the order registry this submitter asks
  for:
  - action
  - justification
- id: miner
  source: '0x87f5d2243c2a2ae2d8934626739df6c5239d14ad'
  file: RingSubmitter.sol
  lines:
  - 1099
  - 1102
  has: return (msg.sender == mining.miner);
  says: a miner that sends the rings itself needs no signature
  for:
  - action
- id: delegate
  call: '0x87f5d2243c2a2ae2d8934626739df6c5239d14ad'
  fn: delegateAddress()(address)
  is: '0xe2466deb9536a69bf8131ecd0c267ee41dd1cda0'
  says: the trade delegate that moves tokens for this submitter
  for:
  - what
- id: suspended
  call: '0xe2466deb9536a69bf8131ecd0c267ee41dd1cda0'
  fn: suspended()(bool)
  is: 'true'
  says: the trade delegate is suspended at the block
  for:
  - what
- id: ringindex
  call: '0x87f5d2243c2a2ae2d8934626739df6c5239d14ad'
  fn: ringIndex()(uint64)
  is: '0'
  says: no ring has been settled through this submitter
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-87f5d224-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: submitRings checks each order with checkOwnerSignature: with no signature it asks the order registry
    whether the owner registered the hash, else the on-chain order book; with a signature it calls MultihashUtil.verifySignature,
    which compares ecrecover''s result with order.owner. The miner signs unless it sends the rings itself. Transfers
    go through the trade delegate, which is suspended at the block. INFORMATIONAL PQ-19 (was LOW), as the author
    found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkOwnerSignature takes an ECDSA signature (ecrecover only, no ERC-1271) or a registered hash, and the deployed registry exposes registerOrderHash, so only the signed shortcut is lost: PQ-19 INFORMATIONAL fits."
  claims: "da48a2d3e1dbe377d8283366aadee94e80dce91a589219b9d40180d4287ef769"
related: []
---

## What happens

This Loopring ring submitter settles orders whose owner signed them with ECDSA, or whose hash the owner registered on chain. An owner whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. Its token mover is suspended at the block and no ring has settled here.

## Evidence

- [checkOwnerSignature](https://etherscan.io/address/0x87f5d2243c2a2ae2d8934626739df6c5239d14ad#code) accepts an ECDSA signature or a hash the owner registered in the order registry.

## Reviewer notes

### Mechanism

submitRings checks each order with checkOwnerSignature: with no signature it asks the order registry whether the owner registered the hash, else the on-chain order book; with a signature it calls MultihashUtil.verifySignature, which compares ecrecover's result with order.owner. The miner signs unless it sends the rings itself. Transfers go through the trade delegate, which is suspended at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: verifySignature only compares ecrecover's result (line 987).
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all gas.
- Ruled out: no ring has settled here (ringIndex is 0), so no signed order is held by anyone that would be rechecked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
