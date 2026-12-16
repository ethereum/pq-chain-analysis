---
id: contract-bab5acef-signed-shortcut-lost
format: 2
title: Vault share permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a share holder moves its account to real code; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbab5acef5f9c6165a6c84b122a205a68225312e8'
  code: bytecode
  code_url: https://etherscan.io/address/0xbab5acef5f9c6165a6c84b122a205a68225312e8#code
  proxy_of: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5732a7422a8f3631a28ab9439fe9a872bd39418d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve directly instead of using permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xbab5acef5f9c6165a6c84b122a205a68225312e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  says: the proxy's EIP-1967 implementation slot names the vault implementation
  for:
  - evidence-2
  - what
- id: supply
  call: '0xbab5acef5f9c6165a6c84b122a205a68225312e8'
  fn: totalSupply()(uint256)
  args: []
  is: 110
  says: 110 base units of vault shares are outstanding at the block
  for:
  - what
- id: paused
  call: '0xbab5acef5f9c6165a6c84b122a205a68225312e8'
  fn: paused()(bool)
  args: []
  is: false
  says: the vault is not paused at the block
  for:
  - what
- id: ecrecover-seq
  bytecode: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  has: 60015afa
  says: the code calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) with all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-typehash
  bytecode: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit struct
  for:
  - what
- id: permit-msg
  bytecode: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'permit reverts with ''ERC20Permit: invalid signature'' when the recovered address is not the owner'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its one-bit-shifted form
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the vault's shares have permit
  for:
  - action
  - justification
  - what
- id: approve-sel
  selector: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  fn: approve(address,uint256)
  says: the shares have a direct approve
  for:
  - action
  - justification
  - what
- id: deposit-sel
  selector: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  fn: deposit(uint256,address)
  says: 'the code is an ERC-4626 vault: users deposit the asset for shares'
  for:
  - what
- id: redeem-sel
  selector: '0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381'
  fn: redeem(uint256,address,address)
  says: share holders redeem their shares for the asset
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-bab5acef, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault proxy whose implementation has no verified source (bytecode): share permit ECDSA-only,
    approve present, live (110 base units of shares, not paused). PQ-19 migration notice, INFORMATIONAL (was LOW),
    a candidate. Refuter agreed.'
- who: "reader-116"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: single ecrecover reached only by permit, no 1271 selector, approve present; impl slot, supply 110 and paused() false read"
  claims: "1f395a06fe20953007061c34f9269f47d0831c98f86ccfecd85650eecab68b3e"
related: []
---

## What happens

This proxy runs a vault whose shares have permit: a holder's ECDSA signature approves a spender. A holder whose account takes real code loses permit and still approves directly; an EIP-7702 delegation keeps working. Permit is live: 110 base units of shares exist and the vault is not paused.

## Evidence

- [The implementation's code](https://etherscan.io/address/0x0a9d6f20daf72042b0b7cc901bbfba2fc5b11381#code) recovers the permit signer with ecrecover and has no ERC-1271 call.
- [This proxy](https://etherscan.io/address/0xbab5acef5f9c6165a6c84b122a205a68225312e8#code) runs that implementation, named in its EIP-1967 slot.

## Reviewer notes

### Mechanism

Read from bytecode (no verified source at Sourcify or Blockscout). The proxy is a transparent EIP-1967 proxy whose implementation is an ERC-4626 vault with OpenZeppelin 4-style ERC20Permit shares. permit (selector 0xd505accf) checks the deadline, takes and increments the owner's nonce, hashes the EIP-712 Permit struct, recovers the signer through the ecrecover precompile with all gas (the code's one call to address 1), requires it to equal the owner argument, else reverts 'ERC20Permit: invalid signature', and calls the internal approve. The public approve calls the same internal approve with the caller as owner. Neither path reads the pause flag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e, its one-bit-shifted form 0x0b135d3f, nor the legacy 0x20c13b0b appears in the implementation's code.
- Ruled out: another recovery: the code calls the precompile once, and only permit reaches that call.
- Ruled out: a pause or other switch on permit: the vault is not paused at the block; permit's guards are the per-signature deadline and the holder's nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
