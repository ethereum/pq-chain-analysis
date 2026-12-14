---
id: contract-47eff23a-rotate-signer-before-migrating
format: 2
title: LP withdrawals stop if this router's signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner, a live account, can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  code: bytecode
  code_url: https://etherscan.io/address/0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31#code
  copies: 1
  admin: '0x65f84cc4d0bb1309d180907e1a41411dcd44ba68'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner from the owner account before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: sig-real
  call: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  data: '0xffc67780000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b783fb8eb135e354aace7224ed0341ad076f396d09cc9d8506364c8b23c57dd6a46acabc4dfe7c7d84f9be010515329d2b7bc71e4c22d1dd3419705a8d06e08ec'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: invalid signature
  says: removeLiquidity with a signature from a key other than the stored signer reverts with invalid signature
  for:
  - evidence-1
  - what
- id: sig-key
  call: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  data: '0xffc67780000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b783fb8eb135e354aace7224ed0341ad076f396d09cc9d8506364c8b23c57dd6a46acabc4dfe7c7d84f9be010515329d2b7bc71e4c22d1dd3419705a8d06e08ec'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'Swap: INSUFFICIENT_LIQUIDITY_BURNED'
  says: with a test key in slot 4 the same call passes the signature check and reaches the pair's burn
  for:
  - evidence-1
  - what
- id: eth-path
  call: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  data: '0x8fac6d60000000000000000000000000cedefe438860d2789da6419b3a19cece2a41038d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: invalid signature
  says: removeLiquidityETH also reverts with invalid signature without the signer's signature
  for:
  - evidence-1
  - what
- id: owner-bad
  call: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  data: '0x8fac6d60000000000000000000000000cedefe438860d2789da6419b3a19cece2a41038d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x65f84cc4d0bb1309d180907e1a41411dcd44ba68'
  reverts_with: invalid signature
  says: 'the owner gets no bypass: its removal without the signer''s signature reverts too'
  for:
  - what
- id: signer
  storage: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  slot: 4
  is: '0xb85dc1eac7ef8d31b87580da29479a2a90e56119'
  says: the stored signer key is 0xb85dc1eac7ef8d31b87580da29479a2a90e56119
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xb85dc1eac7ef8d31b87580da29479a2a90e56119'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: verify-eq
  bytecode: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  has: 600454919250906001600160a01b0316613ec882886142c0565b6001600160a01b031614
  says: the verifier loads slot 4 and compares it with the address the recovery returns, with no other branch
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: ecrec-gas
  bytecode: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  has: 81039080840390855afa
  says: the recovery call forwards all remaining gas (GAS before STATICCALL), no fixed amount
  for:
  - notes
- id: rotate-sel
  selector: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  fn: changeSigner(address)
  says: the code has changeSigner(address)
  for:
  - action
  - evidence-2
- id: rotate-store
  bytecode: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  has: 600480546001600160a01b0383166001600160a01b03199091168117909155
  says: changeSigner writes its argument into slot 4, the signer slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-owner
  call: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  data: '0xaad2b723000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x65f84cc4d0bb1309d180907e1a41411dcd44ba68'
  is: 0x
  says: the owner can call changeSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  data: '0xaad2b723000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else calling changeSigner is refused
  for:
  - evidence-2
- id: owner
  call: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  fn: owner()(address)
  is: '0x65f84cc4d0bb1309d180907e1a41411dcd44ba68'
  says: the owner is 0x65f84cc4d0bb1309d180907e1a41411dcd44ba68
  for:
  - action
  - evidence-2
  - whose
- id: owner-code
  code: '0x65f84cc4d0bb1309d180907e1a41411dcd44ba68'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x65f84cc4d0bb1309d180907e1a41411dcd44ba68'
  is: 10
  says: the owner has sent 10 transactions
  for:
  - evidence-2
- id: pair-router
  call: '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  fn: router()(address)
  is: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  says: pair 0x4c99 names this contract as its router
  for:
  - evidence-3
  - what
- id: pair-burn
  call: '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  fn: burn(address)(uint256,uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only Router!
  says: the pair refuses burn from any caller but its router
  for:
  - evidence-3
  - what
