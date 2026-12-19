---
id: contract-7ef3228f-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit only; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ef3228f79db948926427eba637dec4d60fc79f5'
  code: bytecode
  code_url: https://etherscan.io/address/0x7ef3228f79db948926427eba637dec4d60fc79f5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from the holder's own account before moving it to real code, instead of signing
  a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x7ef3228f79db948926427eba637dec4d60fc79f5'
  fn: name()(string)
  is: RescueKit v0.1
  says: the token's name
  for:
  - what
- id: supply
  call: '0x7ef3228f79db948926427eba637dec4d60fc79f5'
  fn: totalSupply()(uint256)
  is: '80000000000000000000000000000'
  says: total supply
  for:
  - what
- id: permit-ok
  call: '0x7ef3228f79db948926427eba637dec4d60fc79f5'
  data: '0xd505accf0000000000000000000000005c957be5246ed6cd8bc269e081349749ad0c505800000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001beb92e28c28d5668bc6897834191087916ba412d6e9097eedf19b1556b3f39a776a0a750cfbdb89f021eb89f9ba6ad67100bad56c115e48a4fbfba717d70c004c'
  is: 0x
  says: a valid permit signature of a throwaway key is accepted
  for:
  - evidence-1
  - justification
  - what
- id: bad-eoa
  call: '0x7ef3228f79db948926427eba637dec4d60fc79f5'
  data: '0xd505accf0000000000000000000000005c957be5246ed6cd8bc269e081349749ad0c505800000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  reverts: true
  says: a bad signature reverts for an owner with no code
  for:
  - what
- id: bad-stub
  call: '0x7ef3228f79db948926427eba637dec4d60fc79f5'
  data: '0xd505accf0000000000000000000000005c957be5246ed6cd8bc269e081349749ad0c505800000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  override:
    '0x5c957be5246ed6cd8bc269e081349749ad0c5058':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature reverts when the owner address holds ERC-1271-answering code
  for:
  - evidence-1
  - justification
  - what
- id: approve-stub
  call: '0x7ef3228f79db948926427eba637dec4d60fc79f5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x5c957be5246ed6cd8bc269e081349749ad0c5058'
  override:
    '0x5c957be5246ed6cd8bc269e081349749ad0c5058':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: approve from the code-holding owner returns true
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
- who: r-0x7ef3228f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok accepts a valid signature; bad-eoa and bad-stub both revert 'RESCUE: seal' (only owner code differs); approve-stub returns true; name and supply read."
  claims: "5ed52ab047d0a7c4612c529f1a78105e5845e2e61b91ee1cadf86c8b34921261"
related: []
---

## What happens

The token named RescueKit v0.1 accepts a valid permit signature; total supply reads 80000000000000000000000000000. An owner address holding ERC-1271 code does not help: a bad signature still reverts, so only a recovered ECDSA address counts. Approve from the holder works.

## Evidence

- [Unverified code](https://etherscan.io/address/0x7ef3228f79db948926427eba637dec4d60fc79f5#code): a permit with a valid signature for a throwaway key passes, and the same call with a bad signature reverts even when that owner address holds ERC-1271 code.

## Reviewer notes

### Mechanism

permit-ok: a valid signature of the owner's key is accepted. bad-eoa and bad-stub: the same bad-signature call reverts with the same reason whether the owner has no code or holds code that returns the ERC-1271 magic value, so no ERC-1271 branch is asked. approve-stub: approve from that code-holding owner returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Closed path: permit-ok shows a valid signature is accepted at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
