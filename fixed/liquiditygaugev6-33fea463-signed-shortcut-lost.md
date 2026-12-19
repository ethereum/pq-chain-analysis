---
id: liquiditygaugev6-33fea463-signed-shortcut-lost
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
  address: '0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415#code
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
  source: '0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the deadline not to have passed
  for:
  - what
- id: supply
  call: '0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at this address
  for:
  - what
- id: valid
  call: '0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xbf07e90434b800409917e0938c6f4d75ac70f7e40a4fd93b945c12beb4f755e8'
  - '0x51427b9fa78108bb8af6fa08814e2c3f431881ca6f1ea3f97c3f60149d96b20b'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xbf07e90434b800409917e0938c6f4d75ac70f7e40a4fd93b945c12beb4f755e8'
  - '0xbf07e90434b800409917e0938c6f4d75ac70f7e40a4fd93b945c12beb4f755e8'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - justification
  - what
- id: stub
  call: '0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xbf07e90434b800409917e0938c6f4d75ac70f7e40a4fd93b945c12beb4f755e8'
  - '0xbf07e90434b800409917e0938c6f4d75ac70f7e40a4fd93b945c12beb4f755e8'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415'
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
- who: r-33fea463, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; whose
    empty at usd 0; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "3870423de3a57682fd621f27f80d0cbd8d8b015cd6ff44ac9b96124767849804"
related: []
---

## What happens

The gauge deposit token accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. No token exists yet at this address, so the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x33fea463ee888a60e5d51c5e0c6d6aa5d65ff415#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit (lines 558-579) checks the owner and the deadline, builds the EIP-2612 digest and asserts that ecrecover returns the owner; it then sets the allowance and bumps the nonce. There is no ERC-1271 call although the interface is declared. approve (line 514) sets the allowance for msg.sender directly. totalSupply is 0 at the block; deposit is not gated by is_killed (false), so tokens can still be minted and the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the stub call shows an owner whose code answers the magic value is still refused, and permit has no other branch (line 573).
- Ruled out: a fixed gas amount: no replay for this code fails under the change alone, and the dossier lists no gas constant.
- Ruled out: other copies: the dossier lists none; the code read at the block matches the dossier's code hash.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