- id: pair-burn-router
  call: '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  fn: burn(address)(uint256,uint256)
  args:
  - '0x65f84cc4d0bb1309d180907e1a41411dcd44ba68'
  from: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  reverts_with: 'Swap: INSUFFICIENT_LIQUIDITY_BURNED'
  says: a burn from the router passes the router check
  for:
  - evidence-3
  - what
- id: pair-supply
  call: '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  fn: totalSupply()(uint256)
  is: 1000000
  says: the pair has 1,000,000 LP tokens
  for:
  - evidence-3
- id: pair-zero
  call: '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: 1,000 of them are locked at the zero address, so 999,000 belong to others
  for:
  - evidence-3
- id: pair-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  is: 1003820
  says: the pair holds 1.00382 USDC
  for:
  - evidence-3
- id: pair-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  is: 1001850
  says: the pair holds 1.00185 USDT
  for:
  - evidence-3
- id: nonce3
  call: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  data: '0xf8e08389'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signature nonce the signed message includes stands at 3
  for:
  - notes
- id: pair1-supply
  call: '0x1c49560272bbe7c2a9ab1e11485c5feddff71186'
  fn: totalSupply()(uint256)
  is: 1000
  says: pair 0x1c49560272bbe7c2a9ab1e11485c5feddff71186 has 1,000 LP tokens
  for:
  - notes
- id: pair1-zero
  call: '0x1c49560272bbe7c2a9ab1e11485c5feddff71186'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 LP tokens of pair 0x1c49560272bbe7c2a9ab1e11485c5feddff71186 are locked at the zero address
  for:
  - notes
- id: pair1-router
  call: '0x1c49560272bbe7c2a9ab1e11485c5feddff71186'
  fn: router()(address)
  is: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  says: pair 0x1c49560272bbe7c2a9ab1e11485c5feddff71186 names this contract as its router
  for:
  - notes
- id: pair2-supply
  call: '0x6944b58077ed55db60492a2b7f12a007ee35cbc5'
  fn: totalSupply()(uint256)
  is: 1000
  says: pair 0x6944b58077ed55db60492a2b7f12a007ee35cbc5 has 1,000 LP tokens
  for:
  - notes
- id: pair2-zero
  call: '0x6944b58077ed55db60492a2b7f12a007ee35cbc5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 LP tokens of pair 0x6944b58077ed55db60492a2b7f12a007ee35cbc5 are locked at the zero address
  for:
  - notes
- id: pair2-router
  call: '0x6944b58077ed55db60492a2b7f12a007ee35cbc5'
  fn: router()(address)
  is: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  says: pair 0x6944b58077ed55db60492a2b7f12a007ee35cbc5 names this contract as its router
  for:
  - notes
- id: pair3-supply
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: totalSupply()(uint256)
  is: 1000
  says: pair 0x0f197ad4e350e0c7805821d41ee5aa51acf6559e has 1,000 LP tokens
  for:
  - notes
- id: pair3-zero
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 LP tokens of pair 0x0f197ad4e350e0c7805821d41ee5aa51acf6559e are locked at the zero address
  for:
  - notes
- id: pair3-router
  call: '0x0f197ad4e350e0c7805821d41ee5aa51acf6559e'
  fn: router()(address)
  is: '0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31'
  says: pair 0x0f197ad4e350e0c7805821d41ee5aa51acf6559e names this contract as its router
  for:
  - notes
- id: lp-mint
  logs: '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 17292104
  to: 17292104
  has: 358506b4c5c441873ade429c5a2be777578e2c6f
  says: the pair's first mint sent its LP units to 0x3585…2c6f
  for:
  - whose
- id: lp-only
  logs: '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 17292105
  count: 0
  says: no LP token moved after that mint, to the block
  for:
  - whose
- id: lp-holder
  call: '0x4c99383a447ea90a55c3e776636d792a2f36de16'
  fn: balanceOf(address)(uint256)
  args:
  - '0x358506b4c5c441873ade429c5a2be777578e2c6f'
  is: 999000
  says: 0x3585…2c6f holds all LP units the first mint gave out (999000 base units)
  for:
  - whose
- id: lp-holder-eoa
  code: '0x358506b4c5c441873ade429c5a2be777578e2c6f'
  is: empty
  says: the LP holder is an account without code
  for:
  - whose
