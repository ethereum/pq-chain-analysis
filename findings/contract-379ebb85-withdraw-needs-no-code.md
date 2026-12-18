---
id: contract-379ebb85-withdraw-needs-no-code
format: 2
title: Players who move their account to code can never withdraw from this betting game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then every payout function refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x379ebb850cb30cb5e50a351b6da437a00eaadc20"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xdfb3caaaf5a7be641e14e4acb1fdefb93a83327413bf2f9e6ff30900c8f360a3.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 199725
  whose: users
  basis: held
activity:
  txs_90d: 301
  last: 2026-12-04
impact: funds-locked
action: "Tell players to withdraw before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: humans-string
  bytecode: "0x379ebb850cb30cb5e50a351b6da437a00eaadc20"
  has: 736f7272792068756d616e73206f6e6c79
  says: the code carries the revert reason "sorry humans only"
  for: [what, evidence-1]
- id: withdraw-sel
  selector: "0x379ebb850cb30cb5e50a351b6da437a00eaadc20"
  fn: withdrawAll(uint256)
  says: the code has withdrawAll, the payout players call
  for: [what, evidence-1]
- id: caller-with-code
  call: "0x379ebb850cb30cb5e50a351b6da437a00eaadc20"
  data: "0x958e2d310000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: sorry humans only
  says: withdrawAll called from an address with code reverts at the gate
  for: [what, evidence-1, justification]
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: contract
  says: the caller of the previous check has code
  for: [evidence-1]
- id: caller-without-code
  call: "0x379ebb850cb30cb5e50a351b6da437a00eaadc20"
  data: "0x958e2d310000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0072819b8aabe3f5975453b0c44817c18535a59d"
  is: "0x"
  says: the same call from a player's address, which has no code, succeeds
  for: [evidence-1, justification, action]
- id: player-code
  code: "0x0072819b8aabe3f5975453b0c44817c18535a59d"
  is: empty
  says: the player's account has no code today
  for: [evidence-1]
- id: player-nonce
  nonce: "0x0072819b8aabe3f5975453b0c44817c18535a59d"
  is: 31
  says: the player's key has sent transactions
  for: [notes]
- id: paid-tx
  tx: "0x2a5e4e38fe8815610367c94e8f02bf95ebf334af2c5acfdff27bb487ce3bc53e"
  to: "0x379ebb850cb30cb5e50a351b6da437a00eaadc20"
  ok: true
  says: that player's withdrawAll succeeded in the window, paying ETH to the player
  for: [evidence-2, notes]
- id: playerbook
  storage: "0x379ebb850cb30cb5e50a351b6da437a00eaadc20"
  slot: 6
  is: "0x323a308c549eaedb79c52c5640f01f0ca3d3d0b7"
  says: the game's player book
  for: [notes]
- id: playerbook-only
  bytecode: "0x379ebb850cb30cb5e50a351b6da437a00eaadc20"
  has: 706c6179657220626f6f6b206f6e6c79
  says: the game takes player addresses only from the player book ("player book only")
  for: [notes, justification]
- id: register-once
  bytecode: "0x323a308c549eaedb79c52c5640f01f0ca3d3d0b7"
  has: 796f752063616e2774207265676973746572207477696365
  says: the player book registers an address once ("you can't register twice") and gives no id a new address
  for: [notes, justification]
- id: no-proxy
  storage: "0x379ebb850cb30cb5e50a351b6da437a00eaadc20"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the game is no EIP-1967 proxy, so its code is not replaced through one
  for: [action]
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawAll reverts \"sorry humans only\" for a caller with code and succeeds without; every transfer in the decompile pays msg.sender, and admin functions only set parameters"
  claims: "0b233669465ea8a9ed5dced075fa252b37e222c5f7e3e914c73155e4187ba1aa"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "93d6c8bc30884c27343f0057c5d28399398d6a11e88282949a7fc54b29e36250"
related: []
---

## What happens

This unverified betting game holds 139 ETH and pays players only through functions that refuse any caller with code. A player whose account moves to code can never withdraw again, and the game has no other way to pay it. No signature is checked, so neither amendment helps.

## Evidence

- In the [bytecode](https://etherscan.io/address/0x379ebb850cb30cb5e50a351b6da437a00eaadc20#code), withdrawAll and the other payouts (read from a decompile) require the caller to have no code; called from a contract, withdrawAll reverts with "sorry humans only".
- The same call from a [player](https://etherscan.io/address/0x0072819b8aabe3f5975453b0c44817c18535a59d) with no code succeeds, as [its withdrawal](https://etherscan.io/tx/0x2a5e4e38fe8815610367c94e8f02bf95ebf334af2c5acfdff27bb487ce3bc53e) did.

## Reviewer notes

### Mechanism

Read from a heimdall 0.9.2 decompile (code/0xdfb3....sol). withdrawAll (0x958e2d31), withdrawCommon, withdrawDT and
0xf2e7514c each require activation, `msg.sender.code.length == 0` and `msg.sender == tx.origin`, then pay `msg.sender`
by `transfer`. The tx.origin half passes a migrated account under EIP-8141; the code check refuses it for good once it
adopts code (an EIP-7702 delegation too, which its holder can clear). Players' ids come from the player book
0x323a...d0b7, which registers each address once and never moves an id to a new address. The admin functions
(checked through an isAdmin registry) set parameters and the profit contract; none sends ETH. No proxy, no owner.

### Checks

- Block 26,588,000: withdrawAll(0) from WETH reverts "sorry humans only"; from player 0x0072...a59d (no code, 31
  transactions) it succeeds. XATU: 301 calls in the 90 days to the block; the game paid 28.46 ETH to 298 players.
- Scaffold: 24,106 bytes, no proxy slots, not verified; 139.07 ETH + 1 priced token = $199,725.
- Whose (CPerezz:01a257ad): owed winnings and pots not yet won are both players' ETH, and both leave only through
  the gated payouts (no admin function sends ETH), so the split changes neither `whose` nor the rating.

### History

- 2026-12-09: filed from issue #204 (code-size gates) by parithosh:01a257ba-645f.
- 2026-12-09: CPerezz:01a257ad (task #674) settled the open question (the split does not change any claim) and
- 2026-12-18: rewritten for the amended EIP-8151.
  confirmed it.
