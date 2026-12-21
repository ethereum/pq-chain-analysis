---
id: contract-0237d02e-signed-shortcut-lost
format: 2
title: LUCHOW-LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  code: bytecode
  code_url: https://etherscan.io/address/0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760#code
  copies: 6
  family: 0f81b0f510a6c2ba579f3e4da1ef1bff
  upgradeable: 'no'
value:
  usd: 123
  basis: held
activity:
  txs_90d: 68
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit(address,address,uint256,uint256,uint8,bytes32,bytes32) selector
  for:
  - what
- id: sel-approve
  selector: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  fn: approve(address,uint256)
  says: the code has the approve(address,uint256) selector
  for:
  - evidence-2
- id: t0
  call: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  fn: token0()(address)
  args: []
  is: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  says: token0 of the pair is BUSD
  for:
  - what
- id: t1
  call: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: busd
  call: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  is: '124138888566238674742'
  says: the pair holds 124.14 BUSD
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  is: '68381016522905564'
  says: the pair holds 0.068 WETH
  for:
  - what
- id: reserves
  call: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '124138888566238674742'
  - '68381016522905564'
  - '1794740315'
  says: the reserves last changed at timestamp 1794740315 (2026-11-15)
  for:
  - what
- id: permit-ok
  call: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ba5733aa5e4ce32c7f74c174edc5d2db1ac622c51ba5fa95e06919c90dd47e25e42046fc2be4128116a0ba421f388e53fb92811acd7adb31b3e020ce76bdf1bef'
  from: '0x3333333333333333333333333333333333333333'
  is: 0x
  says: a permit signed by key K for owner K's address succeeds (a signature that recovers to the named owner)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  call: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ba5733aa5e4ce32c7f74c174edc5d2db1ac622c51ba5fa95e06919c90dd47e25e42046fc2be4128116a0ba421f388e53fb92811acd7adb31b3e020ce76bdf1bef'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Luchow: INVALID_SIGNATURE'
  says: 'the same signature with another address as owner reverts: the recovered address must equal the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Luchow: INVALID_SIGNATURE'
  says: a permit whose signature does not recover to the owner reverts
  for:
  - evidence-1
- id: approve
  call: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0237d02e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LUCHOW-LP holders whose accounts take real code lose permit. This Luchow pair (BUSD/WETH, 124.14
    BUSD and 0.068 WETH held) lets an LP holder approve a spender by an ECDSA signature (permit) or by a direct
    call. A holder whose account takes real code, not an EIP-7702 delegation, loses permit and keeps approve. Its
    reserves last changed on 2026-11-15. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose
    None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pair's permit succeeds only for a signature recovering to the owner, reverts otherwise; no isValidSignature selector, no delegatecall; direct approve remains."
  claims: "303b9bf5c99314eb24f1a63d5028b4a07f1e4a690b11e1c6584f061c95009991"
related: []
---

## What happens

This Luchow pair (BUSD/WETH, 124.14 BUSD and 0.068 WETH held) lets an LP holder approve a spender by an ECDSA signature (permit) or by a direct call. A holder whose account takes real code, not an EIP-7702 delegation, loses permit and keeps approve. Its reserves last changed on 2026-11-15.

## Evidence

- [permit](https://etherscan.io/address/0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760#code) accepts only a signature that recovers to the named owner; the code holds no isValidSignature.
- [approve](https://etherscan.io/address/0x0237d02ed3c8d5b71ae8ecd2c137cf5746aa3760#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified runtime (8,783 bytes) of a Uniswap V2 fork pair: LP token name Luchow LPs, symbol LUCHOW-LP, token0 BUSD, token1 WETH, factory 0x7fa13890 lists it as its BUSD/WETH pair (6 pairs). It has the V2 selectors (permit 0xd505accf, approve 0x095ea7b3, swap, mint, burn, skim, sync, PERMIT_TYPEHASH, DOMAIN_SEPARATOR, nonces). Behaviour read by eth_call at the block: a permit whose EIP-712 digest was signed by key K succeeds when the named owner is K's address and reverts 'Luchow: INVALID_SIGNATURE' when the owner is any other address, so the recovered address must equal the owner. Neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the opcode scan finds no DELEGATECALL or CALLCODE, so no account with code is asked. approve(spender, value) sets the caller's allowance with no signature. The recovery is the plain V2 ecrecover, not a fixed gas amount. Judged from the runtime and eth_call results, no decompiled code.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An unused pair: its reserves changed on 2026-11-15 and it holds 124.14 BUSD and 0.068 WETH.
- Ruled out: An ERC-1271 route for holders with code: neither isValidSignature selector is in the code.
- Ruled out: A stored-key reading: the recovered address must equal the owner named in the call, and that owner can call approve directly, so this is the signed-shortcut notice (not PQ-17).
- Ruled out: A failure with nobody migrating (PQ-14): the permit signature check behaves like the plain Uniswap V2 one; no fixed gas amount was found.
- Ruled out: Who owns the LP supply: no check shows it, so whose is left empty.
- Ruled out: Copies: five other addresses run this code; they get their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
