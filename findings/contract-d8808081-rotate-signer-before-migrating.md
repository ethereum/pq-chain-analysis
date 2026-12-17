---
id: contract-d8808081-rotate-signer-before-migrating
format: 2
title: Signed call checks a role holder signature; rotate before real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signing account takes real code; an account with the admin role can change
  who holds the role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd88080814403597a601720b66e5aa12d4a42e675'
  code: bytecode
  code_url: https://etherscan.io/address/0xd88080814403597a601720b66e5aa12d4a42e675#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Grant the role to a new account and revoke the old signer's before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: sel
  bytecode: '0xd88080814403597a601720b66e5aa12d4a42e675'
  has: 86f18cf7
  says: the runtime code holds the four bytes 86f18cf7
  for:
  - what
- id: role-holder
  call: '0xd88080814403597a601720b66e5aa12d4a42e675'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x77d1d1638d6770de23125f6298d2814a6ecebccc'
  is: true
  says: this account holds the role with this id at the block
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0x77d1d1638d6770de23125f6298d2814a6ecebccc'
  is: empty
  says: that account holds no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x77d1d1638d6770de23125f6298d2814a6ecebccc'
  min: 1
  says: that account has sent transactions
  for:
  - what
- id: real-tx
  tx: '0x59279ba9c3aee276c3e106ea1f08756a72d14225c8472d85581d5615fe8e78f9'
  to: '0xd88080814403597a601720b66e5aa12d4a42e675'
  ok: true
  says: a transaction to this address succeeded
  for:
  - evidence-1
- id: pre-ok
  call: '0xd88080814403597a601720b66e5aa12d4a42e675'
  data: '0x86f18cf700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000027d0000000000000000000000006b3c4ff0f31567d2f614f0cd3274ba172770b21300000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418cf4d88adfa0f16c83e0ea2188c077b11be33716d89a716600e40536693608fe1bd8b778d71a7793ed63ecf1b5723883980a191de87d8cc3637a57665ffd5c571b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000005cd628c1058cc428000000000000000000000000000000000000000000000000000000000000000100000000000000000000000072e9d9038ce484ee986fea183f8d8df93f9ada13'
  reverts: false
  at: 26096662
  says: that call's calldata, run at the block before its transaction, does not revert
  for:
  - what
- id: pre-ctrl
  call: '0xd88080814403597a601720b66e5aa12d4a42e675'
  data: '0x86f18cf700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000027d0000000000000000000000006b3c4ff0f31567d2f614f0cd3274ba172770b21300000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418cf4d88adfa0f16c83e0ea2188c077b11be33716d89a716600e40536693608fe1bd8b778d71a7793ed63ecf1b5723883980a191de87d8cc3637a57665ffd5c571b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000005cd628c1058cc428000000000000000000000000000000000000000000000000000000000000000100000000000000000000000072e9d9038ce484ee986fea183f8d8df93f9ada13'
  reverts: false
  at: 26096662
  override:
    '0xd88080814403597a601720b66e5aa12d4a42e675':
      stateDiff:
        '0xb8c3467eb47f573f5dd20a323948d024807eb756702301d94fd071d3811a9de8': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'control: the same call with the role-membership slot of that account written with its current value, 1,
    does not revert'
  for:
  - notes
- id: pre-role-off
  call: '0xd88080814403597a601720b66e5aa12d4a42e675'
  data: '0x86f18cf700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000027d0000000000000000000000006b3c4ff0f31567d2f614f0cd3274ba172770b21300000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418cf4d88adfa0f16c83e0ea2188c077b11be33716d89a716600e40536693608fe1bd8b778d71a7793ed63ecf1b5723883980a191de87d8cc3637a57665ffd5c571b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000005cd628c1058cc428000000000000000000000000000000000000000000000000000000000000000100000000000000000000000072e9d9038ce484ee986fea183f8d8df93f9ada13'
  reverts_with: 'SmartCreditReward: Invalid signature'
  at: 26096662
  override:
    '0xd88080814403597a601720b66e5aa12d4a42e675':
      stateDiff:
        '0xb8c3467eb47f573f5dd20a323948d024807eb756702301d94fd071d3811a9de8': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call with that role-membership slot set to 0 reverts with the invalid-signature message
  for:
  - justification
  - what
- id: pre-bad-sig
  call: '0xd88080814403597a601720b66e5aa12d4a42e675'
  data: '0x86f18cf700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000027d0000000000000000000000006b3c4ff0f31567d2f614f0cd3274ba172770b21300000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418cf4d88adfa0f16d83e0ea2188c077b11be33716d89a716600e40536693608fe1bd8b778d71a7793ed63ecf1b5723883980a191de87d8cc3637a57665ffd5c571b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000005cd628c1058cc428000000000000000000000000000000000000000000000000000000000000000100000000000000000000000072e9d9038ce484ee986fea183f8d8df93f9ada13'
  reverts_with: 'SmartCreditReward: Invalid signature'
  at: 26096662
  says: the same call with one byte of the signature changed reverts with the same message
  for:
  - what
- id: no-1271
  bytecode: '0xd88080814403597a601720b66e5aa12d4a42e675'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: guard
  call: '0xd88080814403597a601720b66e5aa12d4a42e675'
  fn: grantRole(bytes32,address)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'AccessControl: account 0x0000000000000000000000000000000000000001 is missing role 0x0000000000000000000000000000000000000000000000000000000000000000'
  says: grantRole for this role reverts from a stranger because it lacks the role with id zero
  for:
  - action
  - justification
  - what
- id: admin
  call: '0xd88080814403597a601720b66e5aa12d4a42e675'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of this role has id zero
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xd88080814403597a601720b66e5aa12d4a42e675'
  fn: paused()(bool)
  is: false
  says: paused() reads false at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd88080814403597a601720b66e5aa12d4a42e675'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xd8808081, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks until the signing account takes real code; an account with
    the admin role can change who holds the role. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pre-ok/pre-ctrl pass, pre-role-off (slot of 0x77d1's role membership zeroed) and pre-bad-sig revert with the signature error; signer-code empty, guard/admin back grantRole claim."
  claims: "05e0064b88ce7afdd998834f47d5917aa3cae74f090ea91ceb82c15bc784d4fc"
related: []
---

## What happens

A call with selector 0x86f18cf7 passes when its signature matches an account that holds a role. That account holds no code and has sent transactions; granting the role needs a holder of another role.

## Evidence

- [Transaction 0x59279ba9](https://etherscan.io/tx/0x59279ba9c3aee276c3e106ea1f08756a72d14225c8472d85581d5615fe8e78f9) is a transaction to this contract that succeeded.

## Reviewer notes

### Mechanism

pre-ok: the calldata of that transaction passes at the block before it; pre-role-off sets the role-membership slot of that account (pre-ctrl keeps the value and passes) and the call reverts with the invalid-signature message, as pre-bad-sig does for a changed signature byte. guard and admin show grantRole refuses a stranger; no-1271 shows the ERC-1271 selector is not in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: no-1271 shows its selector absent from the runtime code.
- Ruled out: Value held: eth reads 0 at the block.

### Questions

- Which account holds the admin role, and whether it can reach grantRole, is not read.
- The second signed entry point (selector 0xcef6d209) and the state of the path from other guards (paused() reads false) are not tied by differential.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
