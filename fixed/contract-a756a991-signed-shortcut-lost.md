---
id: contract-a756a991-signed-shortcut-lost
format: 2
title: Swap relayer users lose the gasless relay once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only the gasless relay; a user with real code can still swap directly on Uniswap.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa756a9919832ddafc0b4ae7f28e714359ec5d39b'
  code: bytecode
  code_url: https://etherscan.io/address/0xa756a9919832ddafc0b4ae7f28e714359ec5d39b#code
  proxy_of: '0xafa2c416bae9cae92bb57cb08ac5f145f594874a'
  copies: 2
  family: 658b31e4fadff78af1ba32f779dbb860
  upgradeable: 'yes'
  admin: '0xd8df286d10a1f63bbdd29f80e0f5f74205ba8e18'
value:
  usd: 1588
  whose: operator
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Tell users to finish pending signed swaps and revoke unneeded allowances before moving to real code.
evidence_level: executed
checks:
- id: r-today
  replay: '0x066b23b71d6e2721cdd035e952a74a409574ec96594bc8d56610fa2168be8cf7'
  run: today
  ok: true
  says: the signed swap succeeds today
  for:
  - action
  - evidence-1
- id: r-code
  replay: '0x066b23b71d6e2721cdd035e952a74a409574ec96594bc8d56610fa2168be8cf7'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signing user, the swap reverts under EIP-8151
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-deleg
  replay: '0x066b23b71d6e2721cdd035e952a74a409574ec96594bc8d56610fa2168be8cf7'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the user, the swap still succeeds
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x066b23b71d6e2721cdd035e952a74a409574ec96594bc8d56610fa2168be8cf7'
  to: '0xa756a9919832ddafc0b4ae7f28e714359ec5d39b'
  ok: true
  says: a relayer sent the user's signed swap straight to this address
  for:
  - what
- id: sel
  bytecode: '0xafa2c416bae9cae92bb57cb08ac5f145f594874a'
  has: 63119b7196
  says: the code dispatches the signed swap selector 0x119b7196
  for:
  - what
- id: sigstr
  bytecode: '0xafa2c416bae9cae92bb57cb08ac5f145f594874a'
  has: 4578616374496e3a20696e76616c6964207369676e61747572653a
  says: 'the swap reverts with ''ExactIn: invalid signature:'''
  for:
  - what
- id: no1271
  selector: '0xafa2c416bae9cae92bb57cb08ac5f145f594874a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: fee
  call: '0xa756a9919832ddafc0b4ae7f28e714359ec5d39b'
  fn: feeBalance(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '601496414'
  says: the contract keeps 601.5 USDC of fees
  for:
  - what
  - whose
- id: fee-usdc
  call: '0xa756a9919832ddafc0b4ae7f28e714359ec5d39b'
  fn: feeBalance(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '601496414'
  says: USDC fees recorded
  for:
  - notes
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa756a9919832ddafc0b4ae7f28e714359ec5d39b'
  is: '601496414'
  says: USDC held equals the fees
  for:
  - notes
- id: fee-usdt
  call: '0xa756a9919832ddafc0b4ae7f28e714359ec5d39b'
  fn: feeBalance(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '285446044'
  says: USDT fees recorded
  for:
  - notes
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa756a9919832ddafc0b4ae7f28e714359ec5d39b'
  is: '285446044'
  says: USDT held equals the fees
  for:
  - notes
- id: fee-weth
  call: '0xa756a9919832ddafc0b4ae7f28e714359ec5d39b'
  fn: feeBalance(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '186001761368261824'
  says: WETH fees recorded
  for:
  - notes
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa756a9919832ddafc0b4ae7f28e714359ec5d39b'
  is: '186001761368261824'
  says: WETH held equals the fees
  for:
  - notes
- id: router
  bytecode: '0xafa2c416bae9cae92bb57cb08ac5f145f594874a'
  has: 68b3465833fb72a70ecdf485e0e4c7bd8665fc45
  says: the code swaps through Uniswap's SwapRouter02
  for:
  - justification
  - what
- id: router-sel
  selector: '0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45'
  fn: exactInputSingle((address,address,uint24,address,uint256,uint256,uint160))
  says: SwapRouter02 offers a swap any caller makes with its own tokens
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
- who: r-a756a991, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap relayer: it swaps a user''s tokens through Uniswap SwapRouter02 (exactInputSingle)
    only on the user''s own ECDSA signature, sent by any relayer, and keeps a fee. There is no ERC-1271 path. The
    same exactInputSingle is open to any caller for its own tokens, so the user can do the same swap directly. Re-rated
    LOW -> INFORMATIONAL PQ-19, liveness, per the lead''s ruling on #874: relayers that hold none of the user''s
    funds are PQ-19. whose operator: every token held equals feeBalance, the owner''s fees. Candidate: the two path
    variants a0e8819a and ec597b54 were not run. History: filed in #1046 as PQ-16, re-opened and rewritten after
    the ruling; the second refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed swap 0x119b7196 checks ECDSA only (no 1271), fees equal balances, SwapRouter02 exactInputSingle stays direct: PQ-19 liveness per lead's #874 ruling"
  claims: "b936cd794ac2a6433c37009afd0bf49c455e3ce005bc44a0ab9cf041d3914cf5"
related: []
---

## What happens

The contract swaps a user's tokens on Uniswap on the user's ECDSA signature, sent by any relayer, and keeps a fee. A user whose account takes real code loses only the gasless relay; it can still swap directly on Uniswap. An EIP-7702 delegation keeps working.

## Evidence

- [A real signed swap](https://etherscan.io/tx/0x066b23b71d6e2721cdd035e952a74a409574ec96594bc8d56610fa2168be8cf7) reverts when the user's account has real code and succeeds with a delegation.

## Reviewer notes

### Mechanism

Unverified implementation 0xafa2c416 behind an ERC-1967 proxy. Selector 0x119b7196 takes tokenIn, tokenOut, the user's address, amounts, a deadline, a fee and (v, r, s); it reverts with 'ExactIn: Zero User Address', 'ExactIn: SignatureExpired' or 'ExactIn: invalid signature:', pulls tokenIn from the user by allowance and swaps. An ExactOut twin has the same checks. CALLER appears in the code only in the owner check (slot 0x33), so no function lets the user swap by calling it directly. The real transaction 0x066b23b7 (sent by a relayer, user 0x76255877) succeeds today and under EIP-8151 with a delegation, and reverts with real code at the user. The USDC it holds equals feeBalance(USDC): the operator's fees, not users' funds. Reader correction from the refuter: whose is operator: each token held (USDC, USDT, WETH) equals feeBalance(token), the owner's collected fees, which the owner withdraws through 0xad3b1b47; users' tokens never sit here (swaps pull from the user's wallet by allowance). Pattern per the lead's ruling on #874: PQ-19, since the relayer holds none of the user's funds and the swap stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the code.
- Ruled out: funds held for users: the USDC balance equals feeBalance(USDC), the owner's fees withdrawn by withdrawFees.
- Ruled out: code verification: the implementation is not verified on Etherscan (dossier) nor on Sourcify (no match on 2026-12-10).
- Ruled out: a direct call into this contract: CALLER is read only against the owner in slot 0x33; the direct path is the user's own swap on Uniswap SwapRouter02, which this code calls (constant 0x68b34658).

### Questions

- What do selectors 0xa0e8819a and 0xec597b54 do (they take a dynamic bytes argument, likely 1inch-routed swaps), and do they also need the user's signature?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
