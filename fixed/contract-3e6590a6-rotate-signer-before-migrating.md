---
id: contract-3e6590a6-rotate-signer-before-migrating
format: 2
title: Metalents mint signer key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting works until the signer's account takes real code; the owner can replace the key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  code: bytecode
  code_url: https://etherscan.io/address/0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc#code
  proxy_of: '0x31558fa2c181bd2aced111b04287f1e99b871817'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb4724b2c0365b16d9a348e745c13c73b9d9003eb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the current signer key's account moves to real code.
evidence_level: executed
checks:
- id: signer
  call: '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  fn: signer()(address)
  is: '0xf688aec3f628fb0293ed427e280e3fadecd665d3'
  says: the stored mint signer
  for:
  - what
- id: slot
  storage: '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  slot: '0xca'
  is: '0xf688aec3f628fb0293ed427e280e3fadecd665d3'
  says: the signer sits in storage slot 0xca
  for:
  - what
- id: signer-code
  code: '0xf688aec3f628fb0293ed427e280e3fadecd665d3'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: mint-ok
  call: '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  data: '0x2fdacd9b000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000001b69b4bacd05f15000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000041ea5d77b48b9a0452fed9c58c7fbeb3d013a490c32b962236b17db07f8ff1562979ef6df62964b5faa05989faf5758dd917e5764e23b947b28272418fc9b127b91c00000000000000000000000000000000000000000000000000000000000000'
  is: ''
  override:
    '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000ca': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with slot 0xca set to a test key, mint succeeds with that key's signature over (to, id, deadline)
  for:
  - evidence-1
  - justification
  - what
- id: mint-bad
  call: '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  data: '0x2fdacd9b000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000001b69b4bacd05f15000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000041ea5d77b48b9a0452fed9c58c7fbeb3d013a490c32b962236b17db07f8ff1562979ef6df62964b5faa05989faf5758dd917e5764e23b947b28272418fc9b127b91c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID SIGNER
  says: the same signed mint reverts with INVALID SIGNER against the stored signer
  for:
  - evidence-1
  - what
- id: no1271
  call: '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  data: '0x2fdacd9b000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000001b69b4bacd05f15000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000041ea5d77b48b9a0452fed9c58c7fbeb3d013a490c32b962236b17db07f8ff1562979ef6df62964b5faa05989faf5758dd917e5764e23b947b28272418fc9b127b91c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID SIGNER
  override:
    '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000ca': '0x0000000000000000000000005555555555555555555555555555555555555555'
    '0x5555555555555555555555555555555555555555':
      code: '0x631626ba7e60e01b60005260206000f3'
  says: a signer contract that answers the ERC-1271 magic value to any call is still refused
  for:
  - evidence-1
  - what
- id: setsigner-owner
  call: '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  data: '0x6c19e7830000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  is: ''
  says: the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-other
  call: '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  data: '0x6c19e7830000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else calling setSigner is refused
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  fn: owner()(address)
  is: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  says: the contract's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  min: 687
  says: the owner is an active key with at least 687 transactions
  for:
  - action
  - evidence-2
  - what
- id: admin
  call: '0xb4724b2c0365b16d9a348e745c13c73b9d9003eb'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc'
  is: '0xb4724b2c0365b16d9a348e745c13c73b9d9003eb'
  says: the ProxyAdmin is the proxy's admin
  for:
  - evidence-2
- id: admin-owner
  call: '0xb4724b2c0365b16d9a348e745c13c73b9d9003eb'
  fn: owner()(address)
  is: '0xc6a34b2bf59baf984884a0cf4c84ed1541e710d7'
  says: the same owner controls upgrades through the ProxyAdmin
  for:
  - evidence-2
- id: nomint
  selector: '0x31558fa2c181bd2aced111b04287f1e99b871817'
  fn: mint(address,uint256)
  absent: true
  says: no unsigned mint function
  for:
  - notes
- id: nosafemint
  selector: '0x31558fa2c181bd2aced111b04287f1e99b871817'
  fn: safeMint(address,uint256)
  absent: true
  says: no unsigned safeMint function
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
- who: r-3e6590a6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Metalents EIP-1967 proxy (added for implementation 0x31558fa2, unverified): mint needs an ECDSA
    signature from the key in slot 0xca (no ERC-1271 path; no unsigned mint among its 21 selectors); the live owner
    replaces it with setSigner and owns the ProxyAdmin. Live. Re-rated LOW to INFORMATIONAL (migration notice).
    The refuter agreed with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and override calls back each claim: mint ECDSA vs slot 0xca, no 1271, owner-only setSigner, owner owns ProxyAdmin. PQ-17 INFORMATIONAL fits."
  claims: "90bb941692dc0fe95bd8970431f8ced9280135fdf98b5d8dac2e16160fa8be39"
related: []
---

## What happens

This NFT contract mints a token only when the stored signer key signs the recipient, token id and deadline. If that key's account takes real code, minting stops; an EIP-7702 delegation keeps working, and the owner can set a new signer.

## Evidence

- [mint](https://etherscan.io/address/0x31558fa2c181bd2aced111b04287f1e99b871817#code) recovers an ECDSA signature and reverts with INVALID SIGNER unless it is the stored signer; no contract signer is asked.
- [setSigner](https://etherscan.io/address/0x3e6590a6208c2dda44d90ad1fcfc65805f2f30bc#code) is open only to the owner, an active key that also owns the proxy's upgrade admin.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, admin a ProxyAdmin) runs an unverified ERC-721 implementation. mint(address to,uint256 id,bytes sig,uint256 deadline) reverts with SIGNATURE EXPIRY when block.timestamp > deadline, hashes abi.encode(to,id,deadline) under the eth_sign prefix, recovers a 65-byte signature with ECDSA and compares it to the signer in storage slot 0xca, reverting with INVALID SIGNER otherwise, then safe-mints the id. A state-override call that sets slot 0xca to a test key mints with that key's signature; the same call with the stored signer reverts. With slot 0xca pointing at a stub contract that answers the ERC-1271 magic value to any call, mint still reverts with INVALID SIGNER, so a signer with real code is never asked. setSigner (0x6c19e783) is guarded by Ownable; the owner is an EOA with 687 transactions that also owns the ProxyAdmin. The path is live at the block: the signer is set, the deadline is the caller's argument, and the bytecode has no pause, cap or sale-phase guard on mint. The signer key has never sent a transaction (presumed live).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: a stub signer answering the magic value is refused (check no1271).
- Ruled out: a direct unsigned mint: the implementation has no mint(address,uint256) or safeMint(address,uint256) selector (checks nomint, nosafemint); mint by signature is the only way to create tokens.
- Ruled out: funds at stake: the address holds no ETH or priced tokens at the block (value 0).
- Ruled out: a gas amount fixed below the new price: the recovery is OpenZeppelin ECDSA through a STATICCALL that forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
