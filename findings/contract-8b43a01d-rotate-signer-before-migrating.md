---
id: contract-8b43a01d-rotate-signer-before-migrating
format: 2
title: TeaFi paymaster refuses an operator key once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless an operator moves its account to real code, and the admin can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  project: teafi
  code: bytecode
  code_url: https://etherscan.io/address/0x8b43a01d58490f94f4fe897d1bead7ee1430da9c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdcd85ded75e992164c8ff0666c5a46a0944a6b2f'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the operator role to a new key and revoke the old one before moving an operator's account to real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16148061251757506125157f97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b92960001b826112ed565b
  says: after recovery the code fails validation when the signer is zero or hasRole(OPERATOR_ROLE, signer) is false
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  has: 5b6000600188888888604051600081526020016040526040516129699493929190614244565b6020604051602081039080840390855afa
  says: the signer is recovered by a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - what
- id: grant
  bytecode: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  has: 5b610a4b82610a23565b610a5481611774565b610a5e8383611b0756
  says: grantRole checks the caller holds the role's admin role, then grants the role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  bytecode: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  has: 5b61169682610a23565b61169f81611774565b6116a98383611b5556
  says: revokeRole checks the caller holds the role's admin role, then revokes the role
  for:
  - action
  - evidence-2
  - justification
- id: opcount
  call: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: 2
  says: two accounts hold OPERATOR_ROLE
  for:
  - evidence-2
- id: op0
  call: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - 0
  is: '0xbf529dd6bf805234954a6fba81f781e90357b819'
  says: the first operator key
  for:
  - evidence-2
- id: op1
  call: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - 1
  is: '0xcd51f772e745ba62fb7a6531984b1c147ee39040'
  says: the second operator key
  for:
  - evidence-2
- id: op0code
  code: '0xbf529dd6bf805234954a6fba81f781e90357b819'
  is: empty
  says: the first operator is a plain account
  for:
  - evidence-2
- id: op1code
  code: '0xcd51f772e745ba62fb7a6531984b1c147ee39040'
  is: empty
  says: the second operator is a plain account
  for:
  - evidence-2
- id: roleadmin
  call: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers OPERATOR_ROLE
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: admincount
  call: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - admin
- id: admin
  call: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xdcd85ded75e992164c8ff0666c5a46a0944a6b2f'
  says: the admin that can grant and revoke the operator role
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: adminlive
  nonce: '0xdcd85ded75e992164c8ff0666c5a46a0944a6b2f'
  min: 197
  says: the admin account has sent at least 197 transactions
  for:
  - justification
- id: name
  call: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - TeaFiPaymaster
  - '1'
  - 1
  - '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it TeaFiPaymaster
  for:
  - project
  - what
- id: ep
  call: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint this paymaster serves
  for:
  - what
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
  is: 0
  says: the paymaster has no deposit at its EntryPoint
  for:
  - what
- id: validate-sel
  bytecode: '0x8b43a01d58490f94f4fe897d1bead7ee1430da9c'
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
  call: "0x8b43a01d58490f94f4fe897d1bead7ee1430da9c"
  data: "0x2f2ff15d97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929000000000000000000000000abababababababababababababababababababab"
  from: "0xdcd85ded75e992164c8ff0666c5a46a0944a6b2f"
  is: "0x"
  says: the admin replaces the signer by a direct call (grantRole), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x8b43a01d58490f94f4fe897d1bead7ee1430da9c"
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
- who: r-8b43a01d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the TeaFiPaymaster (ERC-4337)
    sponsors user operations only on an ECDSA signature from an OPERATOR_ROLE key (two plain accounts, no ERC-1271
    path, no fixed gas); its live admin can grant a new key and revoke the old one. EntryPoint deposit 0 and no
    calls in 90 days; holds 1.19 USDC, whose open. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing bytecode, storage or call check: validation recovers the signer with ECDSA and requires the operator role, there is no ERC-1271 selector, two plain accounts hold the role, and the live admin can grant and revoke it. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "1daacd5357fd7de474efa5f68c0d377ed327b752a925b5ef083e1c08299cbe58"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "86934ca2e9e991f85f08b254576008de0234eedde60dd6806ca1d300f5f5ba16"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "7f41399480ff2a34ec23071f169f5401bae2e843e977396f12c3f747adeecdcd"
related: []
---

## What happens

This TeaFi paymaster sponsors user operations whose terms a key holding its operator role signs with ECDSA. An operator whose account takes real code stops counting until the admin grants a new key; no vouch can be set in the bundler's validation. Its gas deposit at the EntryPoint is empty.

## Evidence

- [Its bytecode](https://etherscan.io/address/0x8b43a01d58490f94f4fe897d1bead7ee1430da9c#code) recovers the signer with ECDSA and fails validation unless it holds the operator role; it has no ERC-1271 check.
- [Two operator keys](https://etherscan.io/address/0x8b43a01d58490f94f4fe897d1bead7ee1430da9c#readContract), both plain accounts, hold the role; the admin can grant and revoke it.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c) decodes the paymaster data (token, rate, validity, v, r, s), hashes it as EIP-712 with the struct typehash 0x39a28d7a... (returned by selector 0x4c82dcbf) under the domain TeaFiPaymaster, and recovers the signer through OpenZeppelin's tryRecover: a STATICCALL to precompile 1 that forwards all remaining gas (offset 0x2944). At offset 0x24b3 it returns 1 (signature failure) if the recovered address is zero or hasRole(OPERATOR_ROLE, signer) is false (hasRole at 0x12ed reads the AccessControl mapping), then checks operatorUserNonces. OPERATOR_ROLE's admin role is DEFAULT_ADMIN_ROLE; grantRole (0x0a42) and revokeRole (0x168d) check the caller holds the role's admin role, then write the role (AccessControlEnumerable).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: operators already with code: both members of OPERATOR_ROLE have empty code and nonce 0 at the block.
- Ruled out: an admin unable to act: the single DEFAULT_ADMIN_ROLE member is an account with an EIP-7702 delegation and nonce 197.
- Ruled out: copies and replays: the dossier lists no copies, dependents or replays; the July 2025 lead transaction 0x87129ded... (block 22,916,072) recovered operator 0xbf52...b819 and succeeded.
- Covered: the admin 0xdcd8…6b2f replaces the signer by grantRole, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### Questions

- Whose is the USDC this paymaster holds (gas fees collected from users, so the operator's)? No check here shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live admin replaces the signer by a direct call.
