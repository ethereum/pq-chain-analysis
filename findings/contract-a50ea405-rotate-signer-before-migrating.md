---
id: contract-a50ea405-rotate-signer-before-migrating
format: 2
title: The gateway's signer key stops working once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signer key stops counting once its account takes real code; the admin can replace it, so this
  is a notice.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  code: bytecode
  code_url: https://etherscan.io/address/0xa50ea405a1cd1296ab545279ec17181694dd9468#code
  proxy_of: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1b48de3be7d0c8d52d49d025068de086dcfb6d8b'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Rotate the signer key with setSigner or grantRole before that account takes real code.
evidence_level: bytecode
checks:
- id: proxy-impl
  storage: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  says: the proxy delegates to implementation 0x17b58c50ae2371e1aa7b91552e681666792c456a
  for:
  - evidence-1
- id: version
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  fn: version()(string)
  is: YieldGateway v1.3
  says: the proxy reports the version YieldGateway v1.3
  for:
  - evidence-1
- id: token
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  fn: token_()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the gateway's token is USDT
  for:
  - what
  - whose
- id: token-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  is: 1007917
  says: the gateway holds USDT at the block
  for:
  - what
  - whose
- id: vault
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  fn: vault_()(address)
  is: '0x546329A16DcEdC46e93F7b03A65F49A84700bca1'
  says: the gateway's vault is set at the block
  for:
  - notes
- id: signer-role
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: the signer role's id
  for:
  - evidence-2
  - what
- id: signer-has-role
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x922984306d7a0eb542d5028a75ef17ac9ae3b040'
  is: true
  says: the signer account 0x9229 holds the signer role at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x922984306d7a0eb542d5028a75ef17ac9ae3b040'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x922984306d7a0eb542d5028a75ef17ac9ae3b040'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-2
- id: admin-has-role
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd2dc3a9e75525df7600b067ad510d357e18ded06'
  is: true
  says: the admin account 0xd2dc holds the default admin role at the block
  for:
  - action
  - evidence-3
  - what
- id: admin-nonce
  nonce: '0xd2dc3a9e75525df7600b067ad510d357e18ded06'
  is: 7
  says: the admin account has sent transactions (live)
  for:
  - action
  - evidence-3
- id: role-admin
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-sets-signer
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xd2dc3a9e75525df7600b067ad510d357e18ded06'
  is: 0x
  says: the admin can call setSigner directly to grant the signer role to another account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-gate
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0xe2517d3f'
  says: setSigner rejects a caller without the admin role
  for:
  - action
  - what
- id: admin-revokes
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000922984306d7a0eb542d5028a75ef17ac9ae3b040'
  from: '0xd2dc3a9e75525df7600b067ad510d357e18ded06'
  is: 0x
  says: the admin can revoke the signer role from the signer directly
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-request
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  data: '0x915c0554000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xd2dc3a9e75525df7600b067ad510d357e18ded06'
  reverts_with: 'YG-13: not unstaking'
  says: the admin passes the role check of the admin-only vault redeem request 0x915c0554
  for:
  - notes
- id: admin-redeem
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  data: '0xfe19984b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd2dc3a9e75525df7600b067ad510d357e18ded06'
  reverts_with: 'YG-16: no redeem'
  says: the admin passes the role check of the admin-only redeem 0xfe19984b
  for:
  - notes
- id: admin-path-gate
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  data: '0xfe19984b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0xe2517d3f'
  says: the admin-only redeem rejects a caller without the admin role
  for:
  - notes
- id: zero-no-role
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address does not hold the signer role
  for:
  - justification
  - what
- id: sig-check
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  data: '0x364cdf06000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004142cd453c6645338b84d34f135e1e332eee585b95d78dc7ed46d264264bb6038f080692e9bb89393792ddc40047d589739ca9e44a4eb51abcbff9f4425734f1431c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'YG-21: invalid signature'
  says: 'a valid ECDSA signature from an account without the signer role is rejected by 0x364cdf06 with YG-21: invalid
    signature'
  for:
  - evidence-1
  - justification
  - what
- id: sig-check-9aae
  call: '0xa50ea405a1cd1296ab545279ec17181694dd9468'
  data: '0x9aae1c01000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000418371c251125f11a7af295f3fdc63dfed58a3c21e4c18c9912d4198497d37305c50b9ddadfde04a8c9084a54275d7e0220c24dbeee7a25c7fdab274c093f4399c1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'YG-21: invalid signature'
  says: 'a valid ECDSA signature from an account without the signer role is rejected by 0x9aae1c01 with YG-21: invalid
    signature'
  for:
  - what
- id: signed-selector
  bytecode: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  has: 364cdf06
  says: the implementation code contains the signed function 0x364cdf06
  for:
  - evidence-1
  - what
- id: request-selector
  bytecode: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  has: 9aae1c01
  says: the implementation code contains the signed function 0x9aae1c01
  for:
  - evidence-1
  - what
- id: claim-selector
  bytecode: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  has: 0b3c1663
  says: the implementation code contains the signed function 0x0b3c1663
  for:
  - evidence-1
