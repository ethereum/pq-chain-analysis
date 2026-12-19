---
id: contract-11111605e716-signed-shortcut-lost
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
  address: '0x11111605e716b77d9787df71865776826f4c5afe'
  code: bytecode
  code_url: https://etherscan.io/address/0x11111605e716b77d9787df71865776826f4c5afe#code
  copies: 3
  family: 850428fb6cfe5441d0cb885b3c55e71e
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 62
impact: liveness
action: Send swaps through the unsigned entry 0x07e5c0d2, or keep key 0x4447696e a plain account or an EIP-7702
  delegation.
evidence_level: executed
checks:
- id: key-const
  bytecode: '0x11111605e716b77d9787df71865776826f4c5afe'
  has: 7f0000000000000000000000004447696e7878c0fa2c581768f04c3871a9a57b7616911603614a3557
  says: the recovered address is compared with the constant key 0x4447696e; a mismatch jumps to the revert at 0x4a35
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
  - '0x11111605e716b77d9787df71865776826f4c5afe'
  is: '1'
  says: the contract holds 1 wei
  for:
  - whose
- id: r-code
  replay: '0x3fbb7ae9a5ff28776a0b79ac27eccc0ab04af3b4fde8e86252f487287507f754'
  run: eip8151_signer_code
  ok: false
  says: the swap reverts once the key has real code
  for:
  - evidence-1
  - what
- id: r-deleg
  replay: '0x3fbb7ae9a5ff28776a0b79ac27eccc0ab04af3b4fde8e86252f487287507f754'
  run: eip8151_signer_delegated
  ok: true
  says: the swap passes when the key holds an EIP-7702 delegation
  for:
  - evidence-1
  - what
- id: sel-signed-a
  bytecode: '0x11111605e716b77d9787df71865776826f4c5afe'
  has: 634b64e492146138905780
  says: 0x4b64e492 dispatches to 0x3890, which calls 0x38c8 -> 0x4863 (recovery and key check)
  for:
  - what
- id: sel-signed-b
  bytecode: '0x11111605e716b77d9787df71865776826f4c5afe'
  has: 613f4b6138c86146a756
  says: 0x2636f7f8's body (0x4029) calls 0x38c8 -> 0x4863 (recovery and key check)
  for:
  - what
- id: unsigned-sel
  bytecode: '0x11111605e716b77d9787df71865776826f4c5afe'
  has: 6307e5c0d2146145e757
  says: 0x07e5c0d2 dispatches to 0x45e7
  for:
  - action
  - what
- id: unsigned-no-caller
  bytecode: '0x11111605e716b77d9787df71865776826f4c5afe'
  has: 5b5f7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc360112613f5857367fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0013560043560101c60225f825b61464e57602084604051908152f35b62ffffff8316936146649180860390840161536e56
  says: '0x07e5c0d2''s body from 0x45e7 to its loop: no CALLER (0x33), ORIGIN or recovery before calling the step
    routine'
  for:
  - action
  - what
- id: unsigned-loop
  bytecode: '0x11111605e716b77d9787df71865776826f4c5afe'
  has: 5b62ffffff8316936146649180860390840161536e56
  says: the unsigned loop calls step routine 0x536e
  for:
  - justification
  - what
- id: signed-loop
  bytecode: '0x11111605e716b77d9787df71865776826f4c5afe'
  has: 5b62ffffff841692614a289180850390840161536e56
  says: the signed loop, after the key check, calls the same step routine 0x536e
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
- who: r-11111605e7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 requires the signer to complete the same act by a direct call alone; key 0x4447696e
    has nonce 0 and never calls anything itself, and the unsigned entry 0x07e5c0d2 has no caller restriction tying
    it to that key — the recovered address is compared with a constant, so this is PQ-17, still rated INFORMATIONAL'
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified swap executor, sibling of 0x11111605ef06 (filed PQ-19 in #90): the signed entries need
    the fixed key 0x4447696e, and the unsigned entry 0x07e5c0d2, open to any caller (the key holder included), runs
    the same swap steps without a signature. Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL. The refuter argued
    PQ-17 because the key has never sent a transaction; the reader keeps PQ-19 (patterns.md: the holder can still
    do the same act by a direct call; nonce does not matter) for consistency with the sibling.'
related: []
---

## What happens

Entries 0x4b64e492 and 0x2636f7f8 run swap steps only with an ECDSA signature from the fixed key 0x4447696e; entry 0x07e5c0d2 runs the same steps unsigned. Once the key takes real code, the signed entries revert; swaps still run through 0x07e5c0d2. A 7702 delegation keeps working.

## Evidence

- A [real swap](https://etherscan.io/tx/0x3fbb7ae9a5ff28776a0b79ac27eccc0ab04af3b4fde8e86252f487287507f754) reverts on a fork once the key has real code, and passes with a delegation.

## Reviewer notes

### Mechanism

Unverified executor. 0x4b64e492 (0x3890) and 0x2636f7f8 (0x4029) call 0x38c8, which jumps to 0x4863: it hashes the signed data as an eth_sign message, recovers it and compares the result with the PUSH32 constant 0x4447696e at 0x49af (no code, nonce 0); a mismatch reverts with 0xddb5de5e. It then loops over the step routine 0x536e (0x4a12). 0x07e5c0d2 (0x45e7) has no CALLER, ORIGIN or recovery before a loop over the same routine 0x536e (0x464e). The code is not upgradeable; it holds 1 wei.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent; the recovered address is only compared with the constant.
- Ruled out: replay 0x482d62be fails under EIP-8151 with no code at the key: a sender gas limit, filed as 11111605-sender-gas-limits.
- Ruled out: the same code shape at 0x11111605ef06, filed as a separate card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
