---
id: contract-00000875-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit; approve remains
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve grants the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000008759c99325443735d0d1c4a871e80911111'
  code: bytecode
  code_url: https://etherscan.io/address/0x000008759c99325443735d0d1c4a871e80911111#code
  proxy_of: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  copies: 2
  family: 07e253fce3bafe6c4b76d924f037a090
  upgradeable: 'yes'
  admin: '0x8ee4a38e48af212c7a6cdde226d4e8ee174df88e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Tell holders that permit stops for accounts with real code and approve remains; upgrade permit to ask ERC-1271
  if needed.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has an EIP-2612 permit
  for:
  - what
- id: approve-caller
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 5b6000816006600033
  says: approve's body opens the allowance mapping (slot 6) keyed by the caller, with no check before it
  for:
  - action
  - justification
  - what
- id: permit-typehash
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit struct
  for:
  - what
- id: permit-deadline
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 5b42841015611231
  says: permit's body starts by comparing block.timestamp with the deadline argument
  for:
  - notes
- id: precompile
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 6000600161123d610b0a56
  says: permit pushes the ecrecover precompile address 0x01 as the call target
  for:
  - evidence-1
- id: allgas
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 5afa158015611344573d6000803e3d6000fd
  says: the recovery is a STATICCALL that forwards all remaining gas (GAS)
  for:
  - evidence-1
- id: recover-owner
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141580156113b857508773ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6113f757
  says: permit requires the recovered address to be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shift
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0x000008759c99325443735d0d1c4a871e80911111'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  says: the proxy runs the implementation read here
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0x000008759c99325443735d0d1c4a871e80911111'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008ee4a38e48af212c7a6cdde226d4e8ee174df88e'
  says: the proxy's EIP-1967 admin, who can upgrade it
  for:
  - action
  - evidence-2
  - what
- id: admin-code
  code: '0x8ee4a38e48af212c7a6cdde226d4e8ee174df88e'
  is: contract
  says: the admin is a contract
  for:
  - action
  - evidence-2
- id: admin-owner
  call: '0x8ee4a38e48af212c7a6cdde226d4e8ee174df88e'
  fn: owner()(address)
  args: []
  is: '0x626e17fa84d61413307c2f942e2ace7128c2a2e2'
  says: the admin contract's owner is set (0x626e…a2e2)
  for:
  - action
  - evidence-2
- id: domain
  storage: '0x000008759c99325443735d0d1c4a871e80911111'
  slot: '0x7'
  is: '1'
  says: initialize cached chain id 1 for the permit domain
  for:
  - notes
- id: supply
  call: '0x000008759c99325443735d0d1c4a871e80911111'
  fn: totalSupply()(uint256)
  args: []
  is: '72818520105101249344134144'
  says: the token has a non-zero supply held by its holders
  for:
  - notes
- id: admin-upgrade
  selector: '0x8ee4a38e48af212c7a6cdde226d4e8ee174df88e'
  fn: upgrade(address,address)
  says: the admin contract has the ProxyAdmin upgrade function
  for:
  - action
  - evidence-2
- id: paused-now
  storage: '0x000008759c99325443735d0d1c4a871e80911111'
  slot: '0xa1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the paused flag (slot 0xa1, byte 0) is set at the block
  for:
  - what
- id: pause-flag-read
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 600060a160009054906101000a900460ff16
  says: the transfer gate reads byte 0 of slot 0xa1 as the paused flag
  for:
  - what
- id: transfer-gated
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 5b600061109d338461168b56
  says: transfer calls the pause gate with the caller and the recipient
  for:
  - what
- id: transferfrom-gated
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 5b60006107f5848461168b56
  says: transferFrom calls the pause gate with from and to before spending the allowance
  for:
  - what
- id: unpause-writes-zero
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 5b600060a160006101000a815481
  says: unpause writes 0 to the paused flag
  for:
  - what
- id: unpause-admin-only
  bytecode: '0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb'
  has: 5b610bbb6000801b33610f9156
  says: unpause first checks hasRole(DEFAULT_ADMIN_ROLE, caller)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000875, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the token is paused at the block (slot 0xa1 = 1, set by initialize); transfer and transferFrom
    pass only for role 0x249bb091… holders, so the card must state that the permit path is dormant until a DEFAULT_ADMIN_ROLE
    holder calls unpause, not say permit is live (the card was edited after this answer)'
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified upgradeable token (bytecode evidence, candidate): permit requires the recovered address
    to equal the holder, no ERC-1271 selector, while approve sets the caller''s allowance: PQ-19 INFORMATIONAL.
    Correction from the refuter: transfers are paused at block 26438999 (slot 0xa1 = 1), so a permit allowance cannot
    be spent until an admin unpauses; the card says so, and whose is left open as a question. Card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit recovers via 0x01 and requires owner, no 1271 selector, approve keyed by caller; proxy slots, set pause flag and admin-gated unpause read at the block."
  claims: "33ad884627c364d63771fc5061902825c434d5196f432c78887e57f5e1af0c69"
related: []
---

## What happens

This upgradeable token grants an allowance by ECDSA-signed permit when the recovered address is the holder. Transfers are paused, so a permit allowance cannot be spent yet; an admin can unpause. A holder whose account takes real code loses permit and keeps approve; EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8511937aa6375072ab9d7d6a4e4f1b75c192c5fb#code) recovers the signer and requires it to be the holder; the code holds no ERC-1271 selector.
- [The token](https://etherscan.io/address/0x000008759c99325443735d0d1c4a871e80911111) is a proxy over that code; its admin is a contract with an upgrade function and a set owner.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x8511…c5fb, read from bytecode. permit (0xd505accf) first reverts when block.timestamp is past the deadline, hashes the EIP-2612 Permit struct, calls the 0x01 precompile with all remaining gas, and requires the recovered address to be non-zero and equal to the owner argument. approve(address,uint256) keys the allowance by the caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor its shifted form 0x0b135d3f occurs in the implementation's runtime.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to 0x01 forwards GAS.
- Ruled out: a signature re-checked later: permit uses the signature in the same call.
- Ruled out: the implementation as the row: the row is the proxy, whose slot points at it; state is read through the proxy.

### Questions

- Whose the token supply is: no check reads who holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
