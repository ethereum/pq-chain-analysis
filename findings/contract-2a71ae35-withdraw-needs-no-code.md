---
id: contract-2a71ae35-withdraw-needs-no-code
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
  address: "0x2a71ae354d82c16233416e96374ef324b12a5646"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2a71ae354d82c16233416e96374ef324b12a5646#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2239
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
  bytecode: "0x2a71ae354d82c16233416e96374ef324b12a5646"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x2a71ae354d82c16233416e96374ef324b12a5646"
  has: "4e6f742048756d616e"
  says: "the runtime code carries the revert reason Not Human"
  for:
  - evidence-1
- id: payout-selector
  selector: "0x2a71ae354d82c16233416e96374ef324b12a5646"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x2a71ae354d82c16233416e96374ef324b12a5646"
  data: "0x3ccfd60b"
  from: "0xa68921f7d35db203c78e0611f27a7c9131222a98"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x2a71ae354d82c16233416e96374ef324b12a5646"
  data: "0x3ccfd60b"
  from: "0xa68921f7d35db203c78e0611f27a7c9131222a98"
  override:
    "0xa68921f7d35db203c78e0611f27a7c9131222a98":
      code: "0x00"
  reverts_with: "Not Human"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0xa68921f7d35db203c78e0611f27a7c9131222a98"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0xa68921f7d35db203c78e0611f27a7c9131222a98"
  is: 18
  says: "the user's key has sent transactions"
  for:
  - notes
- id: user-balance-1
  call: "0x2a71ae354d82c16233416e96374ef324b12a5646"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa68921f7d35db203c78e0611f27a7c9131222a98"
  is: 19
  says: "the user is player 19"
  for:
  - evidence-2
  - notes
- id: user-balance-2
  call: "0x2a71ae354d82c16233416e96374ef324b12a5646"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 19
  is:
  - 50366346184825666
  - 357031444833613425
  - 0
  says: "player 19 has 0.4074 ETH in its vaults"
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the gate, revert reason and withdraw selector are in the code; modCEOAddress/modCFOAddress move no ether"
  claims: "6cc55338b0cef44f3fa35338457460712477b43d2f516dde7f884fafdc569f3f"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2a71ae354d82c16233416e96374ef324b12a5646#code) reads the caller's code size and carries the revert reason "Not Human".
- [This user](https://etherscan.io/address/0xa68921f7d35db203c78e0611f27a7c9131222a98) calls withdraw successfully today; with code on the same account the call reverts with "Not Human". It holds 0.4074 ETH in its vaults.

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "Not Human" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0xa68921f7d35db203c78e0611f27a7c9131222a98 (no code, 18 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "Not Human".

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude, Anthropic). Read from its decompilation: modCEOAddress and modCFOAddress only change which address the ceo/cfo roles point to, no ether moves; this is the standard FoMo3D Long template otherwise (buyXaddr, buyXid, buyXname, reLoadX*, withdraw), with no owner sweep and no second payout function.
