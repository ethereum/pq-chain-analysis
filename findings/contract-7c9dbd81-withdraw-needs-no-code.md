---
id: contract-7c9dbd81-withdraw-needs-no-code
format: 2
title: "Users who move their account to code can never call withdraw here"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a user moves its account to code; then withdraw, a payout to the caller, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x7c9dbd81f867e0ab59b51cf710223f99791620a1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7c9dbd81f867e0ab59b51cf710223f99791620a1#code
  proxy_of:
  copies: 2
  family: '0xe9c479af661bdaf6e5cc02bef0c246582eada33c23937b6d03995f888eda70bc'
  upgradeable: "no"
  admin: "0x076a5e1c1ce3165020324dd03014ec99d05d911d"
value:
  usd: 405
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell users to call withdraw before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x7c9dbd81f867e0ab59b51cf710223f99791620a1"
  has: "339150813b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x7c9dbd81f867e0ab59b51cf710223f99791620a1"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-selector
  selector: "0x7c9dbd81f867e0ab59b51cf710223f99791620a1"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x7c9dbd81f867e0ab59b51cf710223f99791620a1"
  data: "0x3ccfd60b"
  from: "0x2fe8e10633eae71b503c60180c4190710a132237"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x7c9dbd81f867e0ab59b51cf710223f99791620a1"
  data: "0x3ccfd60b"
  from: "0x2fe8e10633eae71b503c60180c4190710a132237"
  override:
    "0x2fe8e10633eae71b503c60180c4190710a132237":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0x2fe8e10633eae71b503c60180c4190710a132237"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x2fe8e10633eae71b503c60180c4190710a132237"
  is: 5838
  says: "the user's key has sent transactions"
  for:
  - notes
- id: holder-claim
  call: "0x7c9dbd81f867e0ab59b51cf710223f99791620a1"
  data: "0x4c54e1b50000000000000000000000002fe8e10633eae71b503c60180c4190710a132237"
  is: "0x00000000000000000000000000000000000000000000000005f7aab8c56b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000482e1b992789d6c5e300000000000000000000000000000000000000000000000000a8c0ff92d4bd380000000000000000000000000000000000000000000000000000000000000022"

  says: "the player's record holds balance fields beside its address (the game's records, raw)"
  for:
  - whose
  - evidence-2
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28a8f-bfdb-70f6-81d3-423825400cd4, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: withdraw is the game's only ether-out to a player, the owner's win credits balances without moving ether, and a holder's call succeeds and reverts with code on the same account."
  claims: "c1d332578e1e994bf4addb37b9c447f60f8f9d44590a2ba512463e03f9c30db3"
related: []
---

## What happens

This unverified game pays the caller in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x7c9dbd81f867e0ab59b51cf710223f99791620a1#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0x2fe8e10633eae71b503c60180c4190710a132237) holds a claim here and calls withdraw successfully today; with code on the same account the call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (339150813b) and reverts with "sorry humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0x2fe8e10633eae71b503c60180c4190710a132237 (no code, 5838 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "sorry humans only". Its record in the game holds balance fields beside its address. The same runtime code runs at 0x6cce1f9f2001ebbd3ede646d36513edd4ad37539 too (keccak of eth_getCode at the block).
- Other paths: the decompiled code gates the payout on the caller having no code. The owner-only win(address[]) credits winners' balances from the pot and moves no ether, transferOwnership changes only the owner, and buys credit shares and pay no caller. So the owner cannot pay a player out; what the game holds is its players' balances and the pot, which the owner's win credits to winners — still players (whose: users).

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-18: confirmed; the game's record of what it owes this player and the owner functions were read.
- 2026-12-24: copies list published (#3670).
