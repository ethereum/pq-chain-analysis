---
id: test-fa181d68-signed-shortcut-lost
format: 2
title: TEST token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa181d68a3c47aafa3faca1115bce5c45920f18e'
  name: TEST
  code: bytecode
  code_url: https://etherscan.io/address/0xfa181d68a3c47aafa3faca1115bce5c45920f18e#code
  proxy_of: '0xba24ddd213223a65bc652e4b040f2ae3777a6510'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Sign permits or approve spenders before moving the signing account to real code; after that, approve directly.
evidence_level: executed
checks:
- id: impl
  storage: '0xfa181d68a3c47aafa3faca1115bce5c45920f18e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ba24ddd213223a65bc652e4b040f2ae3777a6510'
  says: the EIP-1967 implementation slot points at the token logic 0xba24ddd2...6510
  for:
  - what
- id: name
  call: '0xfa181d68a3c47aafa3faca1115bce5c45920f18e'
  fn: name()(string)
  is: TEST
  says: the token's name is TEST
  for:
  - name
- id: no-erc1271
  bytecode: '0xba24ddd213223a65bc652e4b040f2ae3777a6510'
  has: '0x1626ba7e'
  absent: true
  says: 'the final ERC-1271 selector is absent from the implementation: no contract-signature path'
  for:
  - what
- id: permit-ok
  call: '0xfa181d68a3c47aafa3faca1115bce5c45920f18e'
  data: '0xd505accf000000000000000000000000aa703d15d374651a3c19870f95383c3a556132de000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ba647c4d39a548090beedd17de914614a1598a6afcb996c2458f4249bd0768abd5ed501ac673056d76faca78ab9795fcc3cb5753931c8478d59999ca16aa055c8'
  from: '0x00000000000000000000000000000000000000d2'
  is: ''
  says: a permit whose signature recovers to the owner named in the call succeeds, submitted by another address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-mismatch
  call: '0xfa181d68a3c47aafa3faca1115bce5c45920f18e'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ba647c4d39a548090beedd17de914614a1598a6afcb996c2458f4249bd0768abd5ed501ac673056d76faca78ab9795fcc3cb5753931c8478d59999ca16aa055c8'
  from: '0x00000000000000000000000000000000000000d2'
  reverts_with: '0x4b800e46'
  says: the same kind of signature with another address as owner reverts with the invalid-signer error
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0xfa181d68a3c47aafa3faca1115bce5c45920f18e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0xaa703d15d374651a3C19870f95383c3A556132DE'
  is: true
  says: 'approve called directly by the holder returns true: the same act is open without a signature'
  for:
  - action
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
- who: r-fa181d68, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (proxy or token in use behind a removed row): ECDSA-only signed path beside a direct
    call, a migration notice, INFORMATIONAL (was LOW). Author and refuter agree.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "5890ca3edf81754dfcac4b41bd22d9dbf20d204d0c0e96634951e7d63d0baaf4"
related: []
---

## What happens

A holder of this upgradeable token sets a spender allowance by signing a permit or by a direct approve call. The permit reverts unless the signature recovers to the owner named in the call. When a holder's account takes real code the permit stops; approve and an EIP-7702 delegation keep working.

## Evidence

- A permit signed by the [holder's own key](https://etherscan.io/address/0xfa181d68a3c47aafa3faca1115bce5c45920f18e#code) succeeds at the block even when another address submits it.
- The same signature with another address as owner reverts with the [token's](https://etherscan.io/address/0xfa181d68a3c47aafa3faca1115bce5c45920f18e#code) invalid-signer error.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot holds 0xba24ddd2...6510 (unverified, 8,293 bytes, OZ 5.0.0 UUPS: UPGRADE_INTERFACE_VERSION 5.0.0, upgradeToAndCall present). The implementation dispatches the ERC-20 set, burn, burnFrom, AccessControl, nonces, DOMAIN_SEPARATOR, eip712Domain and permit (0xd505accf). permit reverts ERC2612ExpiredSignature after the deadline, builds the EIP-712 digest for the domain TEST, version 1, chain 1, this address, recovers it through the ecrecover precompile and reverts ERC2612InvalidSigner (0x4b800e46, recovered then owner) unless the recovered address equals the owner argument; it then writes the allowance. approve writes the same allowance for msg.sender with no signature. The comparison is with a calldata argument, not a stored key, the caller or the contract's own address, and the signature is spent in the same call. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts; approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: both STATICCALLs in the implementation take the GAS opcode as their gas operand (GAS then STATICCALL at 0x0f44 and 0x15fe), so nothing fails on the change's activation day.
- Ruled out: An ERC-1271 path for holders with code: the final ERC-1271 selector 0x1626ba7e is absent from the implementation's runtime code.
- Ruled out: A signature another party holds and that is checked later: permit recovers and spends the signature in the same call.
- Ruled out: A pause on the signed path: paused() reverts with no data and the dispatch has no pause selector; a fresh permit passes the deadline and nonce guards at the block.
- Ruled out: The direct path missing: approve called by the holder returns true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
