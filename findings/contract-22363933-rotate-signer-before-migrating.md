---
id: contract-22363933-rotate-signer-before-migrating
format: 2
title: Signed call counts signatures from a stored signer set
status: candidate
severity: INFORMATIONAL
justification: 'Notice: the signing set is stored, and the owner account can change it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  code: bytecode
  code_url: https://etherscan.io/address/0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a#code
  copies: 2
  family: 391c0edba56677555d2c9e722117045f
  upgradeable: 'no'
  admin: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner account replace any signer account in the stored set before that account moves to real code.
evidence_level: bytecode
checks:
- id: entry
  says: selector 0xa39bde78 is dispatched to a handler in the code
  bytecode: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  has: 63a39bde781461050857
  for:
  - what
- id: flag-guard
  says: the handler starts by reverting when the flag at slot 4, bit 160, is set
  bytecode: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  has: 600454600160a01b900460ff1615611019
  for:
  - notes
- id: recover
  says: a static call result must be non-zero (else SIG_ZERO) and each recovered address must be above the previous
    one (else ORDER)
  bytecode: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  has: 5afa158015611d63573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116611db1
  for:
  - what
- id: lookup
  says: each recovered address is looked up in the slot-1 mapping and counted when set
  bytecode: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  has: 6001600160a01b038116600090815260016020526040902054909750879060ff1615611e2e57
  for:
  - justification
  - what
- id: count
  says: the count must reach the value in slot 3, else the call reverts
  bytecode: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  has: 50600354811015611e7c57
  for:
  - justification
  - what
- id: no-sig
  says: with no signer marked, a call with two signatures reverts BAD_SIG
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  data: '0xa39bde7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822f8c2344bc26652b11e4db75c8272ad155a8299c9f2492712155936755df95307f9009b7d44e38721e65a4086a60c0c421750ebdce1cdf2ff4f741f0f692c9fd1b8fef893e5aec0ffd3822262c33fbc548adc125955066aaebeae8eeee774ea4140a972db543a3e82430eb8f931caf4b494993d8495122b5a36e5953666f826cec1b000000000000000000000000000000000000000000000000000000000000'
  reverts_with: BAD_SIG
  for:
  - evidence-1
  - what
- id: own
  says: the same call returns when the two signing addresses are marked in the slot-1 mapping (override)
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  data: '0xa39bde7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822f8c2344bc26652b11e4db75c8272ad155a8299c9f2492712155936755df95307f9009b7d44e38721e65a4086a60c0c421750ebdce1cdf2ff4f741f0f692c9fd1b8fef893e5aec0ffd3822262c33fbc548adc125955066aaebeae8eeee774ea4140a972db543a3e82430eb8f931caf4b494993d8495122b5a36e5953666f826cec1b000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a':
      stateDiff:
        '0xea949f3dc722b944df7efae9ad6cb7ab77108fb9092006f82a3d257d18a3d177': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xab0cf0b2f374904601ad04c785ae8480670e3a1a4b66758c1031a4f0eb210334': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: false
  for:
  - evidence-1
  - what
- id: other
  says: with one signature replaced by a key that is not marked, the call under the same override reverts BAD_SIG
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  data: '0xa39bde7800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822f8c2344bc26652b11e4db75c8272ad155a8299c9f2492712155936755df95307f9009b7d44e38721e65a4086a60c0c421750ebdce1cdf2ff4f741f0f692c9fd1b5f8d6cccbaa6c72fa2708b3fa6a471650c2b3951092463b684e020a3e218869558f4d4f54ced3e923805b4c0983058734c50cab4edd28f3f5eea1cf9815683b71b000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a':
      stateDiff:
        '0xea949f3dc722b944df7efae9ad6cb7ab77108fb9092006f82a3d257d18a3d177': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xab0cf0b2f374904601ad04c785ae8480670e3a1a4b66758c1031a4f0eb210334': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: BAD_SIG
  for:
  - evidence-1
  - what
- id: mapping-getter
  says: the getter isSigner reads true for a signing address under the same override
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  fn: isSigner(address)(bool)
  args:
  - '0x2fc152e6522cede7bc60ec783d6df1a07a70bb42'
  override:
    '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a':
      stateDiff:
        '0xea949f3dc722b944df7efae9ad6cb7ab77108fb9092006f82a3d257d18a3d177': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xab0cf0b2f374904601ad04c785ae8480670e3a1a4b66758c1031a4f0eb210334': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 'true'
  for:
  - notes
