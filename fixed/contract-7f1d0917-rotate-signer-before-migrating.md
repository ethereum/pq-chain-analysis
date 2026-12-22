---
id: contract-7f1d0917-rotate-signer-before-migrating
format: 2
title: Vault's signed releases stop if its release signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's holder moves its account to real code; the admin can set a new one first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7f1d091787a7a88f668a18df9c0e648d3fa99148"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7f1d091787a7a88f668a18df9c0e648d3fa99148#code
  proxy_of: "0xef5453f4c2d9c00d65d470663c6c8562ea030849"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new releaseSigner with its setter before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x7f1d091787a7a88f668a18df9c0e648d3fa99148'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ef5453f4c2d9c00d65d470663c6c8562ea030849'
  says: the EIP-1967 slot names the logic 0xef5453f4
  for:
  - what
- id: signer
  call: '0x7f1d091787a7a88f668a18df9c0e648d3fa99148'
  fn: releaseSigner()(address)
  is: '0x71b363cfb592f40b5f5b20f456ddf04ff7eaea78'
  says: the contract stores one releaseSigner, 0x71b3...ea78
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x71b363cfb592f40b5f5b20f456ddf04ff7eaea78'
  is: empty
  says: that key's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0xef5453f4c2d9c00d65d470663c6c8562ea030849'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: typehash-in-code
  bytecode: '0xef5453f4c2d9c00d65d470663c6c8562ea030849'
  has: 3a8ac3c245f95c0409a138e58eed9b6c102667e80c25978eaa365f775258c1c0
  says: RELEASE_TYPEHASH (read back by its getter) is hashed in the signed release path
  for:
  - what
  - evidence-1
  - evidence-2
- id: release-arm
  bytecode: '0xef5453f4c2d9c00d65d470663c6c8562ea030849'
  has: 6399afb00914
  says: selector 0x99afb009, the signed release entry, is dispatched in the logic
  for:
  - what
  - evidence-1
- id: transfer-out
  bytecode: '0xef5453f4c2d9c00d65d470663c6c8562ea030849'
  has: 63a9059cbb90
  says: the release path pays out through the contract's shared transfer call
  for:
  - what
  - evidence-1
  - evidence-2
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L6629
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: set-who
  call: '0x7f1d091787a7a88f668a18df9c0e648d3fa99148'
  data: '0x503e16e3000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xcddc6313892bc501deb5771027537ecf0f718e88'
  is: 0x
  says: the admin (a timelock) can replace the key with 0x503e16e3
  for:
  - justification
  - action
  - evidence-2
- id: set-other
  call: '0x7f1d091787a7a88f668a18df9c0e648d3fa99148'
  data: '0x503e16e3000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0xe2517d3f'
  says: anyone else is refused
  for:
  - action
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads at the block settle it: releaseSigner has no code, typehash, release arm and transfer helper are in the logic, the timelock's setter succeeds and others revert."
  claims: "c241b02aed35fc6288241455bcb40b4743450179b57b2d04be460ac221d29cc7"
related: []
---

## What happens

This vault (with RELEASE_TYPEHASH, a cold Safe and daily limits) trusts one stored releaseSigner key, recovered with ECDSA. If that key's account takes real code, the calls it signs stop until the admin sets another key. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0xef5453f4c2d9c00d65d470663c6c8562ea030849#code) compares an ecrecover result with the stored releaseSigner 0x71b3...ea78, with no ERC-1271 path.
- The signed [release](https://etherscan.io/address/0xef5453f4c2d9c00d65d470663c6c8562ea030849#code) hashes RELEASE_TYPEHASH with its arguments and pays tokens out; a wrong signer is refused.
- The admin (a timelock) 0xcddc...8e88 can replace the key on the [contract](https://etherscan.io/address/0x7f1d091787a7a88f668a18df9c0e648d3fa99148#code); others are refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xef5453f4. The bytecode sweep of #524 found an ecrecover result compared with a stored address; the stored key is releaseSigner (0x71b3...ea78, storage slot 0). The signed entry is selector 0x99afb009(uint64 deposit nonce, address token). It requires the deposit's queued flag, marks the nonce processed in a mapping, then hashes keccak256(abi.encode(RELEASE_TYPEHASH 0x3a8ac3c2...58c1c0, the release's arguments, chainid, address(this))), wraps the digest with the personal-sign prefix and recovers with real ecrecover (helper at 0x2e3e). The recovered address must equal releaseSigner (slot 0, what releaseSigner() returns); otherwise the call reverts with error 0x5cd5d233. On success the release decrements the token's locked balance and pays tokens out of the vault through its shared transfer helper, subject to the daily-release accounting. The key setter is 0x503e16e3, gated by a role; the admin timelock can call it. The logic has no isValidSignature call. No signed release was found among live calls (the proxy's recent activity is a UUPS upgrade through 0x4f1ef286). Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 176 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xef5453f4c2d9c00d65d470663c6c8562ea030849
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x7f1d091787a7a88f668a18df9c0e648d3fa99148: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xef5453f4c2d9c00d65d470663c6c8562ea030849: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; releaseSigner 0x71b3...ea78 has no code.
- RELEASE_TYPEHASH() read on the proxy at block 26,590,000: 0x3a8ac3c245f95c0409a138e58eed9b6c102667e80c25978eaa365f775258c1c0, and the same constant appears in the runtime bytecode twice (the getter and the release body).
- Disassembly of the runtime bytecode: the dispatcher sends selector 0x99afb009 to the release body at 0x1955, which sets the processed flag, hashes the typehash digest, wraps it with the personal-sign prefix, recovers (real ecrecover staticcall), compares with SLOAD(0), reverts 0x5cd5d233 on mismatch, then transfers out through the 0xa9059cbb helper.
- releaseSigner() getter disassembly: returns SLOAD(0) masked to 20 bytes.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 187).
- 2026-12-10: read the release path from bytecode; confirmed by parithosh:01a25b36-9d47 (Zhipu (GLM)).
