---
id: contract-e75c693c-rotate-signer-before-migrating
format: 2
title: Swap executor stops accepting swaps if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the owner can install a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  code: bytecode
  code_url: https://etherscan.io/address/0xe75c693cc30c7d1422679a00bb242d5336431e59#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Propose a new signer and have its key accept before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: name
  bytecode: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  has: 4e6f7661537761704578656375746f72
  says: the code carries the EIP-712 domain name NovaSwapExecutor
  for:
  - what
- id: ecrec
  bytecode: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  has: 6002541691160361123d
  says: the recovered address is compared with the signer stored in slot 2, and a mismatch branches away
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  slot: '0x2'
  is: '0x0000000000000000000000002e1a6ae7bd0fe7b5a207562f94b577e2854af259'
  says: slot 2 holds the authorized signer
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x2e1a6ae7bd0fe7b5a207562f94b577e2854af259'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-1
- id: owner
  storage: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  slot: '0x4'
  is: '0x000000000000000000000000c0b5503c5db40f37d446364d651653c66aa664f5'
  says: slot 4 holds the owner that proposes signers
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0xc0b5503c5db40f37d446364d651653c66aa664f5'
  min: 15
  says: the owner is an account that has sent transactions
  for:
  - evidence-3
- id: propose
  call: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  data: '0xeafea0a90000000000000000000000001111111111111111111111111111111111111111'
  from: '0xc0b5503c5db40f37d446364d651653c66aa664f5'
  is: 0x
  says: the owner can propose a new signer
  for:
  - action
  - evidence-3
  - justification
- id: propose-other
  call: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  data: '0xeafea0a90000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x7016e155'
  says: anyone else is refused
  for:
  - evidence-3
- id: accept
  call: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  data: '0x09b2a56a'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xe75c693cc30c7d1422679a00bb242d5336431e59':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: once proposed (slot 3), the new signer accepts and takes over
  for:
  - action
  - evidence-3
  - justification
- id: accept-other
  call: '0xe75c693cc30c7d1422679a00bb242d5336431e59'
  data: '0x09b2a56a'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0xe75c693cc30c7d1422679a00bb242d5336431e59':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0xc163e9ae'
  says: only the proposed address can accept
  for:
  - evidence-3
- id: replay-today
  replay: '0xbc376bb88de978d59b8cbd2924e629a7cca0b301be302c25d5a35338d57b91d5'
  run: today
  ok: true
  says: the real swap succeeds as it ran
  for:
  - evidence-2
- id: replay-eip
  replay: '0xbc376bb88de978d59b8cbd2924e629a7cca0b301be302c25d5a35338d57b91d5'
  run: eip8151
  ok: true
  says: the swap still succeeds under EIP-8151 with nobody migrating
  for:
  - justification
- id: replay-code
  replay: '0xbc376bb88de978d59b8cbd2924e629a7cca0b301be302c25d5a35338d57b91d5'
  run: eip8151_signer_code
  ok: false
  says: the swap reverts when the signer's account has real code
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0xbc376bb88de978d59b8cbd2924e629a7cca0b301be302c25d5a35338d57b91d5'
  run: eip8151_signer_delegated
  ok: true
  says: the swap succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e75c693c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by bytecode, storage and simulated calls: the recovery calls precompile 1 with all gas and compares with slot 2 (the signer, no code); the owner in slot 4 (a live account) can propose and only the proposed key can accept; the replays of the real swap show it succeeds today and reverts only with real code at the signer. It stays a candidate on unverified code with an open question."
  claims: "20fc14c178d174d6b0d2156b5143c199e0962af1927b6d011215d8f5c02b9edf"
related: []
---

## What happens

This swap executor checks swaps against an ECDSA signature from one authorized signer key kept in its storage. If that signer's account takes real code, swaps stop; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xe75c693cc30c7d1422679a00bb242d5336431e59#code) recovers the signer with ecrecover and compares it with the stored signer, an account without code.
- [A real swap](https://etherscan.io/tx/0xbc376bb88de978d59b8cbd2924e629a7cca0b301be302c25d5a35338d57b91d5) succeeds today and reverts when the signer's account is given real code.
- [The owner](https://etherscan.io/address/0xc0b5503c5db40f37d446364d651653c66aa664f5), an active account, proposes a new signer, which takes over once that key accepts.

## Reviewer notes

### Mechanism

Unverified code; its EIP-712 domain name is NovaSwapExecutor. The swap entry 0x13694555 builds an EIP-712 digest (0x1901 prefix), calls the ecrecover precompile with all gas (PUSH1 1 GAS STATICCALL at 0x3277) and compares the result with storage slot 2 (DUP1 PUSH1 2 SLOAD AND SWAP2 AND SUB PUSH2 0x123d JUMPI at 0x1227, and a second copy), reverting on mismatch. Slot 2 holds 0x2e1a6ae7bd0fe7b5a207562f94b577e2854af259, an account with no code and nonce 0. Rotation is two-step: 0xeafea0a9(address), callable only by the owner in slot 4 (others revert 0x7016e155), stores a pending signer in slot 3; 0x09b2a56a(), called by that pending address, writes it to slot 2 and clears slot 3 (anyone else reverts 0xc163e9ae). 0x67021679 cancels a pending signer. The owner 0xc0b5503c5db40f37d446364d651653c66aa664f5 has no code and nonce 15 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a break with nobody migrating: the same swap replayed under EIP-8151 alone succeeds, and the precompile gets all remaining gas, not a fixed amount.
- Ruled out: a signer that is already a contract or unset: slot 2 holds an address with no code at the block.

### Questions

- Which team runs NovaSwapExecutor and who holds the signer key is not established from the chain; the project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
