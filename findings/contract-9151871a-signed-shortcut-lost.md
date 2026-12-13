---
id: contract-9151871a-signed-shortcut-lost
format: 2
title: ExxonOilToken permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; approve from the account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  code: bytecode
  code_url: https://etherscan.io/address/0x9151871a4081bbab013cb682db9f6ded220c38e7#code
  copies: 17
  family: f509f10fa9b986149e378a1c953cd014
  upgradeable: 'no'
  admin: '0x15339b9bef93868bdde6c24f717444595546e0be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve directly from the account before it takes real code; permit stops working for it.
evidence_level: bytecode
checks:
- id: name
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  fn: name()(string)
  is: ExxonOilToken
  says: the token's name() answers ExxonOilToken
  for:
  - what
- id: supply
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  fn: totalSupply()(uint256)
  is: 0
  says: 'no token exists yet: total supply is 0'
  for:
  - evidence-2
  - what
- id: paused
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - evidence-2
  - what
- id: owner
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  fn: owner()(address)
  is: '0x15339b9bEF93868bdDE6C24f717444595546E0BE'
  says: owner() names the account that can mint
  for:
  - what
- id: mint-owner
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  from: '0x15339b9bEF93868bdDE6C24f717444595546E0BE'
  says: a mint call from the owner goes through
  data: '0x40c10f19000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000003e8'
  is: 0x
  for:
  - evidence-2
  - what
- id: mint-other
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  reverts_with: '0x118cdaa7'
  says: the same mint call from any other account reverts (unauthorized account)
  data: '0x40c10f19000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  says: a permit signed by the owner's own key (a throwaway test key, no code) is accepted
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000000c100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ca77d2073ca3589da75b308a66b825252a43de9365f06a3215034cf182265f97b5d66b7c88484a4600aae43e57766c9e10cd49c3bfe3806af258aee79620508c0'
  is: 0x
  for:
  - what
- id: permit-wrong
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  reverts_with: '0x4b800e46'
  says: a permit signed by a different key is refused (invalid signer)
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000000c100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b0c2d155da7c7f4774bddb5d290288449bb192994c649fc942897ef5c620627f156b36d84e91644bd66cea0ecc1beb3a334a76607f98df2dcd154dae66781fbba'
  for:
  - what
- id: permit-stub-ok
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with real code at the owner's address, a permit signed by that address's key is still accepted by ECDSA
    recovery today
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000000c100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ca77d2073ca3589da75b308a66b825252a43de9365f06a3215034cf182265f97b5d66b7c88484a4600aae43e57766c9e10cd49c3bfe3806af258aee79620508c0'
  is: 0x
  for:
  - evidence-1
- id: permit-stub-wrong
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: with real code answering the ERC-1271 magic value at the owner, a permit signed by another key is still
    refused
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000000c100000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b0c2d155da7c7f4774bddb5d290288449bb192994c649fc942897ef5c620627f156b36d84e91644bd66cea0ecc1beb3a334a76607f98df2dcd154dae66781fbba'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-stub
  call: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000c1'
  - 1000
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: an account with real code can still approve directly
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x9151871a4081bbab013cb682db9f6ded220c38e7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector does not appear in the runtime code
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
- who: r-9151871a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): ExxonOilToken permit stops for holders whose accounts take real
    code. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic value
    is refused; the holder''s direct call still works); path state as the card states it from the guards read: The
    token has no supply now, so the path is dormant; its owner can mint. Evidence: bytecode evidence (unverified
    code), a candidate. No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-stub-wrong and permit-stub-ok show ECDSA-only owner check unchanged by real code; approve-stub works; supply 0 with owner mint open states the path dormant."
  claims: "df02cd56bcecac02f7489a12f851a6193ecc74e7b74dbeeeda3763c738c2bdc8"
related: []
---

## What happens

ExxonOilToken accepts a permit only when ECDSA recovery gives the owner; an owner with real code is never asked. A holder whose account takes real code loses permit; approve from that account still works. The token has no supply now, so the path is dormant; its owner can mint.

## Evidence

- [Differential call](https://etherscan.io/address/0x9151871a4081bbab013cb682db9f6ded220c38e7#code): an owner with real code that answers the ERC-1271 value is still refused a permit signed by another key.
- [Total supply is 0](https://etherscan.io/address/0x9151871a4081bbab013cb682db9f6ded220c38e7#readContract), the token is not paused, and a mint call from the owner goes through.

## Reviewer notes

### Mechanism

permit-ok and permit-wrong show the owner argument is compared with the ECDSA-recovered signer; permit-stub-ok and permit-stub-wrong show real code at the owner changes neither result; no1271 shows no ERC-1271 selector. approve-stub shows the direct path. supply, paused, mint-owner and mint-other show the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 branch: no1271 and permit-stub-wrong
- Ruled out: a closed path: mint-owner goes through while supply is 0
- Ruled out: other copies of this code are not examined here

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
