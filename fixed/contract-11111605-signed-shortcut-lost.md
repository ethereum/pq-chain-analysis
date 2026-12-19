---
id: contract-11111605-signed-shortcut-lost
format: 2
title: Swap executor loses its signed entries once its fixed key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed entries need a constant key; the unsigned entry runs the same swap steps.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11111605ef067242653c980b8f6f1ffe50305afe'
  code: bytecode
  code_url: https://etherscan.io/address/0x11111605ef067242653c980b8f6f1ffe50305afe#code
  copies: 9
  family: d9953274422210f758b4104c80016a6d
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 82799
impact: liveness
action: Send swaps through the unsigned entry 0x07e5c0d2, or keep key 0x4447696e a plain account or an EIP-7702
  delegation.
evidence_level: executed
checks:
- id: key-const
  bytecode: '0x11111605ef067242653c980b8f6f1ffe50305afe'
  has: 7f0000000000000000000000004447696e7878c0fa2c581768f04c3871a9a57b761691160361468a57
  says: the recovered address is compared with the constant key 0x4447696e
  for:
  - justification
  - what
- id: key-eoa
  code: '0x4447696e7878c0fa2c581768f04c3871a9a57b76'
  is: empty
  says: the key's account has no code
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x11111605ef067242653c980b8f6f1ffe50305afe'
  is: '1'
  says: the contract holds 1 wei
  for:
  - whose
- id: r-code
  replay: '0x26e723dd65568b0619c453fe1fb5354df6407c5f562d60a620c15c89aff503e5'
  run: eip8151_signer_code
  ok: false
  says: the swap reverts once the key has real code
  for:
  - evidence-1
  - what
- id: r-deleg
  replay: '0x26e723dd65568b0619c453fe1fb5354df6407c5f562d60a620c15c89aff503e5'
  run: eip8151_signer_delegated
  ok: true
  says: the swap passes when the key holds an EIP-7702 delegation
  for:
  - evidence-1
  - what
- id: sel-signed-a
  bytecode: '0x11111605ef067242653c980b8f6f1ffe50305afe'
  has: 634b64e4921461360d57
  says: 0x4b64e492 dispatches to 0x360d, which calls 0x3645 -> recovery 0x44b8
  for:
  - what
- id: sel-signed-b
  bytecode: '0x11111605ef067242653c980b8f6f1ffe50305afe'
  has: 613cc86136456142fc56
  says: 0x2636f7f8's body calls 0x3645 -> recovery 0x44b8
  for:
  - what
- id: unsigned-sel
  bytecode: '0x11111605ef067242653c980b8f6f1ffe50305afe'
  has: 6307e5c0d21461421d57
  says: 0x07e5c0d2 dispatches to 0x421d
  for:
  - action
  - what
- id: unsigned-no-caller
  bytecode: '0x11111605ef067242653c980b8f6f1ffe50305afe'
  has: 5b5f7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc360112613cd557367fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0013560043560101c60225f825b61428457602084604051908152f35b62ffffff83169361429a91808603908401614f9c565b
  says: '0x07e5c0d2''s body from 0x421d to its loop: no CALLER (0x33), ORIGIN or recovery before calling the step
    routine'
  for:
  - action
  - what
- id: unsigned-loop
  bytecode: '0x11111605ef067242653c980b8f6f1ffe50305afe'
  has: 5b62ffffff83169361429a91808603908401614f9c56
  says: the unsigned loop calls step routine 0x4f9c
  for:
  - justification
  - what
- id: signed-loop
  bytecode: '0x11111605ef067242653c980b8f6f1ffe50305afe'
  has: 5b62ffffff84169261467d91808503908401614f9c56
  says: the signed loop, after the key check, calls the same step routine 0x4f9c
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-11111605-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified swap executor: the signed entries 0x4b64e492 and 0x2636f7f8 need the constant key 0x4447
    and stop once it takes code, but the unsigned entry 0x07e5c0d2 runs the same swap steps with no signature, so
    swaps keep working. Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL. The first refuter''s objections were
    applied; a second round agreed.'
related: []
---

## What happens

Entries 0x4b64e492 and 0x2636f7f8 run swap steps only with an ECDSA signature from the fixed key 0x4447696e; entry 0x07e5c0d2 runs the same steps unsigned. Once the key takes real code, the signed entries revert; swaps still run through 0x07e5c0d2. A 7702 delegation keeps working.

## Evidence

- A [real swap](https://etherscan.io/tx/0x26e723dd65568b0619c453fe1fb5354df6407c5f562d60a620c15c89aff503e5) reverts on a fork once the key has real code, and passes with a delegation.

## Reviewer notes

### Mechanism

Unverified executor. 0x4b64e492 (0x360d) and 0x2636f7f8 call 0x3645, which recovers a signature at 0x44b8 and compares it with the PUSH32 constant 0x4447696e (no code, nonce 0), then loops over the step routine 0x4f9c. 0x07e5c0d2 (0x421d) has no CALLER, ORIGIN or recovery before a loop over the same routine 0x4f9c. The code is not upgradeable; it holds 1 wei.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent; the recovered address is only compared with the constant.
- Ruled out: 0x4b02d2f6: a timestamp-gated calldata echo with no recovery.
- Ruled out: replay 0x3a4700ec fails under EIP-8151 with no code at the key: a sender gas limit, filed as d4b5568c-sender-gas-limits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
