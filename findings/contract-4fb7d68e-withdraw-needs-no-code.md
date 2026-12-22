---
id: contract-4fb7d68e-withdraw-needs-no-code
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
  address: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4fb7d68e0116f35ade131b6535b2db1027bf7650#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 122222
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
  bytecode: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  has: "61646472206572726f72"
  says: "the runtime code carries the revert reason addr error"
  for:
  - evidence-1
- id: payout-selector
  selector: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  data: "0x3ccfd60b"
  from: "0x3c2eef3071895125fda093933bd09f337ac2afe5"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  data: "0x3ccfd60b"
  from: "0x3c2eef3071895125fda093933bd09f337ac2afe5"
  override:
    "0x3c2eef3071895125fda093933bd09f337ac2afe5":
      code: "0x00"
  reverts_with: "addr error"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0x3c2eef3071895125fda093933bd09f337ac2afe5"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x3c2eef3071895125fda093933bd09f337ac2afe5"
  is: 65
  says: "the user's key has sent transactions"
  for:
  - notes
- id: user-pid
  call: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  data: "0xbc5b89b30000000000000000000000003c2eef3071895125fda093933bd09f337ac2afe5"
  is: "0x000000000000000000000000000000000000000000000000000000000000003f"
  says: "the user is player 63 (the game's own address-to-player-id lookup)"
  for:
  - evidence-2
  - notes
- id: user-struct
  call: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  data: "0xb81d3c0a000000000000000000000000000000000000000000000000000000000000003f"
  is: "0x0000000000000000000000003c2eef3071895125fda093933bd09f337ac2afe56139300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000033c38ea6c76a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000003a"
  says: "player 63's own record (player_(63)) is this holder's address and carries a nonzero credited field, which withdraw requires positive"
  for:
  - evidence-2
  - whose
  - notes
- id: caller-7702-code
  call: "0x4fb7d68e0116f35ade131b6535b2db1027bf7650"
  data: "0x3ccfd60b"
  from: "0x3c2eef3071895125fda093933bd09f337ac2afe5"
  override:
    "0x3c2eef3071895125fda093933bd09f337ac2afe5":
      code: "0xef0100aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  reverts_with: "addr error"
  says: "the same call reverts at the code-size check when the account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS2, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: the gate reads EXTCODESIZE of CALLER and reverts \"addr error\" (not tx.origin); withdraw succeeds from the user's own address, reverts with a byte of code and with an EIP-7702 designator; the holder's own player record (found through the game's own address-to-id lookup) carries a nonzero credited field that withdraw requires positive, backing whose: users. No other finding is filed for this contract."
  claims: "ec8ba63d9b4d8e9d8c778bb4459182ab927f02edbef4314c4f86762983d50c55"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS2, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: the gate reads EXTCODESIZE of CALLER and reverts \"addr error\" (not tx.origin); withdraw succeeds from the user's own address, reverts with a byte of code and with an EIP-7702 designator; the holder's own player record (found through the game's own address-to-id lookup) carries a nonzero credited field that withdraw requires positive, backing whose: users. No other finding is filed for this contract."
  claims: "4e49b7cd9033f7848618ea320b276fe532bd4de66fcee503bc0a08cbf98fcdc3"
related: []
---

## What happens

This unverified game pays players their winnings in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x4fb7d68e0116f35ade131b6535b2db1027bf7650#code) reads the caller's code size and carries the revert reason "addr error".
- [This user](https://etherscan.io/address/0x3c2eef3071895125fda093933bd09f337ac2afe5) calls withdraw successfully today; with code on the same account the call reverts with "addr error".

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "addr error" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0x3c2eef3071895125fda093933bd09f337ac2afe5 (no code, 65 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "addr error".

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-20: confirmed by a second reader. Read every selector of the decompiled code (33 total): the resolved ones match the standard permissionless FoMo3D-fork public ABI (buyStone, team/game getters); the unresolved non-view ones were each read in full and are a manager-gated single-word setter (`0x7092dd3b`, no recipient, no external call), two player name-registration functions (`0x80943ba3`, `0xa84c310f`, which only assign a new player id and name, no value), and a round/team bookkeeping update (`0x62b0b151`, storage only). None sends ETH to anyone but withdraw's own caller. Read the holder's own player record (`player_(63)`, via the game's own address-to-id lookup) to back `whose: users`. Added a state override giving the caller's account an EIP-7702 designator: the call reverts like the one-byte override already in the card.
