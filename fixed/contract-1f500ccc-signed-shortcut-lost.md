---
id: contract-1f500ccc-signed-shortcut-lost
format: 2
title: Permit by signature stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve by the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f500cccc90bdf334c929bcdadd5e812c945eedc'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f500cccc90bdf334c929bcdadd5e812c945eedc#code
  proxy_of: '0xec7d268d2538f7ead102efa39283d80178e97709'
  copies: 2
  family: ac3ba51d1ee3b998589ab8c31260a7e7
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Use approve directly, not permit, before moving an account to real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x1f500cccc90bdf334c929bcdadd5e812c945eedc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 28
  - '0xa0e36d74d20a38dd09a255b6c6fabe8047b652dcb8ea4c0d8dcfefca2b0e84d5'
  - '0x115f51d3642f8d1b7866d012c78076ba3da7336be9ce69c3a641903fa0a1cae5'
  from: '0x3333333333333333333333333333333333333333'
  says: permit for a valid owner signature does not revert
  is: []
  for:
  - evidence-1
  - justification
  - what
- id: stub-refused
  call: '0x1f500cccc90bdf334c929bcdadd5e812c945eedc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 28
  - '0xf37df7786f15b7715d05412055626e182b299600b1630468bcfd358f765edf47'
  - '0x39fb431f00a62ac4c19bbd91dbae79941ccc78bca9fe0df77d8ca0d7aa820045'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x00000000000000000000000000000000000000b1':
      code: '0x631626ba7e60e01b5f5260205ff3'
  reverts: true
  says: permit with a stub owner that answers the magic value, signed by another key, reverts
  for:
  - action
  - justification
  - what
- id: stub-magic
  call: '0x00000000000000000000000000000000000000b1'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x00000000000000000000000000000000000000b1':
      code: '0x631626ba7e60e01b5f5260205ff3'
  is: '0x1626ba7e'
  says: the stub answers the ERC-1271 magic value
  for:
  - what
- id: approve-ok
  call: '0x1f500cccc90bdf334c929bcdadd5e812c945eedc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x3333333333333333333333333333333333333333'
  is: true
  says: a holder's own approve returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x1f500cccc90bdf334c929bcdadd5e812c945eedc'
  fn: totalSupply()(uint256)
  is: 1898730458
  says: the supply is above zero
  for:
  - what
- id: paused
  call: '0x1f500cccc90bdf334c929bcdadd5e812c945eedc'
  fn: paused()(bool)
  is: false
  says: paused() is false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f500ccc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit recovers the owner with ecrecover only (an
    ERC-1271 stub changes nothing); live as read, supply is nonzero, not paused; the holder''s direct approve works;
    unverified code, a candidate at bytecode level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, stub-refused (ERC-1271 stub owner reverts), approve-ok, supply and paused=false settle the PQ-19 claim; live path stated; candidate at bytecode level."
  claims: "03b9beb277bebb331062afd784310703d7dfcb1ad44a6430812086cf908d2903"
related: []
---

## What happens

The token's permit sets an allowance from an ECDSA signature by the owner; it works now. An owner that answers the ERC-1271 magic value does not help: its permit is refused, so only the key's own signature counts. A holder can still call approve itself.

## Evidence

- [The token](https://etherscan.io/address/0x1f500cccc90bdf334c929bcdadd5e812c945eedc#code) accepts permit for a valid owner signature at the pinned block.

## Reviewer notes

### Mechanism

permit-ok: a valid signature by a throwaway key passes. stub-refused: an owner address with stub code answering the magic value, with a signature by another key, is refused. approve-ok: approve works. Unverified code: the tie rests on these calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: paused-ok: paused() is false; supply: the supply is above zero, so the path is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
