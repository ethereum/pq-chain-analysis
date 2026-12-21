---
id: contract-56036f3e-signed-shortcut-lost
format: 2
title: Pepperoni holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit and signed delegation stop for such a holder; approve and delegate by direct
  call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  code: bytecode
  code_url: https://etherscan.io/address/0x56036f3e7e831d82903029390603d0b07c670ebc#code
  copies: 7
  family: c9f22d0ec4798576ca65e320100c2ed1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate by direct call, not permit or delegateBySig, once their accounts
  take real code.
evidence_level: bytecode
checks:
- id: token-name
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  fn: name()(string)
  is: Pepperoni
  says: the token at this address is named Pepperoni
  for:
  - what
- id: permit-ok
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  data: '0xd505accf000000000000000000000000e388b88e9707a6289a04806edeff7c2f204b658a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001cdf4ec435e01a96ef5231f75cdab9a700fb73660290a20654733c45aec70e098743d79d42bea4ad2cb092a510062a03b715a0e788bc905a900c7b9c3ada399906'
  is: 0x
  says: permit succeeds with an ECDSA signature by a fresh key 0xe388b88e9707a6289a04806edeff7c2f204b658a
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001cdf4ec435e01a96ef5231f75cdab9a700fb73660290a20654733c45aec70e098743d79d42bea4ad2cb092a510062a03b715a0e788bc905a900c7b9c3ada399906'
  reverts_with: '0x4b800e46'
  says: 'the same signature naming another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - evidence-1
  - what
- id: dbs-ok
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001cfbccb80362368171e47797eb090570226363ad63b0f033ecad6fdce1641ae77722642e52d6ca2e88eeeec61c23ce2d4edbd079167759f2a3c7104b8c5a717e97'
  is: 0x
  says: delegateBySig succeeds for a delegation signed with ECDSA by the same fresh key
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xe388b88e9707a6289a04806edeff7c2f204b658a'
  is: true
  says: a holder approves a spender by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe388b88e9707a6289a04806edeff7c2f204b658a'
  is: 0x
  says: a holder delegates its votes by a direct call to delegate(address), without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a holder with real code is never asked
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector either
  for:
  - what
- id: not-paused
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: admin-role
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8f230839493ff271d8f02057f77db6e6b44109b9'
  is: true
  says: 0x8f230839493ff271d8f02057f77db6e6b44109b9 holds DEFAULT_ADMIN_ROLE
  for:
  - whose
- id: admin-balance
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f230839493ff271d8f02057f77db6e6b44109b9'
  is: 96584117897221095720343384
  says: the admin account holds about 96.58M PEPPE
  for:
  - whose
- id: supply
  call: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the supply is 100M PEPPE, so other holders hold about 3.42M
  for:
  - whose
- id: no-proxy
  storage: '0x56036f3e7e831d82903029390603d0b07c670ebc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56036f3e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pepperoni (PEPPE), unverified: permit and delegateBySig recover with ecrecover only (OpenZeppelin
    5.x errors), no ERC-1271; approve and delegate stay direct; not paused. LOW to INFORMATIONAL signed-shortcut
    notice (PQ-19), candidate (bytecode). Refuter agrees; verify_card accepted. Six other addresses in the code
    family were not read.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig accept ECDSA only, no ERC-1271 (permit-ok, permit-bad, dbs-ok, no-1271); approve and delegate work directly (approve-direct, delegate-direct)"
  claims: "0cc35d988b6c24bde51c30fb9e993fa25ad9d6ffb0d5f48c3c2ee89bcbeda5eb"
related: []
---

## What happens

This Pepperoni token accepts an ECDSA-signed permit to approve a spender and an ECDSA-signed delegation of votes. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working. Direct approve and delegate still work, and the token is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x56036f3e7e831d82903029390603d0b07c670ebc#code) accepts a fresh key's ECDSA signature and rejects one whose signer is not the owner; the code has no ERC-1271 call.
- [delegateBySig](https://etherscan.io/address/0x56036f3e7e831d82903029390603d0b07c670ebc#code) accepts an ECDSA-signed delegation; approve and delegate work when called directly by the holder.

## Reviewer notes

### Mechanism

Unverified code (no source on Etherscan, Sourcify or Blockscout) with the selector set and custom errors of an OpenZeppelin 5.x ERC20 with Permit, Votes, FlashMint, Pausable, Burnable and AccessControl (eip712Domain, CLOCK_MODE 'mode=blocknumber&from=default', revert ERC2612InvalidSigner 0x4b800e46 carrying the recovered address and the owner). permit recovers the signer of the EIP-2612 digest with ecrecover and requires it to equal owner, then approves; delegateBySig recovers the signer of a Delegation digest and delegates its votes. OpenZeppelin's ERC20Permit and Votes never ask ERC-1271 in any 5.x version, and the runtime code holds neither the ERC-1271 selector 0x1626ba7e nor the legacy 0x20c13b0b. Simulated at the block: a permit and a delegateBySig signed by a fresh key succeed; the same permit naming another owner reverts with ERC2612InvalidSigner. approve and delegate called from the holder's own address succeed. The token is not paused; DEFAULT_ADMIN_ROLE is held by an account without code that also holds 96.58M of the 100M supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, so a holder with real code has no signed route.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty, and the access roles gate mint and pause, not the signature check.
- Ruled out: a rated issue: the study's scan found no fixed gas amount for the recovery and lists no replay of this code that fails under the change.
- Ruled out: a path closed for good: the token is not paused at the block, and permit and delegateBySig succeed in a simulation at the block.
- Ruled out: verified source: Sourcify has no match and Blockscout reports the address unverified, so the card rests on bytecode and simulated calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
