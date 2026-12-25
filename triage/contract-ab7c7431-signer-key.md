---
id: contract-ab7c7431-signer-key
format: 2
title: "Token bridge unlocks tokens on one forgeable ECDSA signer key"
status: candidate
severity: MEDIUM
justification: "One forged key unlocks the bridge's tokens; the owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xab7c74316d3f832eb1d7113a22c352959e95705d#code
  proxy_of: "0x91f9f146519547804d63593ddb09bfb2d18ad652"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b"
value:
  usd: 411
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on unlocks."
evidence_level: bytecode
checks:
- id: "unlock"
  bytecode: "0x91f9f146519547804d63593ddb09bfb2d18ad652"
  has: "63d66a8032"
  says: "the code dispatches the signed unlock function 0xd66a8032"
  for:
  - what
  - evidence-1
- id: "recover"
  bytecode: "0x91f9f146519547804d63593ddb09bfb2d18ad652"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "signer-check"
  bytecode: "0x91f9f146519547804d63593ddb09bfb2d18ad652"
  has: "610bbe7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70826109df565b610bdb57604051638baa579f"
  says: "the recovered address must hold SIGNER_ROLE, else the call reverts with InvalidSignature"
  for:
  - what
  - evidence-1
  - justification
- id: "no-1271"
  bytecode: "0x91f9f146519547804d63593ddb09bfb2d18ad652"
  has: "1626ba7e"
  absent: true
  says: "the code never asks a signer contract through ERC-1271"
  for:
  - notes
- id: "signer"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x1c64431a8b310791ff1f1dc8bd4a3b62fdfc4323"]
  is: true
  says: "the key granted at deployment still holds the signer role"
  for:
  - what
  - evidence-2
- id: "granted"
  logs: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 25450585
  to: 25450585
  topics: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  count: 1
  has: "1c64431a8b310791ff1f1dc8bd4a3b62fdfc4323"
  says: "at deployment one RoleGranted for the signer role went to 0x1c64431a"
  for:
  - evidence-2
- id: "role-admin"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the signer role is administered by DEFAULT_ADMIN_ROLE"
  for:
  - notes
- id: "owner-admin"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b"]
  is: true
  says: "the owner holds DEFAULT_ADMIN_ROLE"
  for:
  - evidence-3
- id: "grant"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  data: "0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b"
  is: "0x"
  says: "the owner can grant the signer role to a new key"
  for:
  - evidence-3
- id: "revoke"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  data: "0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f700000000000000000000000001c64431a8b310791ff1f1dc8bd4a3b62fdfc4323"
  from: "0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b"
  is: "0x"
  says: "the owner can revoke the signer role from the current key"
  for:
  - evidence-3
- id: "grant-other"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  data: "0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "an account without the admin role cannot grant the signer role"
  for:
  - notes
- id: "withdraw"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  data: "0x84e47e7a000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x98da06737f72206fd1c8171240d400a9f55ab55d"
  is: "0x"
  says: "the withdrawer moves USDT out without a signature"
  for:
  - notes
- id: "not-paused"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "up-ok"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  data: "0x4f1ef28600000000000000000000000091f9f146519547804d63593ddb09bfb2d18ad65200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b"
  is: "0x"
  says: "the owner, one account can upgrade the contract at the block"
  for:
  - justification
  - action
- id: "up-other"
  call: "0xab7c74316d3f832eb1d7113a22c352959e95705d"
  data: "0x4f1ef28600000000000000000000000091f9f146519547804d63593ddb09bfb2d18ad65200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-ab7c7431-rotate-signer-before-migrating
---

## What happens

This bridge holds tokens and unlocks them when a key with its signer role signs with ECDSA. A quantum attacker who derives that key can sign unlocks of all the tokens to any address.

## Evidence

- [The unlock function](https://etherscan.io/address/0x91f9f146519547804d63593ddb09bfb2d18ad652#code) recovers the signature with ecrecover and requires the signer role.
- The [signer](https://etherscan.io/address/0x1c64431a8b310791ff1f1dc8bd4a3b62fdfc4323) named at deployment still holds the role.
- The [owner](https://etherscan.io/address/0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b) can give the role to another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

Unverified implementation 0x91f9f146. 0xd66a8032 checks the recipient's nonce, builds an EIP-712 hash, recovers the signer with ECDSA, requires hasRole(SIGNER_ROLE) and transfers the token. A withdrawer role can also move tokens without a signature. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x91f9f146519547804d63593ddb09bfb2d18ad652
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b
- Sourcify for 0xab7c74316d3f832eb1d7113a22c352959e95705d: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x91f9f146519547804d63593ddb09bfb2d18ad652: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $411
- Ruled out: a pause in force: paused() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: upgradeable settled (the owner's upgradeToAndCall passes at the block, another account's reverts); whose is open.

### Questions

- Whose are the tokens it holds: deposits users locked for another chain, or the operator's float, which its withdrawer role moves without a signature? whose stays empty until a lock transaction or the code shows it.
