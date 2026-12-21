---
id: contract-9b58c0b0-rotate-signer-before-migrating
format: 2
title: Game contract's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0'
  code: bytecode
  code_url: https://etherscan.io/address/0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0#code
  copies: 3
  family: e664b203f870a650bad188fe3bdc9b6d
  upgradeable: 'no'
  admin: '0x734a3067cc4ffdbe6a2b75262d5f6e02c7b9d23c'
value:
  usd: 3989
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored signer key with the owner's setter before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: sig-slot
  storage: '0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0'
  slot: '0x6'
  is: '0x00000000000000000000000076cf0188f08d38d7bb34ef3f2fce1e1dd2aed89e'
  says: the stored signer is 0x76cf0188f08d38d7bb34ef3f2fce1e1dd2aed89e
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0'
  has: 810390808403906000865af1
  says: the recovery call forwards all remaining gas (GAS before CALL)
  for:
  - evidence-1
  - what
- id: signed-sel
  bytecode: '0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0'
  has: 63c1bc9c18
  says: the signed player function is in the code
  for:
  - what
- id: setter-sel
  bytecode: '0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0'
  has: 63a29a5c74
  says: the owner-only setter of the signer slot is in the code
  for:
  - action
  - justification
- id: unpause-sel
  bytecode: '0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0'
  has: 633f4ba83a
  says: the owner-only unpause function is in the code
  for:
  - what
- id: paused
  call: '0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: owner
  call: '0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0'
  fn: owner()(address)
  is: '0x734a3067cc4ffdbe6a2b75262d5f6e02c7b9d23c'
  says: the owner is 0x734a3067cc4ffdbe6a2b75262d5f6e02c7b9d23c
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x734a3067cc4ffdbe6a2b75262d5f6e02c7b9d23c'
  min: 242
  says: the owner is a live account that has sent 242 transactions
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9b58c0b0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified game contract: a paid player action needs a signature from one stored signer (recovery
    with all gas); the live owner can replace the signer. Re-rated from LOW to INFORMATIONAL PQ-17. Paused at the
    block (the owner can unpause); the signer key has never sent a transaction; holds 2.21 ETH (whose open). Stays
    a candidate (decompiled). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes on the node: slot 6 holds the signer, which getter 0x3971814b also returns; recovery forwards GAS; the setter and unpause selectors are present; the contract is paused; the owner is live. A key-rotation migration notice at INFORMATIONAL follows the rules, and the open question correctly keeps it a candidate."
  claims: "9947135c032bd665e5b20552becfc946b71264f6e2e4272f7148f2483e131b2f"
related: []
---

## What happens

This unverified game contract accepts a paid player action only with an ECDSA signature from one signer address kept in storage. It is paused, and its live owner can unpause it. If the signer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x9b58c0b0c2c9403e03a65bf7b7a2cb71b7b25ce0#code) recovers the signer with all remaining gas and compares it with the address in storage slot 6.

## Reviewer notes

### Mechanism

Decompiled reading (lead, code unverified): 0xc1bc9c18 (payable, tx.origin only, requires not paused) hashes its arguments, calls ecrecover and requires the result to equal storage slot 6 (getter 0x3971814b), then updates a player's level through another contract and may mint items. 0xa29a5c74 and 0x212c0a44, owner-only, overwrite slot 6. 0x8456cb59/0x3f4ba83a pause and unpause (owner-only). Slot 0 holds the owner and the paused flag (set). The ecrecover CALL passes GAS, not a constant.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A fixed gas for the recovery: the precompile call passes GAS (bytecode ...6000865af1).
- Ruled out: An ERC-1271 or code-size path for a signer with code: none in the decompiled signed function.
- Ruled out: Closed for good: paused, but the owner is an account with 242 transactions and no code, so it can unpause.
- Ruled out: Copies: two other addresses run this code; this card is this address only.

### Questions

- Who holds the signer key 0x76cf0188f08d38d7bb34ef3f2fce1e1dd2aed89e (it has sent no transaction) and whose money the 2.21 ETH held is: the code is unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