- id: mapping-getter-0
  says: and false for it without the override
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  fn: isSigner(address)(bool)
  args:
  - '0x2fc152e6522cede7bc60ec783d6df1a07a70bb42'
  is: 'false'
  for:
  - notes
- id: count-read
  says: three signers are counted
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  fn: signerCount()(uint256)
  is: '3'
  for:
  - what
- id: threshold-read
  says: the threshold reads two
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  fn: threshold()(uint256)
  is: '2'
  for:
  - what
- id: flag-read
  says: the flag at slot 4 reads zero
  storage: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-1
- id: owner-slot
  says: slot 0 holds the owner account
  storage: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  slot: '0x0'
  is: '0x000000000000000000000000f7761357f9ad72ac90e31613af89ddd1a6027cf3'
  for:
  - notes
- id: owner-read
  says: the owner getter returns that account
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  fn: owner()(address)
  is: '0xf7761357F9AD72Ac90E31613aF89ddd1A6027CF3'
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  says: the owner account has no code
  code: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  is: empty
  for:
  - what
- id: owner-nonce
  says: the owner account has sent transactions
  nonce: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  min: 1
  for:
  - what
- id: add-body
  says: the function with selector 0xeb12d61e requires the caller to equal the account in slot 0
  bytecode: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  has: 5b6000546001600160a01b031633146119f5
  for:
  - action
  - justification
- id: add-writes
  says: it sets that entry to one and raises the count
  bytecode: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  has: 6001600160a01b03811660009081526001602081905260408220805460ff191690911790556002805491611abe836122d6565b90915550
  for:
  - action
- id: rem-body
  says: the function with selector 0x0e316ab7 requires the caller to equal slot 0
  bytecode: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  has: 5b6000546001600160a01b0316331461062f57
  for:
  - action
  - justification
- id: rem-writes
  says: it clears the slot-1 mapping entry of its argument and lowers the count
  bytecode: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  has: 6001600160a01b0381166000908152600160205260408120805460ff1916905560028054916106f7836120cb565b9091555050
  for:
  - action
- id: add-owner
  says: a call to the function with selector 0xeb12d61e from the owner account returns
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  data: '0xeb12d61e00000000000000000000000000000000000000000000000000000000000000b2'
  from: '0xf7761357F9AD72Ac90E31613aF89ddd1A6027CF3'
  reverts: false
  for:
  - action
  - evidence-2
- id: add-stranger
  says: the same call from another account reverts with OWNER
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  data: '0xeb12d61e00000000000000000000000000000000000000000000000000000000000000b2'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: OWNER
  for:
  - evidence-2
- id: rem-stranger
  says: a call to the function with selector 0x0e316ab7 from another account reverts with OWNER
  call: '0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a'
  data: '0x0e316ab700000000000000000000000000000000000000000000000000000000000000b2'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: OWNER
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x22363933, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Notice: the signing set is stored, and the owner account can change it.
    (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: no-sig/own/other differential (one variable), signerCount 3, threshold 2, owner getter, owner-only setters (OWNER reverts), flag slot 4 reads zero."
  claims: "3eb9e605164d8a202fd659e3bd621d2352f555a76e8a5d4382b04372c7062946"
related: []
---

## What happens

A call with selector 0xa39bde78 recovers signatures and counts those whose address is set in a stored signer mapping; it needs the count to reach a stored threshold. Three signers are counted and the threshold is two. The owner account has no code and has sent transactions.

## Evidence

- The [contract's code](https://etherscan.io/address/0x22363933c1d72e0d9cac15ae5a36e9ebb8e42c4a#code) is unverified; a test call with two marked signers returns at the block.
- The [owner account](https://etherscan.io/address/0xf7761357F9AD72Ac90E31613aF89ddd1A6027CF3) can call the functions that set and clear signer entries; another account's call reverts.

## Reviewer notes

### Mechanism

entry (selector 0xa39bde78) -> flag-guard -> recover (static call, ascending order) -> lookup (slot-1 mapping) -> count (slot 3). The differential changes one variable, the mapping entries of the two signing addresses: no-sig reverts BAD_SIG, own returns, other reverts BAD_SIG. Setters: add-body, add-writes, rem-body, rem-writes, guarded by owner-slot; add-owner, add-stranger, rem-stranger show the guard.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no ERC-1271 branch is claimed: not read.
- Ruled out: flag-read reads 0 at slot 4.

### Questions

- Who the three signer accounts are is not read (the mapping cannot be listed without logs), so whether any has real code or has sent a transaction is open.
- Whether any other function reaches the same signature count is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
