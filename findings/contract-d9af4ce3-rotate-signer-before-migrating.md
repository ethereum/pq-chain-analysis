---
id: contract-d9af4ce3-rotate-signer-before-migrating
format: 2
title: TeaFi paymaster operator must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator moves its account to real code; the admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  project: teafi
  code: bytecode
  code_url: https://etherscan.io/address/0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the operator role to a new key and revoke the old one before the operator's account moves to real
  code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the contract is an ERC-4337 paymaster with validatePaymasterUserOp
  for:
  - what
- id: ec
  bytecode: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  has: '60018888888860405160008152'
  says: the recovery calls the ecrecover precompile (address 1) with its four arguments and all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  has: 7f97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b92960001b826111d656
  says: after the recovery the code looks up the signer under the operator role; without the role validation fails
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
- id: grant
  selector: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  fn: grantRole(bytes32,address)
  says: grantRole is in the code
  for:
  - action
  - justification
  - what
- id: revoke
  selector: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the code
  for:
  - action
- id: oprole
  call: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  fn: OPERATOR_ROLE()(bytes32)
  is: '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  says: the operator role id, the constant the signature check uses
  for:
  - notes
- id: opmembers
  call: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is:
  - '0xbf529dd6bf805234954a6fba81f781e90357b819'
  says: one account holds the operator role
  for:
  - what
- id: opcode
  code: '0xbf529dd6bf805234954a6fba81f781e90357b819'
  is: empty
  says: the operator account has no code
  for:
  - notes
- id: opnonce
  nonce: '0xbf529dd6bf805234954a6fba81f781e90357b819'
  is: 0
  says: 'the operator account has never sent a transaction: it only signs'
  for:
  - notes
- id: opadmin
  call: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the operator role
  for:
  - action
  - justification
  - what
- id: admins
  call: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - '0xdcd85ded75e992164c8ff0666c5a46a0944a6b2f'
  says: one account holds the default admin role
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0xdcd85ded75e992164c8ff0666c5a46a0944a6b2f'
  is: delegation
  says: the admin is an account with an EIP-7702 delegation, which can call grantRole directly
  for:
  - action
- id: adminnonce
  nonce: '0xdcd85ded75e992164c8ff0666c5a46a0944a6b2f'
  min: 197
  says: the admin account has sent transactions
  for:
  - notes
- id: paused
  call: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  fn: paused()(bool)
  is: false
  says: the paymaster is not paused
  for:
  - notes
- id: name
  call: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - TeaFiPaymaster
  - '1'
  - 1
  - '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's signing domain names it TeaFiPaymaster
  for:
  - project
  - what
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  is: 3657749880700549
  says: the paymaster's own deposit at the EntryPoint, which pays for sponsored gas, is about 0.00366 ETH
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  is: 4070435
  says: the paymaster holds about 4 USDC
  for:
  - whose
- id: tx
  tx: '0xc7c5c83e214bef29800165d019d7b8890608f888d46ff99d958ecbd7c4bd6855'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a real handleOps transaction to the EntryPoint succeeded
  for:
  - evidence-2
- id: uopevent
  logs: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 22930034
  to: 22930034
  count: 1
  has: d9af4ce37ce36bbfb120cd60987b43ca2c86c143
  says: the EntryPoint logged the operation in that block with this address as its paymaster
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143"
  data: "0x2f2ff15d97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929000000000000000000000000abababababababababababababababababababab"
  from: "0xdcd85ded75e992164c8ff0666c5a46a0944a6b2f"
  is: "0x"
  says: the admin replaces the signer by a direct call (grantRole), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143"
  data: "0x2f2ff15d97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9af4ce3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TeaFi paymaster (unverified): sponsors a user operation only when the operator-role key signs
    it with ECDSA; the admin can rotate the operator with grantRole/revokeRole. PQ-17, INFORMATIONAL (re-rated from
    LOW), candidate on bytecode. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover then OPERATOR_ROLE lookup in bytecode, no 1271 selector; one codeless operator, role admin is a live 7702 EOA holding grantRole/revokeRole: all checks pass at block"
  claims: "ed10531bc57fd1c7d5ef7f1b93fbb93a7c0f97c32173e3482f242e11b206abcf"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "2509bc7c41ac265ce04674ebc36593aa1557b5ef809d47322a7efa13afce8c88"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "9388d33f3cbd5fd36d9402802e16cb92acfd04d14734feb217ca61e04236e45b"
related: []
---

## What happens

TeaFi's paymaster sponsors a user operation only if it carries an ECDSA signature from an account with the operator role, held by one key. If that account moves to real code, sponsorship fails until the admin grants the role to a new key; no vouch can be set in the bundler's validation.

## Evidence

- The [code](https://etherscan.io/address/0xd9af4ce37ce36bbfb120cd60987b43ca2c86c143#code) recovers the operator signature with ecrecover, requires the operator role, and never asks ERC-1271.
- [A sponsored operation](https://etherscan.io/tx/0xc7c5c83e214bef29800165d019d7b8890608f888d46ff99d958ecbd7c4bd6855) went through with this paymaster.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. validatePaymasterUserOp (selector 0x52b7512c) hashes the paymaster data, turns it into a signed-message hash, and recovers the signer through the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x27bf, OpenZeppelin tryRecover). At 0x2317-0x2380 it returns 1 (signature failure) when the recovered address is zero or when hasRole(OPERATOR_ROLE, signer) is false (PUSH32 of the role at 0x2350, jump to the role-mapping read at 0x11d6); then it checks the operator-user nonce. The operator role has one member, 0xbf529dd6bf805234954a6fba81f781e90357b819, an account without code and nonce 0: it signs off chain only. The role's admin is DEFAULT_ADMIN_ROLE, held by 0xdcd85ded75e992164c8ff0666c5a46a0944a6b2f, an EOA with an EIP-7702 delegation and nonce 197, which calls grantRole and revokeRole directly. The contract is not paused. It holds a 0.00366 ETH deposit at EntryPoint 0x4337084d9e255ff0702461cf8895ce9e3b5ff108 and about 4 USDC. The last recoveries in the study's tables are from July 2025 (block 22,930,237); no transaction called it in the 90 days to the block, so the paymaster is dormant but the admin and operator can resume it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a key already with code: the only operator has no code at the block.
- Ruled out: a pause nobody can lift: paused() is false at the block.
- Covered: the admin 0xdcd8…6b2f replaces the signer by grantRole, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live admin replaces the signer by a direct call.
