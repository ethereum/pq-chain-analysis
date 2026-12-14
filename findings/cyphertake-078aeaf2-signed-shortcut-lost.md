---
id: cyphertake-078aeaf2-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay depends on ecrecover; the holder's own call does not.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  name: CypherTake
  code: verified
  code_url: https://etherscan.io/address/0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc212f04685cfcc8444d3b8368f045e2a2675c039'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  file: contracts/CypherTake.sol
  line: 11
  has: contract CypherTake is ERC1155Tradable
  says: the contract is named CypherTake
  for:
  - name
- id: recover
  source: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the user is checked with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 98
  has: signer ==
  says: the recovered address is compared with the user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: Signer and signature do not match
  says: the call runs only if the check passes
  for:
  - what
- id: paused
  call: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: live
  call: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x14791697260E4c9A71f18484C9f997B308e59325'
  - '0xa22cb46500000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  - '0x00809e0032d4d34ae5fdc302f58805a1e249c02aa559c3b8d17c7d2197b9674c'
  - '0x6df043cb2b337efce0113f82aacffda28f5486ca68a20c5ecb3c247552f574fb'
  - 28
  is: 0x
  says: a valid signature by the user is accepted and the call runs
  for:
  - what
- id: diffplain
  call: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  reverts_with: Signer and signature do not match
  says: a bad signature for an address without code is refused
  for:
  - what
- id: diffstub
  call: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 27
  reverts_with: Signer and signature do not match
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call is refused with ERC-1271-answering code at that address
  for:
  - what
- id: direct
  call: '0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7'
  data: '0xa22cb46500000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: the holder's own call runs from an address with code
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x078aeaf2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the relayed call checks its signer with ecrecover only, the holder''s own
    call still runs; not paused; the guards of every relayed function are not read; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() (NativeMetaTransaction.sol:98-105) only compares signer == ecrecover; relay, paused=false, live, diffplain/diffstub and direct checks back every sentence"
  claims: "9d4c5fcf03d0538dd1c402c41f9ad6544300c38b6ba3c271e15f36e6207fc530"
related: []
---

## What happens

It runs a user's call for a relayer if the user's ECDSA signature recovers to the user. It is not paused and accepts a valid signature. ERC-1271-answering code at the user is not asked. The holder's own call still works from such an address.

## Evidence

- [The signature check](https://etherscan.io/address/0x078aeaf29c2c94e5792e1df9a4e09264cbf057b7#code) compares the user with an ECDSA recovery and has no other branch.

## Reviewer notes

### Mechanism

recover and cmp read the ECDSA comparison; relay shows the verified call runs only after it passes; diffplain and diffstub show an ERC-1271-answering stub at the user changes nothing; direct shows the holder's own call runs from the stubbed address; live shows a valid signature is accepted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: diffplain and diffstub revert alike, with and without the stub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
