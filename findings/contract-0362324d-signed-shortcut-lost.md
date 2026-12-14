---
id: contract-0362324d-signed-shortcut-lost
format: 2
title: NEOPIN LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  code: bytecode
  code_url: https://etherscan.io/address/0x0362324d80941aeaef4026114d3d55c3c48ae8eb#code
  copies: 56
  family: a31dbd402cf3a912270a4f8d67bf6784
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: match
  bytecode: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  has: 5afa158015611985573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906119bb5750886001600160a01b0316816001600160a01b0316145b611a2d
  says: permit calls the ecrecover precompile with all gas and requires the recovered address to be nonzero and
    equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0651d9b4800db90959fbdd7fa6af66142e754b5ff51a1756f6753aded58724284146a5f6b876e4078660ea50128d9b36be64fd680eaa31d35d583df9b678ef10'
  is: ''
  says: a permit signed by the key of the owner named in the call is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-other
  call: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0651d9b4800db90959fbdd7fa6af66142e754b5ff51a1756f6753aded58724284146a5f6b876e4078660ea50128d9b36be64fd680eaa31d35d583df9b678ef10'
  reverts_with: 'NeopinswapERC20: INVALID_SIGNATURE'
  says: the same signature with another owner named is refused
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-paused
  selector: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: no-owner
  selector: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  fn: owner()
  absent: true
  says: the code has no owner
  for:
  - what
- id: approve
  call: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000003'
  is: true
  says: a holder sets its own allowance by a direct call, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  fn: name()(string)
  is: NEOPIN LPs
  says: the token's name
  for:
  - what
- id: token0
  call: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  fn: token0()(address)
  is: '0x1a8B8e526D093476ac5C488a3eA057f8DE9C0dEe'
  says: one side of the pair is the JEFF token
  for:
  - what
- id: token1
  call: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  fn: token1()(address)
  is: '0x306ee01a6bA3b4a8e993fA2C1ADC7ea24462000c'
  says: the other side of the pair is the NPT token
  for:
  - what
- id: sym0
  call: '0x1a8b8e526d093476ac5c488a3ea057f8de9c0dee'
  fn: symbol()(string)
  is: JEFF
  says: token0's symbol is JEFF
  for:
  - notes
- id: sym1
  call: '0x306ee01a6ba3b4a8e993fa2c1adc7ea24462000c'
  fn: symbol()(string)
  is: NPT
  says: token1's symbol is NPT
  for:
  - notes
- id: supply
  call: '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  fn: totalSupply()(uint256)
  is: '488753366907820748195'
  says: 'the LP token has a supply at this address: it is in use here'
  for:
  - notes
- id: bal0
  call: '0x1a8b8e526d093476ac5c488a3ea057f8de9c0dee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  is: '3781773867425992171621'
  says: the pair holds about 3,781.77 JEFF
  for:
  - notes
- id: bal1
  call: '0x306ee01a6ba3b4a8e993fa2c1adc7ea24462000c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0362324d80941aeaef4026114d3d55c3c48ae8eb'
  is: '64705702279075178409'
  says: the pair holds about 64.71 NPT
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0362324d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NEOPIN LP token 0x0362324d (JEFF/NPT pair, a Uniswap V2 copy with unverified code): permit recovers
    the named owner with ECDSA only (no ERC-1271, no code-size branch), guarded by deadline and nonce, no owner
    or pause, so it is live; a direct approve does the same act. INFORMATIONAL PQ-19, a candidate on bytecode evidence.
    Holds about 3,781.77 JEFF and 64.71 NPT (unpriced); no holdings claim. The dossier''s 709 transactions cover
    all 56 copies of this code; 0 is this address''s own. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: match bytecode shows permit requires ecrecover == owner; permit-ok/permit-other calls, approve call, absent 1271/paused/owner selectors settle every claim; path stated live"
  claims: "a2ed8330e9503f13de5414a2ff92a8b36c128db555deef82727704f58ca37237"
related: []
---

## What happens

This NEOPIN LP token for a JEFF and NPT pair lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Permit is live: no pause or owner switch exists. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0362324d80941aeaef4026114d3d55c3c48ae8eb#code) accepts a signature only if it recovers the owner named in the call; it never asks that account.
- [approve](https://etherscan.io/address/0x0362324d80941aeaef4026114d3d55c3c48ae8eb#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code, a Uniswap V2 pair fork (its revert strings say NeopinswapERC20). permit (0xd505accf) builds the EIP-712 digest from the stored domain separator and permit typehash, calls the ecrecover precompile with all remaining gas (GAS before STATICCALL), and requires the recovered address to be nonzero and equal to the owner argument, else reverts with 'NeopinswapERC20: INVALID_SIGNATURE'; on a match it sets the allowance. Its only other guard is the caller's own deadline and the owner's nonce. A simulated permit at the block signed by a throwaway key succeeds for that key's address and reverts for another owner. approve (0x095ea7b3) sets msg.sender's allowance directly; a simulated call returns true. The selector table has no pause, owner or admin function. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999; 56 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas, so the new price breaks nothing by itself.
- Ruled out: another signed function: the scan counts one recovery in this code, and only permit takes a signature in the selector table.
- Ruled out: an address not in use: the LP token has a supply of about 488.75 LP and the pair holds about 3,781.77 JEFF and 64.71 NPT at the block.
- Ruled out: funds locked: approve, transfer and burn take no signature, so nothing depends on permit.
- Ruled out: the family's 55 other addresses run the same code with their own state; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
