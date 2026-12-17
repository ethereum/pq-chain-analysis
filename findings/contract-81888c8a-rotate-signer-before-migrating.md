---
id: contract-81888c8a-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: 'Notice: the stored signer account can be replaced by the owner account before it moves to real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9'
  code: bytecode
  code_url: https://etherscan.io/address/0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9#code
  proxy_of: '0x5a7ff48bfcfde626330ac1831f108517dd325f6f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbdc97354f6e70b7060645e7abe3f64137e1c5c8b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner account call selector 0x7ccbfe7c to set a new account in slot 0xe before the account there
  moves to real code.
evidence_level: bytecode
checks:
- id: impl-slot
  says: the proxy's implementation slot holds the unverified implementation
  storage: '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005a7ff48bfcfde626330ac1831f108517dd325f6f'
  for:
  - notes
- id: entry
  says: the implementation dispatches selector 0x73c172de to a handler
  bytecode: '0x5a7ff48bfcfde626330ac1831f108517dd325f6f'
  has: 806373c172de14611bdc57
  for:
  - what
- id: recover
  says: the implementation has a static call to address 1 whose non-zero result is kept as an address
  bytecode: '0x5a7ff48bfcfde626330ac1831f108517dd325f6f'
  has: 82805260015afa15613cf1575f516001600160a01b03811615
  for:
  - what
- id: compare
  says: an address is compared with the value of slot 0xe
  bytecode: '0x5a7ff48bfcfde626330ac1831f108517dd325f6f'
  has: 600e546001600160a01b03908116911603611dbf
  for:
  - justification
  - what
- id: no-sig
  says: a call with selector 0x73c172de and a test key's 65-byte signature reverts with error 0x8baa579f
  call: '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9'
  data: '0x73c172de0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004144881ec6a66cc88f72ac88066f24237135aed4795e6ec1b82be12c56e98ca60e4d4bd1cebf9f6f23af17e430f121f223475d1412a5e44148430e1f1442dad50b1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  for:
  - evidence-1
  - what
- id: own
  says: the same call with slot 0xe set to the test key's address reverts with a different error, 0x490d9c37
  call: '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9'
  data: '0x73c172de0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004144881ec6a66cc88f72ac88066f24237135aed4795e6ec1b82be12c56e98ca60e4d4bd1cebf9f6f23af17e430f121f223475d1412a5e44148430e1f1442dad50b1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000005e5dcd08aa09631d26b10b2cdf917469d6af4bbf'
  reverts_with: '0x490d9c37'
  for:
  - evidence-1
  - what
- id: other
  says: under the same override a signature by another key reverts with error 0x8baa579f
  call: '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9'
  data: '0x73c172de0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000412c8d27bbaa3f2a29747d96076ccff72721c38ee96269924b914307f7d8c7a6e52221692abb28044790177ed9458db71cc9c238e9ae2a5edf53c5b7d8360e418a1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000005e5dcd08aa09631d26b10b2cdf917469d6af4bbf'
  reverts_with: '0x8baa579f'
  for:
  - evidence-1
  - what
- id: signer-slot
  says: slot 0xe of the proxy holds an account
  storage: '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9'
  slot: '0xe'
  is: '0x00000000000000000000000004a7639352770ca925929fd6aec18336610f7e72'
  for:
  - action
  - justification
  - what
- id: signer-code
  says: that account has no code
  code: '0x04a7639352770ca925929fd6aec18336610f7e72'
  is: empty
  for:
  - what
- id: signer-nonce
  says: that account has sent no transaction
  nonce: '0x04a7639352770ca925929fd6aec18336610f7e72'
  is: 0
  for:
  - what
- id: owner-read
  says: the owner getter returns an account
  call: '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9'
  fn: owner()(address)
  is: '0xbDc97354F6E70B7060645e7aBe3f64137e1c5c8B'
  for:
  - action
  - evidence-2
- id: owner-code
  says: the owner account has no code
  code: '0xbdc97354f6e70b7060645e7abe3f64137e1c5c8b'
  is: empty
  for:
  - notes
- id: owner-nonce
  says: the owner account has sent transactions
  nonce: '0xbdc97354f6e70b7060645e7abe3f64137e1c5c8b'
  min: 1
  for:
  - action
- id: set-dispatch
  says: the implementation dispatches selector 0x7ccbfe7c to a handler
  bytecode: '0x5a7ff48bfcfde626330ac1831f108517dd325f6f'
  has: 637ccbfe7c14611bbb57
  for:
  - notes
- id: set-body
  says: that handler's body calls a shared check and then writes its address argument to slot 0xe
  bytecode: '0x5a7ff48bfcfde626330ac1831f108517dd325f6f'
  has: 5b612d3b613343565b6001600160a01b0316801561049957600e80546001600160a01b031916821790557f6a1ec14c
  for:
  - action
  - justification
- id: set-owner
  says: a call to selector 0x7ccbfe7c from the owner account returns
  call: '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9'
  data: '0x7ccbfe7c00000000000000000000000004a7639352770ca925929fd6aec18336610f7e72'
  from: '0xbDc97354F6E70B7060645e7aBe3f64137e1c5c8B'
  reverts: false
  for:
  - action
  - evidence-2
  - justification
- id: set-stranger
  says: the same call from another account reverts with error 0x118cdaa7
  call: '0x81888c8a7a9a545cabd1cb309a8c4368ca7074a9'
  data: '0x7ccbfe7c00000000000000000000000004a7639352770ca925929fd6aec18336610f7e72'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  says: selector 0x1626ba7e is not in the implementation code
  bytecode: '0x5a7ff48bfcfde626330ac1831f108517dd325f6f'
  has: 1626ba7e
  absent: true
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x81888c8a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Notice: the stored signer account can be replaced by the owner account before
    it moves to real code. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a check that read it: the slot 0xe compare and recover patterns, the override pair (key in slot passes to 0x490d9c37, another key reverts 0x8baa579f, none reverts 0x8baa579f), the slot/code/nonce reads of the account, owner() read, and the set-owner/set-stranger pair with the setter's slot 0xe write in the bytecode."
  claims: "807c56eae57b274cdf6327cf1a3d52d1c3d65ec5a8b847fbe2b588dc1bbe946e"
related: []
---

## What happens

A call with selector 0x73c172de checks a signature against the account in storage slot 0xe. That account has no code and has sent no transaction. With a test key in slot 0xe, its signature passes that check and the call reverts with a different error.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x5a7ff48bfcfde626330ac1831f108517dd325f6f#code) is unverified; a signature by a test key passes the slot 0xe check when that key is in the slot.
- The [owner account](https://etherscan.io/address/0xbdc97354f6e70b7060645e7abe3f64137e1c5c8b) can call selector 0x7ccbfe7c; another account's call reverts.

## Reviewer notes

### Mechanism

entry (selector 0x73c172de) -> recover -> compare with slot 0xe. The differential changes one variable, the signature: no-sig reverts 0x8baa579f; own (slot 0xe set to the test key) reverts 0x490d9c37; other reverts 0x8baa579f. Setter: set-dispatch, set-body; guard shown by set-owner and set-stranger. impl-slot names the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: selector 0x1626ba7e is absent from the implementation code.

### Questions

- Which later guard raises 0x490d9c37 and whether a call with a valid signature can complete is not read.
- Whether other functions take a signature (a getter reads slot 2 as well) is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
