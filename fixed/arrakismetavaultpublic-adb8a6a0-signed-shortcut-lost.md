---
id: arrakismetavaultpublic-adb8a6a0-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit only; its direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  name: ArrakisMetaVaultPublic
  code: verified
  code_url: https://etherscan.io/address/0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338#code
  copies: 2
  family: a6f4abde4aef4a11331257e487a4db2f
  upgradeable: 'no'
  admin: '0xf4f5bff5837678b59427c5e992cdafc6a4070a1b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve directly instead of signing a permit once the holder's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  file: src/ArrakisMetaVaultPublic.sol
  line: 20
  has: contract ArrakisMetaVaultPublic is
  says: the contract is declared with this name
  for:
  - name
- id: sig
  source: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  file: lib/solady/src/tokens/ERC20.sol
  line: 303
  has: function permit(
  says: the token has a permit function taking v, r and s
  for:
  - what
- id: dl
  source: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  file: lib/solady/src/tokens/ERC20.sol
  line: 318
  has: if gt(timestamp(), deadline) {
  says: permit reverts after its deadline
  for:
  - notes
- id: rec
  source: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  file: lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer by a staticcall to precompile 1 (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  file: lib/solady/src/tokens/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - evidence-1
- id: nonce
  source: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  file: lib/solady/src/tokens/ERC20.sol
  line: 362
  has: sstore(nonceSlot, add(nonceValue, t))
  says: permit increments the owner's nonce
  for:
  - notes
- id: supply
  call: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: valid
  call: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x705e096dC8bc938b96De5cB09Bcc19fB7623866D'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '1099511627776'
  - '28'
  - '0xd281fe0da824d8f6e8c5c16270231865815e5d8ad4adb488cd0a3a4ff720748d'
  - '0x4f08971d5a13d34d301a040711ed530c9831de2c1bd5f7df50325ff9204c01a0'
  is: []
  says: a permit signed by that owner's own key is accepted
  for:
  - what
- id: plain
  call: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000dEaD1'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '1099511627776'
  - '28'
  - '0xd281fe0da824d8f6e8c5c16270231865815e5d8ad4adb488cd0a3a4ff720748d'
  - '0x4f08971d5a13d34d301a040711ed530c9831de2c1bd5f7df50325ff9204c01a0'
  reverts_with: '0xddafbaef'
  says: the same signature for a different owner reverts
  for:
  - notes
- id: stub
  call: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000dEaD1'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '1099511627776'
  - '28'
  - '0xd281fe0da824d8f6e8c5c16270231865815e5d8ad4adb488cd0a3a4ff720748d'
  - '0x4f08971d5a13d34d301a040711ed530c9831de2c1bd5f7df50325ff9204c01a0'
  override:
    '0x00000000000000000000000000000000000dead1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xddafbaef'
  says: with code at the owner that answers the ERC-1271 magic value, the same call still reverts
  for:
  - justification
  - what
- id: appr
  call: '0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x705e096dC8bc938b96De5cB09Bcc19fB7623866D'
  is: 'true'
  says: the holder's own approve call succeeds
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
reviews:
- who: r-0xadb8a6a0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit (ERC20.sol:351,357) recovers via ecrecover and compares with owner; stub shows no ERC-1271 branch; appr shows direct approve works; permit has no pause/sale guard."
  claims: "f920f8410a2a662f255cd858d593d8a3accf503718d62ce2df112a0de74343f4"
related: []
---

## What happens

Share holders can set an allowance by a signed permit or by calling approve themselves. Permit accepts only an ECDSA signature that recovers to the owner, so a holder whose account takes real code loses that path. Total supply reads 0, so no account holds shares yet.

## Evidence

- [permit](https://etherscan.io/address/0xadb8a6a0279f50c54cd1a3b5c6bbfcc2094d6338#code) recovers the signer with the ecrecover precompile and compares it with the owner.

## Reviewer notes

### Mechanism

sig and cmp show permit recovers through the precompile and compares the result with the owner argument; the only other guards read are a deadline (dl) and a per-owner nonce (nonce). valid shows a signature of a throwaway key passes for that key as owner; stub shows the same wrong-signer call reverts both without and with owner code that answers the ERC-1271 magic value, so no contract-signature branch asks that owner. appr shows approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: stub gives the same revert as the call without code (plain).
- Ruled out: a pause or sale flag gating permit: dl, rec and cmp show only the deadline and the recovery compare.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
