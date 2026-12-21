---
id: contract-83386657-withdraw-needs-no-code
format: 2
title: "Users who move their account to code can never call gameReward here"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a user moves its account to code; then gameReward, a payout to the caller, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x8338665757e402f16fe27c11e86c678ad3dbf687"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8338665757e402f16fe27c11e86c678ad3dbf687#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe411873db0ee01ff128bcae1c593c84e589718aa"
value:
  usd: 3009
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell users to call gameReward before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x8338665757e402f16fe27c11e86c678ad3dbf687"
  has: "3390506000813b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x8338665757e402f16fe27c11e86c678ad3dbf687"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: payout-selector
  selector: "0x8338665757e402f16fe27c11e86c678ad3dbf687"
  fn: "gameReward()"
  says: "the contract has gameReward"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x8338665757e402f16fe27c11e86c678ad3dbf687"
  data: "0xbf3308de"
  from: "0x64debec2af708d2f8453b2e24162e631141748ca"
  is: "0x"
  says: "gameReward called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: caller-given-code
  call: "0x8338665757e402f16fe27c11e86c678ad3dbf687"
  data: "0xbf3308de"
  from: "0x64debec2af708d2f8453b2e24162e631141748ca"
  override:
    "0x64debec2af708d2f8453b2e24162e631141748ca":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0x64debec2af708d2f8453b2e24162e631141748ca"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x64debec2af708d2f8453b2e24162e631141748ca"
  is: 126
  says: "the user's key has sent transactions"
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gameReward is the sole ether-paying function and is itself code-size gated; the admin setters move no value"
  claims: "22419a3fcf5b6b57b97228091d216fbeec923bd0fdb2415104f5d95feabfc331"
related: []
---

## What happens

This unverified game pays the caller its reward in gameReward. gameReward refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8338665757e402f16fe27c11e86c678ad3dbf687#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This user](https://etherscan.io/address/0x64debec2af708d2f8453b2e24162e631141748ca) calls gameReward successfully today; with code on the same account the call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. gameReward (0xbf3308de) checks EXTCODESIZE of CALLER (3390506000813b) and reverts with "sorry humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: gameReward from 0x64debec2af708d2f8453b2e24162e631141748ca (no code, 126 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "sorry humans only".

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude, Anthropic). Read from its decompilation: gameReward is the only function that transfers ether, and it carries the same code-size gate ("sorry humans only") as its own first check; transferDevship and setContractAddress are owner-gated address setters with no value movement. No other function sends ether.
