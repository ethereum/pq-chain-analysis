---
id: contract-e35f2447-fixed-gas-recovery
format: 2
title: A trading bot's fixed 3,000-gas signature check stops its trades for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a constant in the code and the bot is no proxy; the owner can replace the signer
  but not the gas.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  code: decompiled
  code_url: code/0x15b43f6bb32949f2147f336118127ea7c01be134a60be5e66b2e2bdedfb815d2.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x4696875e2e28d2ee896f6167e93668fd7d3114ee'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Run the bot from a new contract that gives ecrecover all its gas; this one cannot be fixed.
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  has: 6000608060006001610bb8fa6106af57
  says: the code STATICCALLs the ecrecover precompile with a constant 3,000 gas and jumps on success only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  slot: '0x1'
  is: '0x0000000000000000000000008fe3d900086214fb71817be7f9c90fb6bf6fb819'
  says: the stored signer is 0x8fe3...b819
  for:
  - evidence-1
  - what
- id: sigfail
  call: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  data: '0x8119c0650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x898477d60000000000000000000000000000000000000000000000000000000000000321'
  says: a call without the signer's signature reverts with the bot's custom error
  for:
  - what
- id: setsigner
  call: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: 0x6c19e783, which writes the signer slot, is owner-only
  for:
  - justification
- id: no-proxy
  storage: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: owner
  call: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  fn: owner()(address)
  is: '0x4696875e2e28d2ee896f6167e93668fd7d3114ee'
  says: the owner
  for:
  - whose
- id: ownercode
  code: '0x4696875e2e28d2ee896f6167e93668fd7d3114ee'
  is: empty
  says: the owner is an account with no code
  for:
  - whose
- id: ownernonce
  nonce: '0x4696875e2e28d2ee896f6167e93668fd7d3114ee'
  is: 148
  says: the owner has sent transactions
  for:
  - notes
- id: signernonce
  nonce: '0x8fe3d900086214fb71817be7f9c90fb6bf6fb819'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: ethout
  call: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  data: '0xf3fef3a30000000000000000000000004696875e2e28d2ee896f6167e93668fd7d3114ee00000000000000000000000000000000000000000000000000000000000003e7'
  from: '0x4696875e2e28d2ee896f6167e93668fd7d3114ee'
  is: 0x
  says: the owner withdraws the bot's 999 wei without a signature
  for:
  - whose
- id: tokout-usdt
  call: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  data: '0x061e37a300000000000000000000000000000000000000000000000000000000000000400000000000000000000000004696875e2e28d2ee896f6167e93668fd7d3114ee0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  from: '0x4696875e2e28d2ee896f6167e93668fd7d3114ee'
  reverts: true
  says: the owner's token withdrawal reverts for USDT today, before any change
  for:
  - what
- id: tokout-weth
  call: '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  data: '0x061e37a300000000000000000000000000000000000000000000000000000000000000400000000000000000000000004696875e2e28d2ee896f6167e93668fd7d3114ee0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  from: '0x4696875e2e28d2ee896f6167e93668fd7d3114ee'
  is: 0x
  says: the same owner call succeeds for WETH, so the USDT revert is USDT's own (no bool return), not EIP-8151's
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  is: '395209'
  says: the bot holds 0.395209 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe35f24470730f5a488da9721548c1ab0b65b53d5'
  is: '999'
  says: the bot holds 999 wei
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e35f2447-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified contract: its recovery has a fixed 3,000 gas and no update path, so the signed path
    dies after EIP-8151 (liveness); the 0.395209 USDT it holds is already stuck today because USDT returns no bool
    (the owner''s same call moves WETH), independent of the change. Re-rated MEDIUM to CRITICAL by the PQ-14 rule
    (candidate). The first refuter''s objection was applied; a second round agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 6000608060006001610bb8fa6106af57 STATICCALL address 1 with a literal 3,000 gas and revert on failure; the owner can set the signer but nothing sets the gas; empty EIP-1967 slot."
  claims: "c649be8dab47f632777410e9e426573dbea0f38b19f80797ce670e32fa55300b"
related: []
---

## What happens

This bot trades only on a signature from its stored key 0x8fe3...b819, checked with a 3,000-gas ecrecover. EIP-8151 raises the cost past 3,000, so signed calls revert and trading stops for good. It also holds 0.395209 USDT, already stuck today (USDT returns no bool), not an EIP-8151 effect.

## Evidence

- The [runtime code](https://etherscan.io/address/0xe35f24470730f5a488da9721548c1ab0b65b53d5#code) calls address 1 with a constant 3,000 gas and compares the result with the stored signer.

## Reviewer notes

### Mechanism

Unverified code. Function 0x8119c065 copies the signature into memory and STATICCALLs address 1 with a literal 3,000 gas (bytes 60006001610bb8fa at 0x699-0x6a0). On failure it jumps to the custom-error revert 0x898477d6 (code 0x320); on success it compares the returned address with slot 1 (code 0x321), checks a deadline (0x322) and that the caller is the address encoded in the signed data (0x323), then runs the encoded trade. Under EIP-8151 a successful recovery costs at least 3,200 gas, so the STATICCALL runs out of gas and every signed call reverts. The owner (slot 0, an account with no code) can set the signer (0x6c19e783), transfer ownership (0xf2fde38b), withdraw ETH (0xf3fef3a3, works at the block for its 999 wei) and withdraw tokens (0x061e37a3), but no function sets the gas, and the EIP-1967 slot is empty. The token withdrawal decodes a bool from transfer, which USDT does not return, so it reverts for the bot's USDT at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: no proxy slot; the owner-only setter 0x6c19e783 replaces the signer in slot 1, and the 3,000 gas is a PUSH2 constant.
- Ruled out: A direct path past the recovery: the caller check (CALLER at 0x6e7) comes after the STATICCALL and the signer comparison.
- Ruled out: Dropping the row: the bot still holds 0.395209 USDT and 999 wei at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
