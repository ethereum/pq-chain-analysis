---
id: contract-d4a1c1b6-7702-own-key-only
format: 2
title: Signed batch execution follows the account's own key
status: candidate
severity: INFORMATIONAL
justification: Signed batch execution here follows the account's own key; read at bytecode level, so a candidate
  notice.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd4a1c1b6933927c02746dacc1a7796b3d1f0d25e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0xd4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  bytes: 2966
  says: the address holds 2,966 bytes of contract code
  is: contract
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  says: the address's ETH balance reads 0
  is: '0'
  for:
  - notes
- id: sel
  selector: '0xd4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  fn: execute((address,uint256,bytes)[],uint8,bytes32,bytes32)
  says: the code carries the selector of execute((address,uint256,bytes)[],uint8,bytes32,bytes32)
  for:
  - evidence-1
  - what
- id: regsel
  selector: '0x24d4c33ee6a175b927020442f67bbfd7559e32ca'
  fn: getNextNonce(address)
  says: the nonce address's code carries the selector of getNextNonce(address)
  for:
  - notes
- id: regnonce
  call: '0x24d4c33ee6a175b927020442f67bbfd7559e32ca'
  fn: getNextNonce(address)(uint256)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: that address reads 0 for the test account
  is: '0'
  for:
  - notes
- id: okcall
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xe879f86f0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c2203c654cc35b4643003f7c370faae27dce4bfe82d3b0603bc2868890eeab8ff2be17fc664dbdf2145a32c9c2179b2ea5b06438ee6eca98691dedb67f367f3b700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100d4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  says: 'a test account given a delegation to this address: execute with a signature by its own key returns'
  is: 0x
  for:
  - evidence-1
  - justification
  - what
- id: badcall
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xe879f86f0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001bd2eb7edb7f9d214a479d79fc90bbdbe6647ca667fb99ea078d193834c9779acd18d6207a1c84c85557ae8adfd34e5e1e8888e41b81f4538bf62887a07d318e2f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100d4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  reverts_with: 'BatchCall: invalid signature'
  says: the same call with a signature by another key reverts with the logic's own message
  for:
  - justification
  - what
- id: chgcall
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xe879f86f0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c2203c654cc35b4643003f7c370faae27dce4bfe82d3b0603bc2868890eeab8ff2be17fc664dbdf2145a32c9c2179b2ea5b06438ee6eca98691dedb67f367f3b700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100d4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  reverts_with: 'BatchCall: invalid signature'
  says: the first call's signature with the call's target changed reverts with the same message
  for:
  - what
- id: empty
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xe879f86f0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c2203c654cc35b4643003f7c370faae27dce4bfe82d3b0603bc2868890eeab8ff2be17fc664dbdf2145a32c9c2179b2ea5b06438ee6eca98691dedb67f367f3b70000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100d4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  reverts_with: 'BatchCall: empty calls array'
  says: execute with an empty call list reverts with the logic's own message
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - notes
- id: samesigb
  call: '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  data: '0xe879f86f0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c2203c654cc35b4643003f7c370faae27dce4bfe82d3b0603bc2868890eeab8ff2be17fc664dbdf2145a32c9c2179b2ea5b06438ee6eca98691dedb67f367f3b700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf':
      code: '0xef0100d4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  reverts_with: 'BatchCall: invalid signature'
  says: 'a second test account given the delegation: the first account''s signature reverts with the logic''s own
    message'
  for:
  - evidence-1
  - what
- id: ownkeyb
  call: '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  data: '0xe879f86f0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c92d9f70e36067e7b052c2be515b40bbff063b8609f3f1b411e4b523b8b347d104c06e8faf41d576bbe89596a9efab34a850b241c033a4795b3e0f8c727aefb6000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf':
      code: '0xef0100d4a1c1b6933927c02746dacc1a7796b3d1f0d25e'
  is: 0x
  says: 'the second account given the delegation: a signature by its own key returns'
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xd4a1c1b6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Signed batch execution here follows the account''s own key; read at bytecode
    level, so a candidate notice. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: okcall/ownkeyb return for the account's own key; badcall, chgcall, samesigb revert with BatchCall: invalid signature; the path runs at the block, so it is live."
  claims: "f6285c1fb8475189db75b293a2df9fc803a721697004db4f31a77ab99510f777"
related: []
---

## What happens

For an account given this logic, execute runs the listed calls when the signature is by the key of the account running the code. The same signature fails on another account given the delegation, and a signature by another key or a changed call list reverts with BatchCall: invalid signature.

## Evidence

- [The contract's code](https://etherscan.io/address/0xd4a1c1b6933927c02746dacc1a7796b3d1f0d25e#code) answers execute with signature values; a test account given this logic runs it for its own key and reverts for another.

## Reviewer notes

### Mechanism

sel: execute is declared by selector. okcall, badcall, chgcall: three calls differing in one variable (the signing key; the call target) against a test account given the delegation; regnonce: the nonce the digest uses is 0 for it. empty: an empty call list is refused. samesigb, ownkeyb: a second test account given the same delegation refuses the first account's signature and accepts its own key's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Whether another stored key or an ERC-1271 branch exists beside the own-key comparison is not read here (see questions).

### Questions

- Does the logic accept any other key or an ERC-1271 answer beside the account's own key? Only differential reads of one own-key and one other-key signature were made.
- The contract behind the nonce address (getNextNonce) is unverified; what it does with the call is unread.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
