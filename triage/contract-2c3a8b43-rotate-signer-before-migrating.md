---
id: contract-2c3a8b43-rotate-signer-before-migrating
format: 2
title: Slot bridge's posted hashes stop verifying if its signer set takes code
status: candidate
severity: INFORMATIONAL
justification: The registered signer set authorizes every posted slot, and a generation counter covers re-keying before migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2c3a8b4318914be0330cf3a2671f867e28ecf210#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: verifier-call
  bytecode: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  has: f73891a46001600160a01b03165a
  says: the code calls its stored VERIFIER contract (0x65ac9527…91a4) for the signature check, whose own code runs the recovery
  for: [what, evidence-1]
- id: verifier
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  fn: VERIFIER()(address)
  is: "0x65ac9527e5fa09bc9117ca6d35cba766f73891a4"
  says: the stored verifier at the block
  for: [what, evidence-2]
- id: threshold
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  fn: THRESHOLD()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: two signatures of the registered set are required per posted slot
  for: [what, justification]
- id: registered
  call: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  fn: registered()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: three signers are registered at the block, in generation 1
  for: [what, evidence-2]
- id: post-tx
  tx: "0x42026637a8ec2054398ba9971545842438e73e3474576349775db6c0d24ec2ae"
  to: "0x2c3a8b4318914be0330cf3a2671f867e28ecf210"
  ok: true
  says: a post (selector 0x1eabfd7c) succeeded at block 26,557,747
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L473
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: verifier-p256
  bytecode: '0x65ac9527e5fa09bc9117ca6d35cba766f73891a4'
  has: '7f5ac635d8aa3a93e7b3ebbd55769886bc651d06b0cc53b0f63bce3c3e27d2604b'
  says: the verifier's code carries the P-256 curve constant b, beside base64url tables, so it verifies WebAuthn P-256 signatures
  for: [notes]
- id: verifier-rip7212
  bytecode: '0x65ac9527e5fa09bc9117ca6d35cba766f73891a4'
  has: '6101005afa'
  says: and it calls the P-256 verification precompile at 0x100
  for: [notes]
- id: generation-fixed
  call: '0x2c3a8b4318914be0330cf3a2671f867e28ecf210'
  fn: GENERATION()(uint256)
  is: 1
  says: the generation is a constant of the code, 1
  for: [notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified slot-posting bridge stores hashes in bounded slots (slotAt, slotCount, postHash, AlreadyPosted) authorized by a separate verifier contract against a registered signer set of three at threshold two, in generation 1.

## Evidence

- The [code](https://etherscan.io/address/0x2c3a8b4318914be0330cf3a2671f867e28ecf210#code) carries `VERIFIER()`, `THRESHOLD()`, `registered()`, `GENERATION()`, `HOME_CHAIN_ID()`, `postHash(bytes32)` and the BadSignature/BadProof errors.
- `THRESHOLD()` reads 2, `registered()` reads 3, and `VERIFIER()` reads 0x65ac9527…91a4 at block 26,590,000 ([the account](https://etherscan.io/address/0x2c3a8b4318914be0330cf3a2671f867e28ecf210)).

## Reviewer notes

### Mechanism

The contract is the posting side of a message bridge: payloads fill bounded slots (MAX_SLOTS, MAX_PAYLOAD, SlotTaken), each post carries a hash signed by the registered set and checked by the external VERIFIER (a 4,162-byte contract whose own code recovers, reached by a staticcall from this contract), with HOME_CHAIN_ID and ACK constants binding the other side. GENERATION and ACK suggest signer-set rotations are part of the design. At the block the set is live: 3 registered, threshold 2, generation 1. Under EIP-8151 a registered signer's account with real code fails the recovery; below quorum, posting stops until the set is re-keyed (a new generation).

### Checks

- eth_getCode at block 26,590,000: 7,263 bytes on the posting contract and 4,162 bytes on the verifier; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source for either
- GENERATION() reads 1; slotCount() and the slot list read their defaults
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Posting runs: 0x1eabfd7c succeeded 12 times up to block 26,557,748, the last at 26,557,747.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).

### Questions

- Whether posts rest on P-256 keys rather than on secp256k1 signers: the verifier 0x65ac9527 checks WebAuthn P-256 signatures (curve constant, the 0x100 precompile), and the posting contract also carries a P-256 routine beside its one ecrecover site. If the registered keys are P-256, the card belongs to a P-256 pattern, not PQ-17. Which function the ecrecover site serves, and the three registered keys, are read from storage and the post path; neither was decoded.
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the verifier found to check WebAuthn P-256 signatures and the generation fixed in code; the question narrowed to the key type of the registered set; it stays a candidate.
