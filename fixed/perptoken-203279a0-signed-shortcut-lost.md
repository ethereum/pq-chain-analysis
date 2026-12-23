---
id: perptoken-203279a0-signed-shortcut-lost
format: 2
title: Unicorn permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit trusts the recovered address alone; a holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5'
  name: PerpToken
  code: verified
  code_url: https://etherscan.io/address/0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5#code
  copies: 16
  family: d474486b10fd6aeb2a45c3b925858f48
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve, not permit, once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5'
  fn: name()(string)
  says: the token's name is Unicorn
  is: Unicorn
  for:
  - notes
- id: supply
  call: '0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5'
  fn: totalSupply()(uint256)
  says: the token has a supply, so permit has holders to serve
  is: '1000000000000000000000000'
  for:
  - what
- id: ok
  call: '0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x9916f40f61745c379c4cf427df0889f4fac6ad2b'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0x70400c279a1edf0436565b193d911cb2f8142050ece2ecd7687d9b61b1a3cd4a'
  - '0x11a5959801ba309d7f171f0f661e34db270fff0c83ebded0a98a088997dca482'
  says: permit accepts a signature made by the owner's key
  is: 0x
  for:
  - evidence-1
  - what
- id: badsig
  call: '0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x9916f40f61745c379c4cf427df0889f4fac6ad2b'
  - '0x0000000000000000000000000000000000000002'
  - '2'
  - '4102444800'
  - '27'
  - '0x70400c279a1edf0436565b193d911cb2f8142050ece2ecd7687d9b61b1a3cd4a'
  - '0x11a5959801ba309d7f171f0f661e34db270fff0c83ebded0a98a088997dca482'
  says: permit refuses the same signature when a value in it is changed
  reverts_with: '0xddafbaef'
  for:
  - what
- id: code
  call: '0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x9916f40f61745c379c4cf427df0889f4fac6ad2b'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0x70400c279a1edf0436565b193d911cb2f8142050ece2ecd7687d9b61b1a3cd4a'
  - '0x11a5959801ba309d7f171f0f661e34db270fff0c83ebded0a98a088997dca482'
  says: with real code at the owner, permit still accepts the owner key's signature today
  override:
    '0x9916f40f61745c379c4cf427df0889f4fac6ad2b':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  is: 0x
  for:
  - evidence-1
- id: no1271
  call: '0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x3c5edfabfddff1e9f53d0e326790515093aef1136f7fe760649f2d68a45432c9'
  - '0x4041cae3f5a8958a687c70e957a5b30c4daeddb82fca9b171db59efbff637441'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: '0xddafbaef'
  says: 'an owner with real code that answers the ERC-1271 magic value is not asked: a signature by another key
    is refused'
  for:
  - justification
  - what
- id: approve
  call: '0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '5'
  from: '0x00000000000000000000000000000000000000aa'
  says: a holder approves a spender by calling approve directly
  is: 'true'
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
- who: r-203279a0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit recovers the owner with ecrecover only and
    never asks an owner with real code; live as read; a direct approve still works; a candidate at bytecode level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady ERC20.permit (ERC20.sol:389-465) only ecrecovers, no ERC-1271 branch; ok/badsig/code/no1271/approve checks passed on the node and permit is live today."
  claims: "851f2984c1d938e483013f407db3b0a4fddf8c423ec9ddb5d642677417161c0e"
related: []
---

## What happens

Unicorn lets a holder set an allowance with permit, a signature checked by recovering the signer's address. It never asks an owner with real code, so that holder loses permit but keeps approve.

## Evidence

- [Contract code](https://etherscan.io/address/0x203279a0e3561b7cfc6f6c6bded974dd314d1fb5#code): permit accepts the owner's signature today, with or without code at the owner.

## Reviewer notes

### Mechanism

ok and badsig: permit executes for the owner's signature and refuses a changed one. code: real code at the owner changes nothing today. no1271: an owner stub answering the ERC-1271 magic value does not make another key's signature pass. approve: direct approval works.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 branch: no1271 shows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
