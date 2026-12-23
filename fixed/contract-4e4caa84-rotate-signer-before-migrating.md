---
id: contract-4e4caa84-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against one stored account
status: candidate
severity: INFORMATIONAL
justification: The signature test compares with the account in slot 2; that account has no code and has sent transactions.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  code: bytecode
  code_url: https://etherscan.io/address/0x4e4caa84037acb4651d1260c2c574e6f06dd1e15#code
  copies: 3
  family: d0b85fe7f0c25969cc94a9ea678487d7
  upgradeable: 'no'
  admin: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand the owner role to another account before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  fn: owner()(address)
  is: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
  says: owner() returns the account in storage slot 2
  for:
  - notes
- id: slot2
  storage: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  slot: '0x2'
  is: '0x0000000000000000000000005b8fd1a6216463be2bce90b68ecf38377faadcbe'
  says: storage slot 2 holds the owner account
  for:
  - what
- id: owner-code
  code: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
  is: empty
  says: the owner account holds no code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
  min: 1
  says: the owner account has sent transactions
  for:
  - justification
  - what
- id: sel-entry
  bytecode: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  has: c4658599
  says: the code contains the selector 0xc4658599
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: own-sig
  call: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  data: '0xc46585990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041bbfd88f152fe5f6de2282f2e270c3179c6428a346bcf18e78147f0a6575b84a67d0b16c035c9e5ff67c08012425559444c8df2019b0b6a66e824bcf5d06ece831c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000c20b14d2448b3bdeb2ec227f05a00cace002d200'
  reverts_with: '0xec442f05'
  says: 'slot 2 set to the throwaway account, its signature: the call gets past the signature test and reverts later
    with 0xec442f05'
  for:
  - justification
  - what
- id: other-sig
  call: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  data: '0xc46585990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041851f9d39a156af533e125feb458e1702bd8f7601f32e3109444b3135118350c737632b9632a8b74f675019fcffa944881a45e2d471e64ac1c953fc5ca6f15aaa1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000c20b14d2448b3bdeb2ec227f05a00cace002d200'
  reverts_with: Invalid signature
  says: 'same call and slot 2, another key''s signature: reverts Invalid signature'
  for:
  - justification
  - what
- id: real-owner-sig
  call: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  data: '0xc46585990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041bbfd88f152fe5f6de2282f2e270c3179c6428a346bcf18e78147f0a6575b84a67d0b16c035c9e5ff67c08012425559444c8df2019b0b6a66e824bcf5d06ece831c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: 'the throwaway key''s signature without the slot override: reverts Invalid signature'
  for:
  - justification
  - what
- id: setter-owner
  call: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  data: '0xf2fde38b000000000000000000000000c20b14d2448b3bdeb2ec227f05a00cace002d200'
  from: '0x5b8fd1a6216463be2bce90b68ecf38377faadcbe'
  is: 0x
  says: a call to selector 0xf2fde38b from the owner does not revert
  for:
  - action
  - what
- id: setter-stranger
  call: '0x4e4caa84037acb4651d1260c2c574e6f06dd1e15'
  data: '0xf2fde38b000000000000000000000000c20b14d2448b3bdeb2ec227f05a00cace002d200'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa7'
  says: the same call from another account reverts
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4e4caa84, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: nothing re-runnable shows 0xf2fde38b writes slot 2 (only access control and absence of accept/pending
    selectors); already a limit of the bytecode-only method, not a refutation'
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signature test compares with the account in slot 2; that account has
    no code and has sent transactions. (candidate); the refuter was agree, with these remarks the reader accepted
    as wording or stated limits: action: nothing re-runnable shows 0xf2fde38b writes slot 2 (only access control
    and absence of accept/pending selectors); already a limit of the bytecode-only method, not a refutation.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: slot2, owner-code, owner-nonce, the own-sig/other-sig override pair and real-owner-sig, and setter-owner/setter-stranger for selector 0xf2fde38b."
  claims: "cd9f1e7be6b8d28adebe0e1eb5c7dd94ea8840ace55a3ac89f96cb20322c0f19"
related: []
---

## What happens

A call with selector 0xc4658599 takes a signature and compares the recovered account with the account in storage slot 2. That account has no code and has sent transactions; a call with selector 0xf2fde38b succeeds from it and reverts from another account.

## Evidence

- [Code page](https://etherscan.io/address/0x4e4caa84037acb4651d1260c2c574e6f06dd1e15#code): the contract's bytecode is unverified.

## Reviewer notes

### Mechanism

Checks own-sig, other-sig and real-owner-sig differ only in slot 2 or the signing key: a signature by the account in slot 2 passes the signature test, a signature by another account reverts Invalid signature. no-1271 shows no ERC-1271 selector in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: no-1271: the ERC-1271 selector is not in the code.

### Questions

- Which account can reach the function with selector 0xf2fde38b beyond the owner read, and what it writes, is not read here.
- Other signed entries of the code and the state read by the call after the signature test are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
