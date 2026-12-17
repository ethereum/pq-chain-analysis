---
id: contract-5b8807ba-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against a stored signer account
status: candidate
severity: INFORMATIONAL
justification: A signed call passes for the stored account's signature and reverts for another key's.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  code: bytecode
  code_url: https://etherscan.io/address/0x5b8807ba6f60c1267482829004da232c7179a0f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a3535d756a6d6a42c7a9d15dabe790e21b29626'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  has: d5080f12
  says: the runtime code holds the four bytes d5080f12
  for:
  - evidence-1
  - what
- id: setsel
  bytecode: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  has: 6c19e783
  says: the runtime code holds the four bytes 6c19e783
  for:
  - notes
- id: slot1
  storage: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000016a3535d756a6d6a42c7a9d15dabe790e21b29626'
  says: storage slot 1 holds a flag bit and the account 0x6a35..9626
  for:
  - what
- id: signer-sel
  call: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  data: '0x238ac933'
  is: '0x0000000000000000000000006a3535d756a6d6a42c7a9d15dabe790e21b29626'
  says: selector 0x238ac933 returns that account
  for:
  - notes
- id: owner-sel
  call: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  data: '0x8da5cb5b'
  is: '0x0000000000000000000000006a3535d756a6d6a42c7a9d15dabe790e21b29626'
  says: selector 0x8da5cb5b returns that account
  for:
  - notes
- id: signer-code
  code: '0x6a3535d756a6d6a42c7a9d15dabe790e21b29626'
  is: empty
  says: that account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x6a3535d756a6d6a42c7a9d15dabe790e21b29626'
  is: 39
  says: that account's transaction count is 39
  for:
  - what
- id: own-sig
  call: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  data: '0xd5080f120000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e020126b37cee54291d118d4e8d0ac746ef8e0d5719447150e83a227e3c7ae0c25f3800065dfad80e50b60aa1663d79abd8aab9e899ac37a6c8dda67540a24551c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x5b8807ba6f60c1267482829004da232c7179a0f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000018b9a8d5a4a34c8501fedaad1dfc10f4fead9baba'
  reverts: false
  says: with slot 1 set to a throwaway key's account, a call carrying that key's signature of the recovered digest
    returns without reverting
  for:
  - justification
  - what
- id: other-sig
  call: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  data: '0xd5080f120000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000418fb300207e6206dd6cfef457372763c4057d1b73e9dd53fe2a3f8a31b5e25cee28abcaa495dbd6146178b4ee1302014229f7de7cc792e534ac9b114d33f703b11b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x5b8807ba6f60c1267482829004da232c7179a0f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000018b9a8d5a4a34c8501fedaad1dfc10f4fead9baba'
  reverts_with: bad sig
  says: the same call carrying another key's signature reverts with 'bad sig'
  for:
  - justification
  - what
- id: set-owner
  call: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  data: '0x6c19e7830000000000000000000000003333333333333333333333333333333333333333'
  from: '0x6a3535d756a6d6a42c7a9d15dabe790e21b29626'
  reverts: false
  says: selector 0x6c19e783 called from the account of selector 0x8da5cb5b returns without reverting
  for:
  - notes
- id: set-stranger
  call: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  data: '0x6c19e7830000000000000000000000003333333333333333333333333333333333333333'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: the same call from another account reverts
  for:
  - notes
- id: flag-read
  call: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  data: '0x4b8bcb58'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: selector 0x4b8bcb58 returns 1 at the block
  for:
  - what
- id: flag-cleared
  call: '0x5b8807ba6f60c1267482829004da232c7179a0f2'
  data: '0xd5080f120000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e020126b37cee54291d118d4e8d0ac746ef8e0d5719447150e83a227e3c7ae0c25f3800065dfad80e50b60aa1663d79abd8aab9e899ac37a6c8dda67540a24551c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x5b8807ba6f60c1267482829004da232c7179a0f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000008b9a8d5a4a34c8501fedaad1dfc10f4fead9baba'
  reverts: true
  says: the same signed call with the flag bit above the account in slot 1 cleared (the only change) reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5b8807ba, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signed call passes for the stored account''s signature and reverts for
    another key''s. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own-sig/other-sig pair with slot 1 override, flag-cleared and flag-read, slot1, signer-code and signer-nonce back every sentence; open questions are stated."
  claims: "27189afbaf9329288213f7bc819ef5f922a8cfb6d45cb19d00124c7a7df8be78"
related: []
---

## What happens

A call with selector 0xd5080f12 returns when its signature recovers to the account in storage slot 1 and the flag bit above it is set. The selector 0x4b8bcb58 returns 1 at the block. That account has no code and has sent 39 transactions.

## Evidence

- [Code page](https://etherscan.io/address/0x5b8807ba6f60c1267482829004da232c7179a0f2#code) of the contract.

## Reviewer notes

### Mechanism

entry, own-sig, other-sig: the call with selector 0xd5080f12 passes with a signature of the stored account in slot 1 and reverts for another key.

### Checks

- Header facts: this address alone, at block 26,438,999.

### Questions

- What the setter writes was not read here. What the function with selector 0x6c19e783 writes is not read (a call shows its guard, not its effect); other entries of the contract that may recover signatures and any direct path are not read.
- Whether an account with ERC-1271 code passes was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
