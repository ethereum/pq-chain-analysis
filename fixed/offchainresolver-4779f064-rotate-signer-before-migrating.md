---
id: offchainresolver-4779f064-rotate-signer-before-migrating
format: 2
title: Resolver signers need a new key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A listed signer whose account takes real code stops recovering; the owner can add another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x4779f06421d5004f379a501aad377f9d93cacf13#code
  copies: 1
  upgradeable: 'no'
  admin: '0x328ebc7bb2ca4bf4216863042a960e3c64ed4c10'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with setSigners before a listed signer moves its account to real code.
evidence_level: source
checks:
- id: name
  source: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  file: src/OffchainResolver.sol
  line: 24
  has: contract OffchainResolver is
  says: the contract is named OffchainResolver
  for:
  - name
- id: ecdsa
  source: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  file: src/SignatureVerifier.sol
  line: 48
  has: address signer = ECDSA.recover(
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-whole
  source: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  file: src/SignatureVerifier.sol
  lines:
  - 40
  - 57
  has: ECDSA.recover(
  says: the whole verify function recovers with ECDSA and returns the signer
  for:
  - notes
- id: compare
  source: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  file: src/OffchainResolver.sol
  lines:
  - 65
  - 71
  has: signers[signer],
  says: resolveWithProof requires the recovered signer to be in the signers mapping
  for:
  - evidence-1
  - justification
  - what
- id: setsigners
  source: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  file: src/OffchainResolver.sol
  line: 84
  has: function setSigners(address[] calldata _signers) external onlyOwner {
  says: setSigners is owner-only
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  fn: owner()(address)
  is: '0x328ebc7bb2ca4bf4216863042a960e3c64ed4c10'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x328ebc7bb2ca4bf4216863042a960e3c64ed4c10'
  is: empty
  says: the owner holds no code
  for:
  - action
  - evidence-2
  - justification
- id: created
  logs: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 18939151
  to: 18939151
  has: 37907c841d4e34219f804976706e534653ebc6f3
  says: the constructor event names the first signer
  for:
  - notes
- id: s1
  call: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  fn: signers(address)(bool)
  args:
  - '0x37907c841d4e34219f804976706e534653ebc6f3'
  is: true
  says: that address reads true in the list
  for:
  - what
- id: s1-code
  code: '0x37907c841d4e34219f804976706e534653ebc6f3'
  is: empty
  says: it holds no code
  for:
  - what
- id: s2
  call: '0x4779f06421d5004f379a501aad377f9d93cacf13'
  fn: signers(address)(bool)
  args:
  - '0x328ebc7bb2ca4bf4216863042a960e3c64ed4c10'
  is: true
  says: the owner address also reads true in the list
  for:
  - what
- id: s2-code
  code: '0x328ebc7bb2ca4bf4216863042a960e3c64ed4c10'
  is: empty
  says: it holds no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x4779f064, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A listed signer whose account takes real code stops recovering; the owner
    can add another signer first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires signers[signer] (OffchainResolver.sol:65-71) from ECDSA.recover (SignatureVerifier.sol:48); setSigners onlyOwner only adds (84-89); both signers and owner read no code"
  claims: "3d1c9591dbc99238306125a2217fe95efd89b6918b92c17a9b46dc57595fb8c6"
related: []
---

## What happens

resolveWithProof recovers a signer from a response with ECDSA and requires that address to be in the stored signer list. Two addresses read true in the list, neither with code. A signer that moves to real code stops counting.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x4779f06421d5004f379a501aad377f9d93cacf13#code) requires the recovered address to be a stored signer.
- [setSigners](https://etherscan.io/address/0x4779f06421d5004f379a501aad377f9d93cacf13#code) is restricted to the owner, who reads as an address with no code.

## Reviewer notes

### Mechanism

ecdsa recovers the signer, compare matches it against the signers mapping, setsigners is the owner-only function that sets entries true; owner and owner-code read the owner. The two listed signers come from the constructor event (logs) and read true (s1, s2).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: ecdsa-whole shows the whole verify function with a recovery and no other branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
