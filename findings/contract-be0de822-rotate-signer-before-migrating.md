---
id: contract-be0de822-rotate-signer-before-migrating
format: 2
title: Voucher mints stop if the minter key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the minter key's account takes real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  code: bytecode
  code_url: https://etherscan.io/address/0xbe0de82207db8d49f841f3c9253fb6233ac2d821#code
  proxy_of: '0x3f055804ac0b707b2dd5560afce4855a06d70011'
  copies: 1
  upgradeable: 'yes'
  admin: '0x29fcff8674dfd54592751b98f7a359f9a5ef27e3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new key and revoke the old one before the minter key's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  fn: name()(string)
  is: King Floki Wearables
  says: the contract's name is King Floki Wearables
  for:
  - what
- id: verify
  bytecode: '0x3f055804ac0b707b2dd5560afce4855a06d70011'
  has: 611bb08361376f565b9050611bbf6101995482612567
  says: the voucher check recovers the signer and then asks hasRole with the role stored in slot 0x199
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  bytecode: '0x3f055804ac0b707b2dd5560afce4855a06d70011'
  has: 5b600091825261012d602090815260408084206001600160a01b0393909316845291905290205460ff169056
  says: hasRole reads the AccessControl member mapping at slot 0x12d
  for:
  - evidence-1
  - what
- id: minterslot
  storage: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  slot: '0x199'
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: the role the voucher check asks for is keccak('MINTER_ROLE')
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x3f055804ac0b707b2dd5560afce4855a06d70011'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - justification
  - what
- id: no1271
  selector: '0x3f055804ac0b707b2dd5560afce4855a06d70011'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271legacy
  bytecode: '0x3f055804ac0b707b2dd5560afce4855a06d70011'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - what
- id: voucherok
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  data: '0x5b3e560e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000750000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ab8fb8222c09e38b888302c6699657e98a03d602000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418ea2d4fea0b930894148e4d3e3cb430b3559b0ca482256bd5bf4bc7f1f41655c0aea017be16336bfdc82f39637447e2c85a559b17c0c969dea811052b493dac61c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the voucher check accepts an earlier redeemed voucher for token 117: its signer holds the minter role at
    the block'
  for:
  - what
- id: voucherbad
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  data: '0x5b3e560e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000750000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ab8fb8222c09e38b888302c6699657e98a03d602000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418ea2d4fea0b930894148e4d3e3cb430b3559b0ca482256bd5bf4bc7f1f41655c0aea017be16336bfdc82f39637447e2c85a559b17c0c969dea811052b493dac61c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature over a changed voucher is refused
  for:
  - notes
- id: reject
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  data: '0xc88c1c90000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000750000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ab8fb8222c09e38b888302c6699657e98a03d602000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418ea2d4fea0b930894148e4d3e3cb430b3559b0ca482256bd5bf4bc7f1f41655c0aea017be16336bfdc82f39637447e2c85a559b17c0c969dea811052b493dac61b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xab8fb8222c09e38b888302c6699657e98a03d602'
  reverts_with: you cannot mint that nft
  says: redeeming a voucher whose signer lacks the minter role reverts with 'you cannot mint that nft'
  for:
  - evidence-1
  - what
- id: isminter
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x583a2f0e614068a89c83b4f018026a9a0c791337'
  is: true
  says: 0x583a…1337 holds the minter role
  for:
  - action
  - evidence-3
- id: grantlog
  logs: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 16642625
  to: 16642625
  min: 1
  has: 583a2f0e614068a89c83b4f018026a9a0c791337
  says: initialisation granted the minter role to 0x583a…1337
  for:
  - notes
- id: eoa
  code: '0x583a2f0e614068a89c83b4f018026a9a0c791337'
  is: empty
  says: the minter key is an account without code today
  for:
  - evidence-3
- id: roleadmin
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role grants and revokes the minter role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: isadmin
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0af6fef0248d666f0bfd73e65485186526411337'
  is: true
  says: 0x0af6…1337 holds the admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admineoa
  code: '0x0af6fef0248d666f0bfd73e65485186526411337'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: adminlive
  nonce: '0x0af6fef0248d666f0bfd73e65485186526411337'
  min: 58
  says: the admin account has sent transactions
  for:
  - notes
- id: grantok
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0af6fef0248d666f0bfd73e65485186526411337'
  is: 0x
  says: grantRole(minter role, 0x…dead) from the admin succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revokeok
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  data: '0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000583a2f0e614068a89c83b4f018026a9a0c791337'
  from: '0x0af6fef0248d666f0bfd73e65485186526411337'
  is: 0x
  says: revokeRole(minter role, 0x583a…1337) from the admin succeeds
  for:
  - action
  - evidence-3
