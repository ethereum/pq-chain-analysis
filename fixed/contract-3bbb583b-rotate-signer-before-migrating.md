---
id: contract-3bbb583b-rotate-signer-before-migrating
format: 2
title: MetaMural Art mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Mints stop once the signing key's account takes real code; the role admin can grant the roles to
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bbb583be78ccc2897eae00d4ebce952e8b442cb'
  code: bytecode
  code_url: https://etherscan.io/address/0x3bbb583be78ccc2897eae00d4ebce952e8b442cb#code
  proxy_of: '0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966'
  copies: 2
  family: e97dec6e92d4ad7648a28e41771e6b38
  upgradeable: 'yes'
  admin: '0xf61d4394417f6e78c437db63e9d164292814097f'
value:
  usd: 103
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the gallery and platform roles to a new key and revoke the old one before moving the signing key to
  real code.
evidence_level: bytecode
checks:
- id: mint
  bytecode: '0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966'
  has: 63c9e3100f
  says: the implementation dispatches the signed mint function (selector 0xc9e3100f)
  for:
  - what
- id: gallery-msg
  bytecode: '0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966'
  has: 7f6d696e743a20496e76616c69642067616c6c657279207369676e61747572652e
  says: 'the mint reverts with ''mint: Invalid gallery signature.'' when the gallery signature fails'
  for:
  - justification
  - what
- id: platform-msg
  bytecode: '0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966'
  has: 7f6d696e743a20496e76616c696420706c6174666f726d207369676e6174757265
  says: 'the mint reverts with ''mint: Invalid platform signature'' when the platform signature fails'
  for:
  - justification
  - what
- id: gallery-role
  bytecode: '0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966'
  has: 7f70bf809e4fd14b22fb779739b94c1a512d80f45a68d4e9dccb3dfee1755f4d84
  says: the gallery signature is checked against role 0x70bf809e
  for:
  - what
- id: platform-role
  bytecode: '0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966'
  has: 7f94858e5561d6a33fcce848f16acfe1514fe5166e32b456aff42d7fb50e8c52ad
  says: the platform signature is checked against role 0x94858e55
  for:
  - what
- id: signer-gallery
  call: '0x3bbb583be78ccc2897eae00d4ebce952e8b442cb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x70bf809e4fd14b22fb779739b94c1a512d80f45a68d4e9dccb3dfee1755f4d84'
  - '0xac0131c957597ea2ba795e08c91e34a57644a213'
  is: true
  says: the key recovered in real mints holds the gallery role
  for:
  - evidence-1
  - justification
  - what
- id: signer-platform
  call: '0x3bbb583be78ccc2897eae00d4ebce952e8b442cb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x94858e5561d6a33fcce848f16acfe1514fe5166e32b456aff42d7fb50e8c52ad'
  - '0xac0131c957597ea2ba795e08c91e34a57644a213'
  is: true
  says: the same key holds the platform role
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0xac0131c957597ea2ba795e08c91e34a57644a213'
  is: empty
  says: the signing key's account has no code yet
  for:
  - what
- id: no-1271
  selector: '0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-2
  - what
- id: mint-tx
  tx: '0xac1ffa61ae416697e9042c0efe78dc81bce83ac2b1f9d543d332e9d11127c27d'
  to: '0x3bbb583be78ccc2897eae00d4ebce952e8b442cb'
  ok: true
  says: a real mint through this address succeeded
  for:
  - evidence-1
- id: grant
  selector: '0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966'
  fn: grantRole(bytes32,address)
  says: roles can be granted
  for:
  - action
- id: admin-gallery
  call: '0x3bbb583be78ccc2897eae00d4ebce952e8b442cb'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x70bf809e4fd14b22fb779739b94c1a512d80f45a68d4e9dccb3dfee1755f4d84'
  is: '0x94858e5561d6a33fcce848f16acfe1514fe5166e32b456aff42d7fb50e8c52ad'
  says: the platform role administers the gallery role
  for:
  - action
- id: admin-platform
  call: '0x3bbb583be78ccc2897eae00d4ebce952e8b442cb'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x94858e5561d6a33fcce848f16acfe1514fe5166e32b456aff42d7fb50e8c52ad'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the platform role
  for:
  - action
- id: admin-holder
  call: '0x3bbb583be78ccc2897eae00d4ebce952e8b442cb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7eebc20bdc5b9203dc6989035f9b984ec6ddc6ad'
  is: true
  says: a live account holds the default admin role and can grant and revoke both signing roles
  for:
  - action
  - justification
- id: name
  call: '0x3bbb583be78ccc2897eae00d4ebce952e8b442cb'
  fn: name()(string)
  is: MetaMural Art
  says: the collection's on-chain name
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3bbb583b-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: should state that minting has been idle since 2022 (last recovery at block 15,366,538),
    as the rules require of a dormant notice'
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetaMural Art mints only with a signature from key 0xac0131, which holds both signing roles;
    the default admin 0x7eeb, a key account, can grant them to a new key. Re-rated from LOW to INFORMATIONAL PQ-17
    (migration notice), a candidate on bytecode evidence. The refuter agreed with every part and asked only that
    the card call minting idle since 2022; declined, as on other rows: no check at the card''s block backs dormancy
    without a wide log read.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks: the mint path checks two ECDSA signatures against roles held by one codeless key, a live default admin can grant and revoke both roles, and there is no ERC-1271 path. Because a live admin can replace the key, this is a PQ-17 migration notice rated INFORMATIONAL with liveness impact; the mint transaction carries the same signature bytes for both checks, so one key signed both."
  claims: "33493e5adb14c1f47285a2948189aedc75cc5194af40cd1f3032cfa6d05b27c1"
related: []
---

## What happens

This NFT contract mints a token only with a gallery signature and a platform signature, each recovered with ECDSA and checked against a role. If the key holding both roles moves its account to real code, minting stops; an EIP-7702 delegation keeps working.

## Evidence

- [Mint transaction](https://etherscan.io/tx/0xac1ffa61ae416697e9042c0efe78dc81bce83ac2b1f9d543d332e9d11127c27d) accepted with both signatures recovered from one key that holds both roles.
- The [implementation's code](https://etherscan.io/address/0xef0ea47ffa3a7ffec8d3a5a65f749dc97b02b966#code) is unverified and has no ERC-1271 check.

## Reviewer notes

### Mechanism

The proxy runs an unverified ERC-721 implementation. mint (selector 0xc9e3100f) builds an EIP-712 digest, recovers the gallery signature with ECDSA (precompile call with all gas, offset 0x2933) and requires that the recovered address holds role 0x70bf809e..., else reverts 'mint: Invalid gallery signature.'; it then does the same for the platform signature against role 0x94858e55..., else 'mint: Invalid platform signature'. Role 0x70bf809e... is administered by 0x94858e55..., which is administered by the default admin role. At the block, 0xac0131c9... holds both signing roles and has no code; 0x7eebc20b..., an account without code, holds the default admin role and can grant and revoke both roles with grantRole/revokeRole.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas for the recovery: the call at offset 0x2933 passes GAS.
- Ruled out: a direct path for the signer: a mint is the buyer's call and needs both signatures; nothing mints without them besides the code paths read.
- Ruled out: a removal for an unset key: the signing key and the default admin are both set at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
