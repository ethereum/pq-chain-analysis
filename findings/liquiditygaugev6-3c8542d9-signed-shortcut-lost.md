---
id: liquiditygaugev6-3c8542d9-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; the direct approve still works
  for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c8542d9ca68a4709959b984d94d74a27a6644af'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3c8542d9ca68a4709959b984d94d74a27a6644af#code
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
  source: '0x3c8542d9ca68a4709959b984d94d74a27a6644af'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x3c8542d9ca68a4709959b984d94d74a27a6644af'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge token exists at this address
  for:
  - what
- id: lpbal
  call: '0x7264cc03a9126cc063265365fb043df9c3479b63'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3c8542d9ca68a4709959b984d94d74a27a6644af'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: valid
  call: '0x3c8542d9ca68a4709959b984d94d74a27a6644af'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xf4d53a387b5bedca5d748c854041e4afb5504cf96045ad12bec708bdbd059a08'
  - '0x3aac112c63868a5aaa24e44dd3fa015d9a27d1a3a8655a9a465d9ee28432ee94'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x3c8542d9ca68a4709959b984d94d74a27a6644af'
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
  call: '0x3c8542d9ca68a4709959b984d94d74a27a6644af'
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
  call: '0x3c8542d9ca68a4709959b984d94d74a27a6644af'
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
- who: r-3c8542d9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve gauge permit is ECDSA-only (ERC-1271 declared but never called),
    direct approve open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "21d160b890eee8ae4a6f8412aafc2038797afec6143333996d3d58ae5fe45bcc"
related: []
---

## What happens

The gauge deposit token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit, but approve from the holder works. No gauge token exists yet and the gauge holds none of its LP token, so the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x3c8542d9ca68a4709959b984d94d74a27a6644af#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) checks the deadline, builds the EIP-712 digest with the owner's nonce and asserts that ecrecover equals the owner (line 573), then sets the allowance. The ERC1271 interface is declared but never called. approve (line 514) sets the allowance for msg.sender with no signature. totalSupply is zero and the gauge holds none of its LP token at the block; is_killed is false, and it gates only CRV emissions in _checkpoint, not permit or deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows an owner whose code answers the magic value is still refused, and ecrec shows the only check.
- Ruled out: a different root issue: no fixed gas amount and no stored signer; the signer is the holder itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