- id: grantother
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x583a2f0e614068a89c83b4f018026a9a0c791337'
  reverts_with: is missing role
  says: 'grantRole from the minter key itself reverts: only the admin role can rotate'
  for:
  - notes
- id: batchtx
  tx: '0x56026643d313581d1b6b574219c17887db5d7b706abc8c9bce544b479ffeb13f'
  to: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  ok: true
  says: a batch of signed vouchers was redeemed at this contract
  for:
  - evidence-2
  - what
- id: redeemlog
  logs: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  topic: '0xb8aede6631f02507d0b17a77449f04194b4a9ec97e660404529f6b5e362b6fe9'
  from: 16643155
  to: 16643155
  min: 1
  has: 8ea2d4fea0b930894148e4d3e3cb430b3559b0ca482256bd5bf4bc7f1f41655c
  says: that block holds the redeem event carrying the voucher's signature
  for:
  - evidence-2
  - what
- id: owner
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  fn: owner()(address)
  is: '0x0af6fef0248d666f0bfd73e65485186526411337'
  says: 0x0af6…1337 is the owner
  for:
  - notes
- id: ownermint
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  data: '0x731133e9000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0af6fef0248d666f0bfd73e65485186526411337'
  is: 0x
  says: the owner can mint directly without a voucher
  for:
  - notes
- id: othermint
  call: '0xbe0de82207db8d49f841f3c9253fb6233ac2d821'
  data: '0x731133e9000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else's direct mint reverts
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-be0de822, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (bytecode only; other minter role holders not established): King Floki
    Wearables voucher mint needs a minter-role ECDSA signature; the admin can grant and revoke the role. LOW ->
    INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the code or the node at the block; the signer check, the fix path and the rating hold."
  claims: "954df61471a2b588bf6bf7a15b7a4e68eaa520af9319472eeb07a1fa543b2e77"
related: []
---

## What happens

King Floki Wearables mints a wearable to a user who brings a voucher signed by a key holding its minter role. If that key's account takes real code, its vouchers stop counting until the admin grants the role to a new key. An EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x3f055804ac0b707b2dd5560afce4855a06d70011#code) mints on a voucher only if the recovered signer holds the minter role, which the admin role grants.
- [A batch of vouchers](https://etherscan.io/tx/0x56026643d313581d1b6b574219c17887db5d7b706abc8c9bce544b479ffeb13f) was redeemed here through that check.
- [The minter key 0x583a…1337](https://etherscan.io/address/0x583a2f0e614068a89c83b4f018026a9a0c791337) is a plain account; the admin 0x0af6…1337 can grant the role to another key.

## Reviewer notes

### Mechanism

Unverified implementation 0x3f05…0011 behind this EIP-1967 proxy, an ERC-1155 with OpenZeppelin AccessControl and Ownable. Redeem (0xc88c1c90) and a batch redeem (0x91715532) take a voucher (token id, a number, account, signature): they require the signature bytes unused ('signature already used'), call the voucher check (also public as 0x5b3e560e), require the token's supply cap not reached, mark the signature used, mint one token to the account and emit an event. The voucher check (offset 0x1ba4) hashes the voucher with EIP-712, recovers it with OpenZeppelin ECDSA (STATICCALL forwarding all gas, offset 0x4cbb; 65-byte signatures only, low s) and returns hasRole(slot 0x199, signer); slot 0x199 holds keccak('MINTER_ROLE'). Redeem reverts 'you cannot mint that nft' when it is false. Initialisation granted the minter role to 0x583a…1337 and the admin role to 0x0af6…1337, which is also owner(). getRoleAdmin(MINTER_ROLE) is the admin role, so 0x0af6…1337 can grant and revoke the minter role directly; an eth_call of both succeeds from it and fails from the minter key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile is preceded by GAS (offset 0x4cba).
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation.
- Ruled out: a rated finding for vouchers already handed out: redeem is not payable and takes nothing from the user, and the admin can already void every outstanding voucher by revoking the role without migrating.
- Ruled out: a direct path: the owner 0x0af6…1337 can mint without a voucher (mint from the owner succeeds, from others reverts 'Ownable: caller is not the owner'); that is the owner's path, not the user's.
- Ruled out: a 64-byte compact form of a redeemed signature is refused with 'ECDSA: invalid signature length'.
- Ruled out: the implementation address itself is not part of this card; the dossier lists no other copies.

### Questions

- Are there holders of the minter role other than 0x583a…1337? The role is not enumerable; RoleGranted logs were read only for the deployment block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
