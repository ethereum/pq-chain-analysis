---
id: contract-47b86313-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: 'Notice: the signature is compared with one stored account that reads as owner().'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47b863138a2b0cb9135d678c301ed5e8c06f5598'
  code: bytecode
  code_url: https://etherscan.io/address/0x47b863138a2b0cb9135d678c301ed5e8c06f5598#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda2a257813225d4fdea912af8ff3dc4c3d8fc0d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0x47b863138a2b0cb9135d678c301ed5e8c06f5598'
  has: '80639116338214'
  says: selector 0x91163382 is dispatched to a handler in the code
  for:
  - what
- id: recover
  bytecode: '0x47b863138a2b0cb9135d678c301ed5e8c06f5598'
  has: 5afa1580156120a7573d5f5f3e3d5ffd5b5050604051601f1901519150506001600160a01b0381166120d2
  says: a static call result is read back as an address and checked non-zero (a recovery call pattern)
  for:
  - what
- id: compare
  bytecode: '0x47b863138a2b0cb9135d678c301ed5e8c06f5598'
  has: 6004546001600160a01b039081169116149b9a
  says: an address is compared for equality with the account in slot 4
  for:
  - justification
  - what
- id: slot4
  storage: '0x47b863138a2b0cb9135d678c301ed5e8c06f5598'
  slot: '0x4'
  is: '0x000000000000000000000000da2a257813225d4fdea912af8ff3dc4c3d8fc0d2'
  says: slot 4 holds this account
  for:
  - justification
  - what
- id: owner
  call: '0x47b863138a2b0cb9135d678c301ed5e8c06f5598'
  fn: owner()(address)
  is: '0xda2a257813225d4fdea912af8ff3dc4c3d8fc0d2'
  says: owner() returns the same account
  for:
  - justification
  - what
- id: owner-code
  code: '0xda2a257813225d4fdea912af8ff3dc4c3d8fc0d2'
  is: empty
  says: that account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0xda2a257813225d4fdea912af8ff3dc4c3d8fc0d2'
  min: 1
  says: that account has sent transactions
  for:
  - what
- id: base
  call: '0x47b863138a2b0cb9135d678c301ed5e8c06f5598'
  data: '0x911633821ecb96563c2b7dffc00d757094f7652530e830a0756df0da32f5bc3163dab0fe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000068a26dfed8c778bc914e16cf8d8fba7b85d0bbbd00000000000000000000000000000000000000000000000000018e07f288d4c9000000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004137311488b38ed1458e24d68b5bd82b6cd989840163ede4c60b15c685517b33aa1b68310be5c29e5ed06d193d0ce9f3526a37b100e0992ed176793171b6d9c0451c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x4bb307ca'
  says: a call with selector 0x91163382 and a throwaway key's signature reverts with 0x4bb307ca
  for:
  - evidence-1
  - what
- id: own
  call: '0x47b863138a2b0cb9135d678c301ed5e8c06f5598'
  data: '0x911633821ecb96563c2b7dffc00d757094f7652530e830a0756df0da32f5bc3163dab0fe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000068a26dfed8c778bc914e16cf8d8fba7b85d0bbbd00000000000000000000000000000000000000000000000000018e07f288d4c9000000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004137311488b38ed1458e24d68b5bd82b6cd989840163ede4c60b15c685517b33aa1b68310be5c29e5ed06d193d0ce9f3526a37b100e0992ed176793171b6d9c0451c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x47b863138a2b0cb9135d678c301ed5e8c06f5598':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000089457aa7cf23ccc04d0fe9f62baa02beb9671176'
  reverts_with: '0xb30f9235'
  says: the same call, with slot 4 set to the throwaway key's address, reverts with a different error, 0xb30f9235
  for:
  - evidence-1
  - what
- id: other
  call: '0x47b863138a2b0cb9135d678c301ed5e8c06f5598'
  data: '0x911633821ecb96563c2b7dffc00d757094f7652530e830a0756df0da32f5bc3163dab0fe000000000000000000000000000000000000000000000000000000000000000000000000000000000000000068a26dfed8c778bc914e16cf8d8fba7b85d0bbbd00000000000000000000000000000000000000000000000000018e07f288d4c9000000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004166bb5fb0d38fccbc7a6315e81f267e044a65c6aebb89fadb9ca5453098ff17ae159d5adc8b1f8f9bb73dc7e98c8c15cc137ed4993f14d02f6f6a6b823edf0da61b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x47b863138a2b0cb9135d678c301ed5e8c06f5598':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000089457aa7cf23ccc04d0fe9f62baa02beb9671176'
  reverts_with: '0x4bb307ca'
  says: with the signature changed to another key's, under the same override, it reverts with 0x4bb307ca again
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x47b86313, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Notice: the signature is compared with one stored account that reads as
    owner(). (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Selector, slot-4 compare, slot4/owner reads, owner code/nonce and the base/own/other override trio back every sentence; open questions state what was not read."
  claims: "4c71eb2a7bd6c07594882e3a5891019f16ebb45f68bb604367b1577fec8a5045"
related: []
---

## What happens

A call with selector 0x91163382 recovers an address from its signature and compares it with the account in slot 4. Slot 4 and owner() read the same account, which has no code and has sent transactions.

## Evidence

- The [contract's code](https://etherscan.io/address/0x47b863138a2b0cb9135d678c301ed5e8c06f5598#code) is unverified; setting slot 4 to a key changes the revert for that key's signature.

## Reviewer notes

### Mechanism

entry -> recover (static call) -> compare (slot 4). One variable changes: base and own differ in the slot-4 override and give different errors; other gives the first error again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 branch is claimed: not read.

### Questions

- The later guard behind error 0xb30f9235 was not identified, so whether a valid signature completes the call is not read.
- Whether other functions reach the same comparison is not read.
- What 0xacf635b9 writes was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
