---
id: contract-04f6ffe4-rotate-signer-before-migrating
format: 2
title: Wrapped TIA signed trades stop if the signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Trades stop only if the signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  code: bytecode
  code_url: https://etherscan.io/address/0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x165ef6f726f02b6bc21ae25561d8d2dfc93dcd74'
value:
  usd: 330
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pause, set a new signer key with the owner's setter, and unpause before the signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: signer
  storage: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  slot: '0xa'
  is: '0x0000000000000000000000002c5a441c514d961aa21bd496de7453ef77af5b0d'
  says: slot 10 holds the signer key 0x2c5a441c514d961aa21bd496de7453ef77af5b0d
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x2c5a441c514d961aa21bd496de7453ef77af5b0d'
  is: empty
  says: the signer key's account has no code today
  for:
  - notes
- id: compare
  bytecode: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  has: 600a5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16
  says: the signed trade path loads the address in slot 10 and compares the recovered address with it
  for:
  - evidence-2
  - justification
  - what
- id: sign-error
  bytecode: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  has: 5349474e3a4552524f52
  says: the code holds the revert reason SIGN:ERROR used when the signer does not match
  for:
  - notes
- id: setter
  bytecode: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  has: 80600a5f6101000a815481
  says: the function behind selector 0x8589fafa writes its address argument to slot 10 after checking paused and
    the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-guard
  bytecode: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  has: '60066014905490610100'
  says: the paused flag in slot 6 is read by the setter and by pause()
  for:
  - action
- id: owner
  call: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  fn: owner()(address)
  is: '0x165ef6f726f02b6bc21ae25561d8d2dfc93dcd74'
  says: the owner is 0x165ef6f726f02b6bc21ae25561d8d2dfc93dcd74
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x165ef6f726f02b6bc21ae25561d8d2dfc93dcd74'
  min: 101
  says: the owner account has sent 101 transactions
  for:
  - action
  - justification
- id: unpaused
  call: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - action
- id: no-1271
  selector: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: buy-tx
  tx: '0xd9c3c994087c107c131d26836de77a334f7f517ace180aef06de90cbd40dfc3a'
  to: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  ok: true
  says: a signed purchase of the token with USDC succeeded
  for:
  - evidence-1
  - what
- id: sell-tx
  tx: '0x005282f570b592e2c83412d4d6cbaf398c83a0a78d3f17b5c57e1e0038110115'
  to: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  ok: true
  says: a signed sell-back of WTIA for USDC succeeded
  for:
  - what
- id: sell-selector
  bytecode: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  has: 6327c606be
  says: the sell-back function is in the code (PUSH4 in the dispatcher)
  for:
  - what
- id: eth-selector
  bytecode: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  has: 63b10485fd
  says: the payable signed buy-with-ETH function is in the code (PUSH4 in the dispatcher)
  for:
  - what
- id: usdc-then
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  is: 329920000
  at: 18837410
  says: USDC held the block after the last signed trade
  for:
  - what
- id: usdc-now
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  is: 329920000
  says: the same USDC held at the card's block
  for:
  - what
- id: wtia-then
  call: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  is: 249833676890279410736
  at: 18837410
  says: WTIA the contract held the block after the last signed trade
  for:
  - what
- id: wtia-now
  call: '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9'
  is: 249833676890279410736
  says: 'the same WTIA held at the card''s block: no trade since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04f6ffe4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card must say the contract is dormant: no signed trade and no state change since
    December 2023 (block 18,837,409), though the owner and signer could restart it.; what-1: the contract trades
    both ways (it also buys WTIA back for USDC and sells WTIA for ETH, all signed by the same key); the card should
    say signed buys and sell-backs stop. (the card was edited after this answer)'
- who: reader-36, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Wrapped TIA token that sells WTIA for USDC or ETH and buys it back for USDC, only
    on trades signed by one stored signer; the owner (a live key) can pause, replace the signer and unpause: INFORMATIONAL
    under PQ-17 (was LOW). Bytecode, so a candidate. Corrections after the refuter and the card check: What happens
    names each trade direction and says no signed trade has run since December 2023, with the refuter''s balance
    checks.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered address with slot 10 (0x2d0e, 0x2f68) on the USDC, ETH and sell-back paths; 0x8589fafa (owner, paused) rewrites slot 10; the owner is a live EOA"
  claims: "3638d7e56dfccde9ead4d972307d83e2def57a939818622af71de782cd40fff2"
related: []
---

## What happens

This Wrapped TIA token sells WTIA for USDC or ETH and buys it back for USDC, only on trades signed by one stored signer key; none has run since December 2023. If that key's account takes real code, signed trades fail until the owner replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- A [signed purchase](https://etherscan.io/tx/0xd9c3c994087c107c131d26836de77a334f7f517ace180aef06de90cbd40dfc3a) pays 1 USDC to the contract and receives its tokens.
- The [unverified code](https://etherscan.io/address/0x04f6ffe440b50d4170c836fcc59dff1ef6ca16a9#code) compares the recovered address with a stored signer that an owner-only function can replace while paused.

## Reviewer notes

### Mechanism

Unverified code. The signed trade (selector 0x049faa35, args token, amounts, salt, deadline, signature) hashes an EIP-712 struct (typehash at 0x27f5), recovers it through an OpenZeppelin-style ECDSA routine (0x27e2 -> 0x3c5c, staticcall to precompile 1), and compares the result with storage slot 10 at two sites (0x2d0e and 0x2f68); a mismatch reverts with SIGN:ERROR. Slot 10 holds 0x2c5a441c514d961aa21bd496de7453ef77af5b0d, an account with no code and nonce 0. The function at selector 0x8589fafa (dispatch 0x074f -> 0x1f11) requires paused() to be true (slot 6 byte 20, read at 0x1b29) and msg.sender to equal owner() (slot 5), then writes its address argument to slot 10 (0x1fd4-0x2013). pause() (0x8456cb59 -> 0x1d9e) requires not paused and the owner. At the block the contract is not paused and the owner is 0x165ef6f726f02b6bc21ae25561d8d2dfc93dcd74, an EOA with nonce 101. The purchase in tx 0xd9c3c994 moved 1 USDC from the buyer to the contract, and the contract sent WTIA to the buyer and a fee to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the scanner records no constant gas for the call (ec_gas_const empty), and no replay is listed for this code.
- Ruled out: an owner that cannot act: the owner is an EOA with 101 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
