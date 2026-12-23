---
id: crosschainattesterpolicy-00000000-rotate-signer-before-migrating
format: 2
title: Escrow attester policy stops approving if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner Safe can rotate the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000000d35396b5bf9b8d5730bbac62c30bdd'
  name: CrossChainAttesterPolicy
  code: verified
  code_url: https://etherscan.io/address/0x0000000000d35396b5bf9b8d5730bbac62c30bdd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Rotate the signer with setSigner, from the owner Safe, before the signer's account moves to real code.
evidence_level: source
checks:
- id: escrow
  source: '0x0000000000d35396b5bf9b8d5730bbac62c30bdd'
  file: src/CrossChainAttesterPolicy.sol
  line: 8
  has: Rotatable ERC-1271 policy used by Grails cross-chain escrows.
  says: the source names this contract as the signature policy of cross-chain escrows
  for:
  - what
- id: recover
  source: '0x0000000000d35396b5bf9b8d5730bbac62c30bdd'
  file: src/CrossChainAttesterPolicy.sol
  lines:
  - 71
  - 73
  has: if (!paused && ECDSA.tryRecoverCalldata(hash, signature) == signer) {
  says: a hash is approved only when not paused and the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gas-all
  source: '0x0000000000d35396b5bf9b8d5730bbac62c30bdd'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 223
  - 226
  has: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
  says: the recovery forwards all gas and yields address(0) when the precompile returns nothing
  for:
  - what
- id: setter
  source: '0x0000000000d35396b5bf9b8d5730bbac62c30bdd'
  file: src/CrossChainAttesterPolicy.sol
  lines:
  - 37
  - 39
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x0000000000d35396b5bf9b8d5730bbac62c30bdd'
  fn: owner()(address)
  is: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures (of 4 owners)
  for:
  - action
  - evidence-2
- id: signer
  call: '0x0000000000d35396b5bf9b8d5730bbac62c30bdd'
  fn: signer()(address)
  is: '0x18277bfc7e99265ce60c6560c7810ffa5079e932'
  says: the stored signer at the block
  for:
  - evidence-2
- id: signer-eoa
  code: '0x18277bfc7e99265ce60c6560c7810ffa5079e932'
  is: empty
  says: the signer has no code at the block, so its signatures recover today
  for:
  - what
- id: paused
  call: '0x0000000000d35396b5bf9b8d5730bbac62c30bdd'
  fn: paused()(bool)
  is: false
  says: the policy is not paused at the block
  for:
  - what
- id: rotation-tx
  tx: '0x1aeb14269f67777625cebd2c4b11c99f436617e1ddb22812ea8022819f04bc4c'
  to: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  ok: true
  says: the owner Safe executed setSigner to the current signer
  for:
  - evidence-2
- id: rotation-log
  logs: '0x0000000000d35396b5bf9b8d5730bbac62c30bdd'
  topic: '0x2d025324f0a785e8c12d0a0d91a9caa49df4ef20ff87e0df7213a1d4f3157beb'
  from: 25884259
  to: 25884259
  count: 1
  has: 18277bfc7e99265ce60c6560c7810ffa5079e932
  says: in that transaction's block the policy emitted SignerUpdated with the current signer as the new one
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CrossChainAttesterPolicy: approves only signatures that ECDSA recovers to its one stored signer,
    with no ERC-1271 path; its owner, a 3-of-4 Safe, can replace the signer with setSigner first. A key-rotation
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed. Reader''s correction before
    the refuter: the author marked it confirmed with whose empty; it stays a candidate with whose as an open question.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0a1034c6c3b89e1bb36052d1a4675cc880cfe9a6fc48c4466d7d9bf45f8c8e2c"
related: []
---

## What happens

This policy answers signature checks for the cross-chain escrows its source names: it approves a hash only when ECDSA recovers its one stored signer and it is not paused. If that signer's account moves to real code, approvals stop; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0000000000d35396b5bf9b8d5730bbac62c30bdd#code) approves only when the recovered address equals the stored signer.
- [setSigner](https://etherscan.io/address/0x0000000000d35396b5bf9b8d5730bbac62c30bdd#code) lets the owner, a 3-of-4 Safe, replace the signer; it last did so in [this transaction](https://etherscan.io/tx/0x1aeb14269f67777625cebd2c4b11c99f436617e1ddb22812ea8022819f04bc4c).

## Reviewer notes

### Mechanism

isValidSignature (lines 66-75) returns the ERC-1271 magic value only when the policy is not paused and Solady's ECDSA.tryRecoverCalldata of the hash equals the stored signer. tryRecoverCalldata calls the precompile with all remaining gas (ECDSA.sol line 223) and returns address(0) when the precompile returns nothing (line 226), which never equals the non-zero signer, so under EIP-8151 a signer with real code is refused. setSigner (lines 37-39) is onlyOwner and calls _setSigner (lines 77-85), which retires the old signer and stores a new non-zero one. At the block the owner is a Safe 1.4.1 with threshold 3 of 4 owners; the signer 0x18277bfc7e99265ce60c6560c7810ffa5079e932 has no code and nonce 0 (an off-chain KMS key per the source comment, line 36); the policy is not paused. The Safe set this signer in transaction 0x1aeb1426... (setSigner, selector 0x6c19e783).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: isValidSignature has none (lines 66-75); the signer is compared with the recovered address only.
- Ruled out: a fixed gas amount: the precompile gets gas() (ECDSA.sol line 223), so nothing breaks with nobody migrating.
- Ruled out: path closed: the policy is not paused and the signer is set and non-zero at the block; the owner is a live 3-of-4 Safe.
- Ruled out: renouncing ownership: renounceOwnership always reverts (lines 61-63), so the owner cannot drop the setter.
- Ruled out: a rated signature-rechecked issue: the policy checks attestations when the escrow asks; the escrows are other contracts whose rules decide that, and the dossier lists no dependents to read.

### Questions

- Whose money rides on this policy? It holds nothing; the escrows that rely on its approvals are not named by any check here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
