---
id: contract-ab7c7431-signer-key
format: 2
title: "Token bridge unlocks tokens on one forgeable ECDSA signer key"
status: confirmed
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
  whose: users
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
- id: lock
  tx: '0xcefb025ab9c02356265799cd724034aab467b4dc062ae8ac18580bfb73566745'
  to: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  ok: true
  says: a lock (0x3b2cbe34) of 100 USDT for another chain
  for:
  - notes
  - whose
- id: locks
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - null
  - '0x000000000000000000000000ab7c74316d3f832eb1d7113a22c352959e95705d'
  from: 25452957
  to: 25452957
  count: 1
  says: the lock moved USDT from its sender into the bridge
  for:
  - whose
- id: unlock-tx
  tx: '0x8bd20fff104df923e883e5c9e3149c20f8bde174ee31ba44adbe53db8958d23d'
  to: '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  ok: true
  says: the last unlock on a signature (0xd66a8032), sent by the owner account
  for:
  - notes
- id: owner-funds
  tx: '0x3e6a05a50ac30677bfc734bf6cca5fa37acaa68d165afd83c2f584e54b1c9adb'
  to: '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  ok: true
  says: the bridge owner sent 0.08 ETH to the first depositor 165 blocks before its first lock
  for:
  - notes
  - whose
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab7c74316d3f832eb1d7113a22c352959e95705d'
  is: 411145000
  says: the bridge holds 411.145 USDT at the block
  for:
  - notes
  - whose
- id: fund-2
  tx: '0x54084a3f01de67eabd562e8411d81d328d73c391873881c4e3b8eedf64b901b4'
  to: '0x7b3eb11268fb966e0e1ee39ba9c203ffbacbee49'
  ok: true
  says: 0x45764a01 sent 0.04 ETH to the second depositor
  for:
  - notes
  - whose
- id: fund-3
  tx: '0x0cd78292877526aded49603e44600152e4830e2ca4f8c95d498b53addbf32fad'
  to: '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  ok: true
  says: the third depositor sent 1e-05 ETH to 0x45764a01 on 2026-03-27
  for:
  - notes
  - whose
- id: fund-4
  tx: '0xbdf17aec84b3399715146293daed4fea53918167476e6d68fe24aafdf6761214'
  to: '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  ok: true
  says: the fourth depositor sent 0.00197 ETH to 0x45764a01 on 2026-12-19
  for:
  - notes
  - whose
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aee0-fc99-72dd-98e2-380e96267349, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks hold: 411.145 USDT comes from four accounts' locks, the unlock needs the ECDSA signer role, and the owner's upgrade is the only change; the ETH funding link is not ownership."
  claims: "204e7bde078b044fb8c453dd809cccaeaa936bf6a8c863dafa663bbd24b88543"
related:
- contract-ab7c7431-rotate-signer-before-migrating
---

## What happens

This bridge holds users' tokens locked for another chain and unlocks them when a key with its signer role signs with ECDSA. A quantum attacker who derives that key can sign unlocks of all the tokens to any address.

## Evidence

- [The unlock function](https://etherscan.io/address/0x91f9f146519547804d63593ddb09bfb2d18ad652#code) recovers the signature with ecrecover and requires the signer role.
- The [signer](https://etherscan.io/address/0x1c64431a8b310791ff1f1dc8bd4a3b62fdfc4323) named at deployment still holds the role.
- The [owner](https://etherscan.io/address/0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b) can give the role to another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

Unverified implementation 0x91f9f146. 0xd66a8032 checks the recipient's nonce, builds an EIP-712 hash, recovers the signer with ECDSA, requires hasRole(SIGNER_ROLE) and transfers the token. A withdrawer role can also move tokens without a signature. All 411.145 USDT held at the block came from four accounts' locks (432.01 USDT total) minus six payouts (20.865 USDT): 0x45764a01 locked 35, 0x7b3eb112 locked 385, 0xf6b6e234 locked 7.01 and 0xacfdd116 locked 5. The bridge owner 0xee4330ac sent 0x45764a01 0.08 ETH 165 blocks before its first lock, and 0x45764a01 later sent 0x7b3eb112 0.04 ETH; both other depositors also sent ETH to 0x45764a01 (2026-03-27 and 2026-12-19). That is a funding link, not proof that these are the operator's own accounts: each is a deposit its owner can have unlocked, so whose is users. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x91f9f146519547804d63593ddb09bfb2d18ad652
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xee4330acf1eb4f0f237f7c5913d9fb5d3ae9208b
- Sourcify for 0xab7c74316d3f832eb1d7113a22c352959e95705d: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x91f9f146519547804d63593ddb09bfb2d18ad652: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $411
- Ruled out: a pause in force: paused() is false.
- USDT flows from block 25,450,585 to 26,700,000 (Transfer logs): four accounts locked 432.01 USDT (0x45764a01 35, 0xf6b6e234 7.01, 0x7b3eb112 385, 0xacfdd116 5), six payouts took out 20.865 USDT, and 411.145 USDT stays at the block (usdt-held).
- The funding link: the bridge owner sent 0x45764a01 0.08 ETH at block 25,451,132, 165 blocks before its first lock; 0x45764a01 sent 0x7b3eb112 0.04 ETH; 0xf6b6e234 sent 0x45764a01 ETH on 2026-03-27 and 0xacfdd116 on 2026-12-19 (owner-funds, fund-2, fund-3, fund-4). It is not proof of ownership.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: upgradeable settled (the owner's upgradeToAndCall passes at the block, another account's reverts); whose is open.
- 2026-12-25: question answered: all 411.145 USDT comes from four accounts' locks, each a deposit its owner can have unlocked; the owner's ETH funding of 0x45764a01 is a funding link, not proof of ownership, so whose is users; MEDIUM kept (step 3: the owner's upgrade).
