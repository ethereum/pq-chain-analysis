---
id: contract-ab7c7431-rotate-signer-before-migrating
format: 2
title: Bridge must replace its unlock signer before that key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Unlocks stop only if the signer key moves to real code; the owner can give the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  code: bytecode
  code_url: https://etherscan.io/address/0xab7c74316d3f832eb1d7113a22c352959e95705d#code
  proxy_of: '0x91f9f146519547804d63593ddb09bfb2d18ad652'
  copies: 1
  upgradeable: 'yes'
  admin: '0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b'
value:
  usd: 411
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the current signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: unlock
  bytecode: '0x91f9f146519547804d63593ddb09bfb2d18ad652'
  has: 63d66a8032
  says: the code dispatches the signed unlock function 0xd66a8032
  for:
  - what
- id: recover
  bytecode: '0x91f9f146519547804d63593ddb09bfb2d18ad652'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-check
  bytecode: '0x91f9f146519547804d63593ddb09bfb2d18ad652'
  has: 610bbe7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70826109df565b610bdb57604051638baa579f
  says: the recovered address must hold SIGNER_ROLE, else the call reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x91f9f146519547804d63593ddb09bfb2d18ad652'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - what
- id: signer
  call: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x1c64431a8b310791ff1f1dc8bd4a3b62fdfc4323'
  is: true
  says: the key granted at deployment still holds the signer role
  for:
  - evidence-2
  - what
- id: granted
  logs: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25450585
  to: 25450585
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  count: 1
  has: 1c64431a8b310791ff1f1dc8bd4a3b62fdfc4323
  says: at deployment one RoleGranted for the signer role went to 0x1c64431a
  for:
  - evidence-2
- id: deploy-tx
  tx: '0xb659ea72f0356572c5103e0e2f925032fa46f02b12745b8c58728ef1b0099365'
  ok: true
  says: the deployment transaction that granted the roles succeeded
  for:
  - evidence-2
- id: role-admin
  call: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: owner-admin
  call: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b'
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  call: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b'
  is: 0x
  says: the owner can grant the signer role to a new key
  for:
  - action
  - justification
  - what
- id: revoke
  call: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f700000000000000000000000001c64431a8b310791ff1f1dc8bd4a3b62fdfc4323'
  from: '0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b'
  is: 0x
  says: the owner can revoke the signer role from the current key
  for:
  - action
  - justification
  - what
- id: grant-other
  call: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: an account without the admin role cannot grant the signer role
  for:
  - notes
- id: signer-eoa
  code: '0x1c64431a8b310791ff1f1dc8bd4a3b62fdfc4323'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: withdraw
  call: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  data: '0x84e47e7a000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x98da06737f72206fd1c8171240d400a9f55ab55d'
  is: 0x
  says: the withdrawer moves USDT out without a signature
  for:
  - notes
- id: not-paused
  call: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ab7c7431, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bridge proxy: unlocks need a signature recovering a key with the signer role; the
    owner can grant the role to a new key first; a withdrawer role moves tokens without a signature. PQ-17, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0xd66a8032 requires the ECDSA-recovered signer to hold SIGNER_ROLE (0x0b95-0x0bc2, else 0x8baa579f), then calls safeTransfer at 0x1678; no 1626ba7e; owner holds DEFAULT_ADMIN_ROLE, grant/revoke pass"
  claims: "bb4172b6ab541a28e2d4f8db4cbedf562d3413324e4734a9b18217ef32ee3d2d"
related: []
---

## What happens

This token bridge releases locked tokens when a key with its signer role signs the unlock, checked with ECDSA only. If that key's account moves to real code, unlocks stop; an EIP-7702 delegation keeps working. The owner can give the role to a new key.

## Evidence

- The [deployed code](https://etherscan.io/address/0x91f9f146519547804d63593ddb09bfb2d18ad652#code) recovers the unlock signer with ECDSA and reverts unless it holds the signer role.
- [At deployment](https://etherscan.io/tx/0xb659ea72f0356572c5103e0e2f925032fa46f02b12745b8c58728ef1b0099365) the owner gave the signer role to one key; the owner still holds the admin role over it.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x91f9f146 (unverified). Function 0xd66a8032(address,address,uint256,uint256,uint256,bytes) checks the recipient's nonce, builds an EIP-712 hash (domain EthereumERC20Bridge, version 1), recovers the signer with OpenZeppelin ECDSA (STATICCALL to 0x01 with all remaining gas, at 0x1c5e), then calls hasRole(SIGNER_ROLE, recovered) (0x0b95-0x0bc2) and reverts with InvalidSignature (0x8baa579f) when it fails; otherwise it bumps the nonce, transfers the token and logs an event. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE, held by the owner EOA 0xee43…208b (nonce 15), so grantRole and revokeRole from the owner succeed at the block. Under EIP-8151 a signer whose account has real code recovers to nothing and every unlock reverts until the owner grants the role to another key. A separate function 0x84e47e7a(token,to,amount), gated by WITHDRAWER_ROLE (held by EOA 0x98da…b55d), moves tokens without a signature, so the tokens are not locked by this. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation's code contains no 0x1626ba7e selector, and its only other STATICCALL is proxiableUUID in the upgrade path.
- Ruled out: a fixed gas amount: the recovery passes GAS (all remaining gas) to the precompile, so nothing breaks at activation with nobody migrating.
- Ruled out: an unused address: the proxy is initialized (owner set, roles granted at deployment) and holds 411.145 USDT, a supported token.
- Ruled out: a rated finding for signed unlocks a user already holds: the owner can already void them without migrating by revoking the signer role (revoke check), and the withdrawer can move the tokens without a signature, so migrating adds nothing the operators cannot already do; this stays a notice.
- Ruled out: a key already with code: the signer 0x1c64431a8b310791ff1f1dc8bd4a3b62fdfc4323 has no code at the block (nonce 0; it signs off chain).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