- id: sig-revert
  bytecode: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  has: 59472d32313a20696e76616c6964207369676e6174757265
  says: 'the code contains the invalid-signature revert text YG-21: invalid signature'
  for:
  - evidence-1
  - what
- id: signer-const
  bytecode: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  has: e2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70
  says: the code contains the signer role constant used by the signature check
  for:
  - what
- id: no-1271
  bytecode: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector; a signer with code is not asked another way
  for:
  - notes
- id: stake-selector
  bytecode: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  has: 7b0472f0
  says: the code contains the stake function 0x7b0472f0
  for:
  - whose
- id: unstake-selector
  bytecode: '0x17b58c50ae2371e1aa7b91552e681666792c456a'
  has: 5db90d77
  says: the code contains the unstake function 0x5db90d77
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a50ea405, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended text (no unfixed): YieldGateway
    proxy recovers an ECDSA signer with all gas and requires SIGNER_ROLE, with no ERC-1271 branch; the signer has
    no code and the admin EOA can call setSigner, grantRole and revokeRole directly, so the key can be rotated.
    Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the proxy implementation recovers an ECDSA signer with all gas and requires SIGNER_ROLE, with no ERC-1271 branch; the signer account has no code and the admin account holds DEFAULT_ADMIN_ROLE and can call setSigner, grantRole and revokeRole directly, so the key can be rotated; users lose nothing and the amended text covers it, so no unfixed field; no other card covers this contract."
  claims: "4a9408b7b2c0c08d0007f6ff747dc4dcf9e89b0fe6648c96b4f5a8e622d87e0c"
related: []
---

## What happens

The gateway accepts a signature from an account holding its signer role to authorise payouts of users' tokens. If the signer account takes real code, ecrecover returns nothing for it and those calls revert; an EIP-7702 delegation still works. The admin role holder can replace the signer directly.

## Evidence

- The [contract code](https://etherscan.io/address/0xa50ea405a1cd1296ab545279ec17181694dd9468#code) is a proxy to an implementation whose signed functions recover an ECDSA signer and revert with YG-21: invalid signature for a non-signer.
- The [signer account](https://etherscan.io/address/0x922984306d7a0eb542d5028a75ef17ac9ae3b040) holds the signer role at the block and has no code.
- The [admin account](https://etherscan.io/address/0xd2dc3a9e75525df7600b067ad510d357e18ded06) holds the admin role and can call setSigner, grantRole and revokeRole directly.

## Reviewer notes

### Mechanism

The proxy delegates to implementation 0x17b58c50ae2371e1aa7b91552e681666792c456a. Its code has three signed functions: 0x364cdf06(user, amount, deadline, sig), 0x9aae1c01(user, deadline, sig) and 0x0b3c1663(id, to, deadline, sig). Each checks its deadline, increments a per-key nonce (storage slot 4 keyed by the user, or slot 7 keyed by the id), builds abi.encode(args, nonce), and recovers an ECDSA signer over toEthSignedMessageHash(abi.encode(chainid, address(this), message)); the recovered address must satisfy hasRole(SIGNER_ROLE, recovered), else the call reverts "YG-21: invalid signature". 0x364cdf06 then calls internal redeem 0x16d5, which pulls the token from the vault and credits slot 5[user]; 0x9aae1c01 calls 0x1b09 to request the vault redeem; 0x0b3c1663 transfers slot 6[id] to `to`. SIGNER_ROLE is held at the block by EOA 0x922984306d7a0eb542d5028a75ef17ac9ae3b040 (nonce 0, no code); DEFAULT_ADMIN_ROLE by EOA 0xd2dc3a9e75525df7600b067ad510d357e18ded06 (nonce 7), which can call setSigner, grantRole and revokeRole directly (onlyRole(DEFAULT_ADMIN_ROLE); getRoleAdmin(SIGNER_ROLE) is DEFAULT_ADMIN_ROLE). The ecrecover STATICCALL at 0x244f forwards all remaining gas (GAS before STATICCALL); no fixed gas amount and no ERC-1271 branch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no 0x1626ba7e selector and the only recovery is ECDSA.recover through ecrecover (check no-1271).
- Ruled out: Not the bare implementation: this address is the proxy, initialized with token and vault set (slots 1 and 0); the implementation's own slots 0 and 1 are zero (checks token, vault, proxy-impl).
- Ruled out: Not a fixed gas amount (PQ-14): the precompile call forwards all remaining gas (GAS before STATICCALL at 0x244e-0x244f), so no sender's gas limit or constant fails on activation day.
- Ruled out: Not re-checked later (PQ-15): each signed function recovers the signer in the same call that uses the signature; no earlier party relies on it.
- Ruled out: The signer and admin keys are EOAs at the block (signer nonce 0 and no code; admin nonce 7) and the admin can replace the signer directly (checks signer-code, signer-nonce, admin-nonce, admin-sets-signer, admin-revokes, setter-gate).
- Ruled out: The admin also has direct role-gated equivalents for the signed actions (0x915c0554 request redeem and 0xfe19984b redeem; checks admin-request, admin-redeem, admin-path-gate); the user's own unstake 0x5db90d77 pays only the slot-5 amount credited by the internal redeem 0x16d5.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
