---
id: liquiditygaugev6-30dd71c0-signed-shortcut-lost
format: 2
title: Gauge token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x30dd71c08c45fbfbff6637af5afa1b845806d54d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from the holder's own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the pool token from the depositor into the gauge
  for:
  - what
  - whose
- id: withdraw
  source: '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns the pool token to the holder
  for:
  - what
  - whose
- id: supply
  call: '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge token exists at this address
  for:
  - what
- id: lpbal
  call: '0x26d85588b9ed20aba4fa8fb9b3c8977c4aad133c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
  is: 0
  says: the gauge holds none of its pool token
  for:
  - what
- id: valid
  call: '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xf21bef170ce5c1d7024e581390741ca3deead5b0345e520ce78074b25df84b8e'
  - '0x5ef8313367a143d568d4f5d1d63b35b3956c4945125bc210733f58349191a426'
  is: true
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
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
  - what
- id: stub
  call: '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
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
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x30dd71c08c45fbfbff6637af5afa1b845806d54d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder itself is accepted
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
- who: r-30dd71c0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "ea6f156908e9506315f4e0feb25b14a31060000d9fb630c43226b469edf260bd"
related: []
---

## What happens

This Curve gauge holds users' deposited pool tokens and accepts a permit only if ECDSA recovers the owner; it never asks ERC-1271. A holder whose account takes real code loses permit but keeps approve. No gauge token exists and it holds no pool tokens, so the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x30dd71c08c45fbfbff6637af5afa1b845806d54d#code) requires ecrecover to equal the owner, with no ERC-1271 branch.

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-712 digest and asserts that ecrecover returns _owner (line 573), then sets the allowance. The ERC1271 interface is declared (line 27) and a docstring claims support, but permit never calls it. approve (line 527) sets the allowance for msg.sender with no signature. Deposits pull the pool token from the depositor (line 430) and withdraw returns it to the holder (line 459), so what the gauge holds is its users' money. At the block totalSupply is 0 and the gauge holds none of its pool token; deposit has no guard that stops new deposits, so the path is dormant, not closed. Its one transaction in the last 90 days (0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11, block 26,302,213) emitted SetGaugeManager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: with the owner given code that returns the magic value, a junk signature is still refused (stub), and permit has no other branch (ecrec).
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery and a valid throwaway signature is accepted (valid).
- Ruled out: copies: the dossier lists none for this code; this address alone is described.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
