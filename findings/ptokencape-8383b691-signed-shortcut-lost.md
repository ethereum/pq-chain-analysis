---
id: ptokencape-8383b691-signed-shortcut-lost
format: 2
title: pcAPE holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  name: PTokenCApe
  code: verified
  code_url: https://etherscan.io/address/0x15b5e4d4330cea114141f3089f13ff8130369e64#code
  proxy_of: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8c3605004f26b38f3719fab423ab17c4599a43bb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell pcAPE holders whose accounts take real code to call approve directly; their signed permit stops working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  says: the EIP-1967 implementation slot holds 0x15b5e4d4330cea114141f3089f13ff8130369e64
  for:
  - upgradeable
- id: impl-getter
  call: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  fn: implementation()(address)
  from: '0x8c3605004f26b38f3719fab423ab17c4599a43bb'
  is: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  says: called by the admin, implementation() returns the PTokenCApe implementation
  for:
  - upgradeable
- id: admin-getter
  call: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  fn: admin()(address)
  from: '0x8c3605004f26b38f3719fab423ab17c4599a43bb'
  is: '0x8c3605004f26b38f3719fab423ab17c4599a43bb'
  says: called by the admin, admin() returns 0x8c3605004f26b38f3719fab423ab17c4599a43bb
  for:
  - admin
  - upgradeable
- id: admin-only
  call: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  fn: admin()(address)
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a caller other than the admin falls through to the implementation and reverts
  for:
  - admin
  - upgradeable
- id: upgrade-sel
  selector: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  fn: upgradeTo(address)
  says: the proxy code contains the upgradeTo(address) selector
  for:
  - admin
  - upgradeable
- id: symbol
  call: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  fn: symbol()(string)
  is: pcAPE
  says: the token's symbol is pcAPE
  for:
  - what
- id: supply
  call: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  fn: totalSupply()(uint256)
  is: '205842926280091719932953'
  says: the token has a non-zero supply at the block
  for:
  - what
- id: permit-fn
  selector: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code contains the permit function selector
  for:
  - what
- id: approve-fn
  selector: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  fn: approve(address,uint256)
  says: the implementation code contains the approve function selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  file: contracts/protocol/tokenization/PToken.sol
  line: 250
  has: function permit(
  says: permit is defined in PToken
  for:
  - evidence-1
  - what
- id: recover
  source: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  file: contracts/protocol/tokenization/PToken.sol
  line: 279
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit recovers the owner with ECDSA and requires the result to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  file: contracts/protocol/tokenization/PToken.sol
  line: 280
  has: _nonces[owner] = currentValidNonce + 1;
  says: permit increments the owner's nonce
  for:
  - notes
- id: allow
  source: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  file: contracts/protocol/tokenization/PToken.sol
  line: 281
  has: _approve(owner, spender, value);
  says: permit sets the allowance through _approve
  for:
  - what
- id: approve-body
  source: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  file: contracts/protocol/tokenization/base/IncentivizedERC20.sol
  lines:
  - 169
  - 177
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x15b5e4d4330cea114141f3089f13ff8130369e64'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sim
  call: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c43f3357e06fbe3ef45edb7c5b7b805ac3ae401d41d4c1c3b62e5c4005163dba0054ec56162199549cd385fd4616bd4e6f990d0cb5df2f6d6fcdeced6e4306c98'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a valid ECDSA permit from a fresh account succeeds at the block
  for:
  - what
- id: approve-sim
  call: '0x8383b691ffe89ba6915d2458648bdd515de7202d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 12345
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: approve from the holder's own address sets the allowance with no signature
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; a delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8383b691, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL notice: initialized pcAPE proxy (admin 0x8c360500..., upgradeable
    yes) runs PTokenCApe implementation 0x15b5e4d4; permit recovers ECDSA and compares to owner with no ERC-1271
    path; direct approve sets the same allowance; holder whose account takes real code loses permit; EIP-7702 delegation
    still works. No correction to the draft.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks reproduce at block 26438999: the pcAPE proxy is initialized and live, its PTokenCApe permit recovers ECDSA and compares to owner with no ERC-1271 path, direct approve works, and the proxy admin/upgradeable header facts hold; PQ-19 INFORMATIONAL notice is right."
  claims: "00a104e978124d85f6a9dd31ebbd7707666834c3ffecb4158916f5201285a697"
related: []
---

## What happens

The pcAPE token lets a holder approve a spender with an ECDSA-signed permit, or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working and direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x15b5e4d4330cea114141f3089f13ff8130369e64#code) recovers the owner with ECDSA and requires it to equal the owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0x15b5e4d4330cea114141f3089f13ff8130369e64#code) sets the caller's own allowance with no signature.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) makes ecrecover return nothing for an account with real code; a delegation still recovers.

## Reviewer notes

### Mechanism

Proxy 0x8383b691ffe89ba6915d2458648bdd515de7202d (1,959 bytes, InitializableImmutableAdminUpgradeabilityProxy) delegates calls to its EIP-1967 implementation 0x15b5e4d4330cea114141f3089f13ff8130369e64 (PTokenCApe, verified). Called from 0x8c3605004f26b38f3719fab423ab17c4599a43bb, the proxy answers admin() with that address and implementation() with 0x15b5e4d4330cea114141f3089f13ff8130369e64; a non-admin caller of admin() reverts, and the proxy code contains upgradeTo(address). Through the proxy the token answers symbol pcAPE and a non-zero totalSupply. In PToken.sol, permit (lines 250-282) builds the EIP-712 permit digest with the owner's nonce, requires owner == ecrecover(digest, v, r, s) (line 279), increments the nonce (line 280) and calls _approve(owner, spender, value) (line 281). IncentivizedERC20.approve (lines 169-177) calls _approve(_msgSender(), spender, amount) for the caller with no signature. Neither ERC-1271 selector is in the implementation bytecode, and no other function in the verified source calls ecrecover. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so line 279 fails for such an owner; an EIP-7702 delegation still recovers. A valid ECDSA permit from a fresh key succeeds in a call at the block, and approve from that key returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: both isValidSignature selectors are absent from the implementation bytecode, and permit calls ecrecover directly (line 279).
- Ruled out: a fixed gas amount: permit calls Solidity's ecrecover built-in, which forwards the gas it needs; the row lists no replay for this address.
- Ruled out: a signature another party holds and acts on later: permit checks the signature and sets the allowance in the same call (lines 279-281) and increments the owner's nonce (line 280).
- Ruled out: another signed function in the code: the verified source's only ecrecover is line 279 of PToken.sol in permit; no delegateBySig or other recovery exists.
- Ruled out: the implementation as the address in use: this row is the proxy; the EIP-1967 slot and implementation() name 0x15b5e4d4330cea114141f3089f13ff8130369e64, and symbol and totalSupply answer through it at the block. The dossier lists no copies.
- Ruled out: a closed direct path: approve (lines 169-177) sets the caller's own allowance with no signature and succeeds from a fresh account at the block.
- Ruled out: a closed upgrade path: the proxy code contains upgradeTo(address), and its admin 0x8c3605004f26b38f3719fab423ab17c4599a43bb answers admin() and implementation(); a caller other than the admin reverts.
- Ruled out: the row's own activity leads: the dossier records no scan, use or copy data for this row, so no transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
