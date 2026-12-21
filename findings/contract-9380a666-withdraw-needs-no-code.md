---
id: contract-9380a666-withdraw-needs-no-code
format: 2
title: Players who move their account to code can no longer take winnings here
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; its admin can still pay out the whole balance.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xf172c1d693365d996650e532eefb40ccad0a1233ddf56e024647ccb70d52f71a.sol
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x8c6b5792c04ce7948ea6e676faf3f80624667edb"
value:
  usd: 62182
  whose: users
  basis: held
activity:
  txs_90d: 76
  last: 2026-12-04
impact: liveness
action: Tell players to take their winnings before they move their accounts to code; the admin can pay out the rest.
evidence_level: onchain
checks:
- id: humans-string
  bytecode: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  has: 736f7272792068756d616e73206f6e6c79
  says: the code carries the revert reason "sorry humans only"
  for: [what, evidence-1]
- id: take-with-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  data: "0x159090bd"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: sorry humans only
  says: take called from an address with code reverts at the gate
  for: [what, evidence-1, justification]
- id: team-with-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  fn: take4Team()()
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: sorry humans only
  says: take4Team is gated the same way
  for: [what, evidence-1]
- id: angle-with-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  fn: take4Angle()()
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: sorry humans only
  says: take4Angle is gated the same way
  for: [what, evidence-1]
- id: parter-with-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  fn: take4Parter()()
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: sorry humans only
  says: take4Parter is gated the same way
  for: [what, evidence-1]
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: contract
  says: the caller of those checks has code
  for: [evidence-1]
- id: take-without-code
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  data: "0x159090bd"
  from: "0xec1ff72834fd25cfb3ea9381a739c36683164cc1"
  is: "0x"
  says: take from a player's address without code succeeds
  for: [evidence-1, justification]
- id: player-code
  code: "0xec1ff72834fd25cfb3ea9381a739c36683164cc1"
  is: empty
  says: that player has no code today
  for: [evidence-1]
- id: take-tx
  tx: "0x91e29e7b6bbd5d7b19ce104c63f471bc17be1d96b6557a65c3db3f1de0c8c37d"
  to: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  ok: true
  says: that player's take succeeded in the window and paid 0.03 ETH
  for: [evidence-2, notes]
- id: admin-slot
  storage: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  slot: 0
  is: "0x8c6b5792c04ce7948ea6e676faf3f80624667edb"
  says: the admin the code checks for its sweep
  for: [admin, notes]
- id: admin-sweep
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  data: "0x61011a07000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x8c6b5792c04ce7948ea6e676faf3f80624667edb"
  is: "0x"
  says: the admin can send the whole balance to any address
  for: [admin, justification, action, evidence-2]
- id: other-sweep
  call: "0x9380a66619b5f6ca17629054bfceda879db4268c"
  data: "0x61011a07000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: anyone else is refused
  for: [admin, evidence-2]
- id: admin-eoa
  code: "0x8c6b5792c04ce7948ea6e676faf3f80624667edb"
  is: empty
  says: the admin is an account without code
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257ad, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: take, take4Team, take4Angle and take4Parter revert 'sorry humans only' from a caller with code and succeed from a player without code; admin sweep from slot 0 checked"
  claims: "78b47c6acd69e4a541b15f0fbf89e507c6dca5b16d3db30e4439a27e6778ac79"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "01f2b88e4b8884a245658b2ede9b22ec0d84d63f5c0caaab0c78aa50770b39b1"
related: []
---

## What happens

This unverified game holds 43 ETH and pays winnings only through take functions that refuse any caller with code. A player whose account moves to code can no longer take them; only the admin, who can send out the whole balance, could pay it. No signature is checked, so neither amendment helps.

## Evidence

- In the [bytecode](https://etherscan.io/address/0x9380a66619b5f6ca17629054bfceda879db4268c#code), take, take4Team, take4Angle and take4Parter revert with "sorry humans only" when called from a contract, and succeed from a player without code.
- A [take](https://etherscan.io/tx/0x91e29e7b6bbd5d7b19ce104c63f471bc17be1d96b6557a65c3db3f1de0c8c37d) paid a player in the window; the [admin](https://etherscan.io/address/0x8c6b5792c04ce7948ea6e676faf3f80624667edb) can send the whole balance to any address.

## Reviewer notes

### Mechanism

Read from a heimdall 0.9.2 decompile (code/0xf172....sol). take (0x159090bd), take4Team, take4Angle, take4Parter
and buy require the caller to have no code; the take functions pay msg.sender by transfer. The code check refuses an
account that adopted code for good (an EIP-7702 delegation too, which its holder can clear). The admin in slot 0
(0x8c6b...7edb, no code, 3 transactions sent) can send the whole balance to any address (0x61011a07) or a chosen
amount (0xf673011d), so a migrated player depends on the admin: impact liveness, not locked funds.

### Checks

- Block 26,588,000: each take function from WETH reverts "sorry humans only"; take from three players without code
  succeeds (one is checked here); the sweep from the admin succeeds and reverts for others.
- XATU: 76 calls in the 90 days to the block; 1.45 ETH paid to 5 addresses.
- Scaffold: 22,511 bytes, no proxy slots, not verified; 43.30 ETH + 1 priced token = $62,182.
- No DELEGATECALL (CPerezz:01a257ad): the code's only 0xf4 byte is at pc 22,497, inside the trailing Swarm metadata
  hash (`a165627a7a72305820…`), not an instruction; with no upgrade function in the decompile, nothing replaces this
  code. `upgradeable` stays empty, as the scaffold left it.

### History

- 2026-12-09: filed from issue #204 (code-size gates) by parithosh:01a257ba-645f.
- 2026-12-09: CPerezz:01a257ad (task #674) answered the open question by disassembling the code; confirmed.
- 2026-12-18: rewritten for the amended EIP-8151.
