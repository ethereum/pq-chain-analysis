---
id: contract-62725817-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x627258172dd13a105f12ca738a1075e68b0971ff'
  code: bytecode
  code_url: https://etherscan.io/address/0x627258172dd13a105f12ca738a1075e68b0971ff#code
  proxy_of: '0xda634a89d62897914f2171681a52a30bc5852330'
  copies: 2
  family: c050586303d17ae436604ddbf426df7f
  upgradeable: 'yes'
  admin: '0x17820dc0bf7a904620405e0eda93b072e3adfa16'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once your account takes real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xda634a89d62897914f2171681a52a30bc5852330'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function selector
  for:
  - justification
  - what
- id: name
  call: '0x627258172dd13a105f12ca738a1075e68b0971ff'
  fn: name()(string)
  is: byerak
  says: the token's name reads byerak
  for:
  - notes
- id: supply
  call: '0x627258172dd13a105f12ca738a1075e68b0971ff'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: total supply is above zero
  for:
  - what
- id: paused
  call: '0x627258172dd13a105f12ca738a1075e68b0971ff'
  fn: paused()(bool)
  is: false
  says: the pause flag reads false
  for:
  - what
- id: valid
  call: '0x627258172dd13a105f12ca738a1075e68b0971ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - '18446744073709551616'
  - 28
  - '0x636b8e47d65d256af2ab6ed899cd42d7d817598fe51077852a25e5ccad7013c0'
  - '0x7742924239822f44c655bf54f03f09a6780488759daf2bc5541c58938ede789e'
  is: null
  says: a valid owner signature is accepted
  for:
  - what
- id: wrong-plain
  call: '0x627258172dd13a105f12ca738a1075e68b0971ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 2
  - '18446744073709551616'
  - 28
  - '0x636b8e47d65d256af2ab6ed899cd42d7d817598fe51077852a25e5ccad7013c0'
  - '0x7742924239822f44c655bf54f03f09a6780488759daf2bc5541c58938ede789e'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature that does not match reverts when the owner has no code
  for:
  - evidence-1
  - what
- id: wrong-stub
  call: '0x627258172dd13a105f12ca738a1075e68b0971ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 2
  - '18446744073709551616'
  - 28
  - '0x636b8e47d65d256af2ab6ed899cd42d7d817598fe51077852a25e5ccad7013c0'
  - '0x7742924239822f44c655bf54f03f09a6780488759daf2bc5541c58938ede789e'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call reverts the same way when the owner has code answering the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve-stub
  call: '0x627258172dd13a105f12ca738a1075e68b0971ff'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: a direct approve succeeds from an owner that has that code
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
- who: r-0x62725817, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts the owner''s
    ECDSA signature only and an ERC-1271 stub at the owner changes nothing, approve works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wrong-plain vs wrong-stub revert identically (only owner code differs); valid accepted, paused false, supply>0, approve-stub succeeds: every sentence is a read value."
  claims: "80d3545513a41382a5952e1e085037f613209aa27ea0d8c83c25b2c913de1aa8"
related: []
---

## What happens

This token accepts permit signatures from an owner's ECDSA key and does not ask an owner whose account has code. Permit is live: supply is above zero, the pause flag reads false and a valid signature is accepted. A holder whose account takes real code loses permit but can still approve.

## Evidence

- [The token's code](https://etherscan.io/address/0x627258172dd13a105f12ca738a1075e68b0971ff#code) reverts a bad permit signature the same way with and without ERC-1271 code at the owner.

## Reviewer notes

### Mechanism

permit-sel shows the implementation has the permit selector. wrong-plain and wrong-stub give the same mismatching signature with and without ERC-1271-answering code at the owner; both revert, so that code is not asked. valid shows a correct signature passes; approve-stub shows the direct approve works from an owner with that code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch for owners with code: wrong-stub reverts like wrong-plain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
