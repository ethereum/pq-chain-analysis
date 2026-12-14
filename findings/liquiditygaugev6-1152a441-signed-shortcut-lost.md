---
id: liquiditygaugev6-1152a441-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder moving its account to real code loses permit; approve still works. Supply is 0, so no one
  holds yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1152a441aa7b40dcc4a15740741bebe13b71c77c'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x1152a441aa7b40dcc4a15740741bebe13b71c77c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecrec
  source: '0x1152a441aa7b40dcc4a15740741bebe13b71c77c'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: killed
  call: '0x1152a441aa7b40dcc4a15740741bebe13b71c77c'
  fn: is_killed()(bool)
  is: true
  says: the gauge is marked killed
  for:
  - what
- id: supply
  call: '0x1152a441aa7b40dcc4a15740741bebe13b71c77c'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is zero
  for:
  - justification
  - what
- id: valid
  call: '0x1152a441aa7b40dcc4a15740741bebe13b71c77c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x7547079927461259d1211623fdbe5666efef2e7730d76fd12ccef6769bff02c6'
  - '0x2d5f0aa940b7b07a961fb4b914486b607d671169f231a8ffe529fc442079ab68'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x1152a441aa7b40dcc4a15740741bebe13b71c77c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - justification
  - what
- id: stub
  call: '0x1152a441aa7b40dcc4a15740741bebe13b71c77c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x1152a441aa7b40dcc4a15740741bebe13b71c77c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1152a441, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: totalSupply 0 does not make the path dormant; deposit() is open (not gated by is_killed),
    so a holder can appear any time; say ''empty today, deposits open''; justification: ''No token exists yet''
    is false, supply is zero but the token exists (the card was edited after this answer)'
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; total supply is 0 and the killed flag is read; a reviewer rejected the first card (an unbacked claim
    about what deposit checks) and the author narrowed it to supply and the killed flag.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub shows ERC-1271 owner still refused; supply 0 and is_killed true read, so state is stated."
  claims: "aa491e7ada2aa814a8dfa92561def594e56963ce502dd662ae4eb8d2fce4b709"
related: []
---

## What happens

Permit accepts only an ECDSA recovery equal to the owner; owner code answering ERC-1271 is not asked. A holder whose account takes real code loses permit; approve still works. Total supply is 0 and no one holds a balance at the block; the gauge's killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x1152a441aa7b40dcc4a15740741bebe13b71c77c#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

ecrec: permit accepts only an ECDSA recovery equal to the owner. valid: a signature by a throwaway key is accepted. nostub and stub: the same junk-signature call reverts with and without code at the owner that answers the magic value. supply and killed give the state: total supply is 0 and the killed flag value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows an owner whose code answers the magic value is not accepted, and ecrec shows no other branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
