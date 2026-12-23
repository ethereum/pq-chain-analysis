---
id: contract-dc32a78d-fixed-signer
format: 2
title: Signed announcement registry stops if its one fixed key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key holder moves to real code; only a new deployment replaces the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc32a78d3868be38a9a047a93c238f6981d2b16d'
  code: bytecode
  code_url: https://etherscan.io/address/0xdc32a78d3868be38a9a047a93c238f6981d2b16d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x96b0af9f8b252dc798359cf0ff41c85394c48c53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 88
impact: liveness
action: Deploy a new registry with a fresh key, and move readers to it, before the owner key moves its account to
  real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xdc32a78d3868be38a9a047a93c238f6981d2b16d'
  has: 63612b22e5146100465780638da5cb5b14610062578063b7358d7a14610080575b600080fd
  says: the dispatcher knows three selectors and reverts on anything else
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xdc32a78d3868be38a9a047a93c238f6981d2b16d'
  has: 600182878787604051600081526020016040526040516100ec9493929190610561565b6020604051602081039080840390855afa
  says: the check calls precompile 1 (ecrecover) with all remaining gas
  for:
  - what
- id: compare
  bytecode: '0xdc32a78d3868be38a9a047a93c238f6981d2b16d'
  has: 008054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146101a857
  says: the recovered address must equal the address in slot 0, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: emit
  bytecode: '0xdc32a78d3868be38a9a047a93c238f6981d2b16d'
  has: 61009c565b7f7d947a7fe1d293540d6c653cf38afc8c0fabb14b4619ca92c02b1fe964d44032
  says: the announcing function runs the signature check before emitting its event
  for:
  - what
- id: slot0
  storage: '0xdc32a78d3868be38a9a047a93c238f6981d2b16d'
  slot: '0x0'
  is: '0x00000000000000000000000096b0af9f8b252dc798359cf0ff41c85394c48c53'
  says: the trusted key is 0x96b0...8c53
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xdc32a78d3868be38a9a047a93c238f6981d2b16d'
  data: '0x8da5cb5b'
  is: '0x00000000000000000000000096b0af9f8b252dc798359cf0ff41c85394c48c53'
  says: owner() returns the trusted key
  for:
  - action
- id: keyeoa
  code: '0x96b0af9f8b252dc798359cf0ff41c85394c48c53'
  is: empty
  says: the key's account has no code today
  for:
  - what
- id: keynonce
  nonce: '0x96b0af9f8b252dc798359cf0ff41c85394c48c53'
  min: 955
  says: the key is live and sends transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-dc32a78d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: an event is emitted only when the data is signed by one key fixed at deployment
    (0x96b0...8c53, a plain account); no SSTORE, no setter, no direct path, no ERC-1271, so it stops if that account
    takes code: a migration notice. The replay''s EIP-8151 failure is the sender''s tight gas, carried by the separate
    dc32a78d-sender-gas-limits card. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

The contract emits an announcement only when its data is signed by the one key stored at deployment, recovered with ECDSA. No function changes that key. If its account takes real code, announcements stop for good; an EIP-7702 delegation keeps working.

## Evidence

- [Runtime code](https://etherscan.io/address/0xdc32a78d3868be38a9a047a93c238f6981d2b16d#code) has three functions; none writes storage, and the signer comes from slot 0.

## Reviewer notes

### Mechanism

Unverified runtime, read from the disassembly. Selector 0xb7358d7a hashes its input (0x244), jumps to the check at 0x9c and then emits LOG1 with topic 0x7d947a7f... (0x252-0x28c). The check at 0x9c calls precompile 1 with all remaining gas (GAS STATICCALL at 0xfd), loads slot 0 (0x11c) and reverts unless the recovered address equals it (EQ, JUMPI 0x1a8). Selector 0x612b22e5 runs the same check alone; 0x8da5cb5b returns slot 0. The dispatcher has no other selector and the runtime has no SSTORE, so slot 0 (0x96b0...8c53, an account without code, nonce at least 955) cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the check has none, only the precompile and an equality test.
- Ruled out: a setter or upgrade: three selectors only, no SSTORE, no DELEGATECALL in the runtime.
- Ruled out: the dossier's replay 0xa4cc2816... runs out of gas under EIP-8151 even with no code at the signer; that is a sender gas-limit matter on a separate card (dc32a78d-sender-gas-limits), not cited here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
