---
id: contract-6ec98970-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose its signed permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  code: bytecode
  code_url: https://etherscan.io/address/0x6ec989702626fbf210cc6cf421a63a949740a84a#code
  copies: 35
  family: 03ad57c945b810c3323101b95afeeb07
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  fn: name()(string)
  is: Tether USD
  says: the token calls itself Tether USD
  for:
  - what
- id: decimals
  call: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  fn: decimals()(uint8)
  is: '18'
  says: this token has 18 decimals
  for:
  - what
- id: usdt-decimals
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint256)
  is: '6'
  says: Tether's own USDT has 6 decimals, so this is another token
  for:
  - what
- id: permit-sel
  selector: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an ERC-2612 permit
  for:
  - what
- id: no-1271
  selector: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token itself has no ERC-1271 function
  for:
  - notes
- id: no-owner
  call: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  fn: owner()(address)
  reverts: true
  says: the token has no owner function
  for:
  - notes
- id: err-sel
  bytecode: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error
  for:
  - evidence-1
- id: recover-gas
  bytecode: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  has: 5afa
  says: the recovery call forwards all remaining gas (GAS STATICCALL)
  for:
  - what
- id: permit-owner
  call: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000001dee14c8d76322949b247ea7c4315158d3ae13810000000000000000000000000000000000000000000000000000000000000001'
  says: permit recovers an ECDSA signer and reverts with ERC2612InvalidSigner when it is not the named holder
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  call: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: a holder can set an allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: no-pause
  selector: '0x6ec989702626fbf210cc6cf421a63a949740a84a'
  fn: paused()
  absent: true
  says: the code has no pause
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6ec98970, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice from bytecode: permit checks ECDSA only, no ERC-1271 path, no owner; approve
    stays open. LOW to INFORMATIONAL; stays a candidate on bytecode evidence. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit rejects a signer other than the holder, no 1271; step 6: open, deadline and nonce only, no-pause shows no paused() and owner() reverts"
  claims: "b169f92221e5cffb45ba68ec38a9fbe2c9556bc292cb631b882efdc2c29a2f54"
related: []
---

## What happens

This ERC-20 token calls itself Tether USD (USDT) but is not Tether's own token. Its permit sets an allowance when the recovered ECDSA signer equals the holder named in the call. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps permit.

## Evidence

- [The bytecode](https://etherscan.io/address/0x6ec989702626fbf210cc6cf421a63a949740a84a#code) rejects a permit whose recovered signer is not the holder named in the call.

## Reviewer notes

### Mechanism

The runtime code is unverified; its selectors are those of an OpenZeppelin v5 ERC20Permit token (name, symbol, decimals, totalSupply, balanceOf, transfer, transferFrom, approve, allowance, permit, nonces, DOMAIN_SEPARATOR, eip712Domain). permit recovers the signer through the ecrecover precompile with all remaining gas (GAS then STATICCALL) and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address is not the owner named in the call: a call at the block with an arbitrary valid-shaped signature reverts with that error naming a random recovered address and owner 0x...01. approve called directly by the holder returns true. There is no owner, admin or proxy, so nothing in the code can change.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature selector and permit reverts with ERC2612InvalidSigner when the recovered address differs from the owner.
- Ruled out: a fixed gas amount to the precompile: the only call into it forwards GAS.
- Ruled out: an owner or upgrade path: owner() reverts and the code has no admin or upgrade selector.
- Ruled out: use at the block: the dossier records no call to this address in the 90 days before the block; who holds the supply is not established without logs.
- Ruled out: a dormant or closed path: permit's only guards are the signer's deadline and the holder's nonce; the code has no paused() selector and no owner, so nothing can close it; the path is open at the block though unused in the 90 days before it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