- id: lp-holder-nonce
  nonce: '0x358506b4c5c441873ade429c5a2be777578e2c6f'
  min: 957
  says: the LP holder has sent 957 transactions; it is not the owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-47eff23a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap router (judged from bytecode, so a candidate): removeLiquidity and removeLiquidityETH
    need an EIP-712 ECDSA signature from the one signer key in slot 4 (0xb85d, no code), and its pairs burn only
    for the router, so every withdrawal needs that key. The owner 0x65f8 (no code, 10 transactions) can call changeSigner.
    Live at the block. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed (27 checks re-run, bytecode read).
    Reader''s correction after the refuter: answered the author''s question on pair 0x4c99''s LP holder from its
    Transfer logs. 0x3585 (no code, 957 transactions, not the owner) received all 999,000 LP tokens at the first
    mint, and none moved since. whose set to users; checks lp-mint, lp-only, lp-holder, lp-holder-eoa and lp-holder-nonce
    added. The signer-key holder question was dropped: the notice does not depend on it.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks confirm live signer-gated LP withdrawals, router-only pair burns, and owner-only signer rotation; PQ-17 fits and no duplicate is filed."
  claims: "6d0ce03ed160f114ecf279778b8703d8eb9398d7633bde637b654d1c090c20e4"
related: []
---

## What happens

This swap router removes liquidity only with an ECDSA signature from one stored signer key, and its pairs burn liquidity only for the router. If the signer's account takes real code, withdrawals fail until the owner swaps the key; an EIP-7702 delegation keeps working.

## Evidence

- [removeLiquidity](https://etherscan.io/address/0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31#code) reverts "invalid signature" unless the stored signer signs; with a test key stored as signer, the same call reaches the pair's burn.
- [changeSigner](https://etherscan.io/address/0x47eff23aa0fd0fb5fbdbdc4217a501c4078b3c31#code) replaces the signer and only the owner can call it; the owner is an account without code that has sent 10 transactions.
- [Pair 0x4c99](https://etherscan.io/address/0x4c99383a447ea90a55c3e776636d792a2f36de16) burns only for this router and holds about 1 USDC and 1 USDT behind 999,000 LP tokens.

## Reviewer notes

### Mechanism

removeLiquidity (0xffc67780) and removeLiquidityETH (0x8fac6d60) take a signature as their last argument. After the deadline check, the router asks the factory for the pair and builds an EIP-712 digest of the caller, the pair and a global nonce, under the domain "LP TOKEN", version 1, chain 1, with the pair as verifying contract. It recovers the address with ecrecover, forwarding all gas, and requires it to equal the signer in slot 4, else it reverts "invalid signature". On a match it raises the nonce, moves the caller's LP tokens to the pair and calls the pair's burn. The pair accepts burn only from its router, so this signature gates every withdrawal from the pair. The signer is 0xb85dc1eac7ef8d31b87580da29479a2a90e56119, an account without code. changeSigner (0xaad2b723), owner only, writes slot 4; the owner 0x65f84cc4d0bb1309d180907e1a41411dcd44ba68 is an account without code that has sent 10 transactions. The signed path is live at the block: the signer is set, nothing pauses it, and a call signed by the key in slot 4 reaches the pair's burn. Pair 0x4c99383a447ea90a55c3e776636d792a2f36de16 has 999,000 LP tokens outside the zero address, backed by about 1 USDC and 1 USDT. Pair 0x4c99's 999,000 LP tokens went at its first mint (block 17,292,104) to 0x358506b4c5c441873ade429c5a2be777578e2c6f, an account without code that is not the owner, and none moved since.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the verifier compares the recovered address with slot 4 only, and the code has no ERC-1271 selector.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas.
- Ruled out: an owner bypass: a removal sent by the owner without the signer's signature also reverts with invalid signature.
- Ruled out: a direct burn at the pair: the pair refuses burn from any caller but this router.
- Ruled out: a closed or dormant path: the signer is set to an account without code and a call signed by the key in slot 4 reaches the pair's burn.
- Ruled out: funds behind the other three pairs that name this router: each has only the 1,000 LP tokens locked at the zero address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
