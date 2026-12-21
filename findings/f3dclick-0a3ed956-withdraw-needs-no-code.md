---
id: f3dclick-0a3ed956-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  name: "F3DClick"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 23
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  source: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  file: "F3DClick.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  file: "F3DClick.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  file: "F3DClick.sol"
  lines:
  - 503
  - 505
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  file: "F3DClick.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  file: "F3DClick.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  data: "0x3ccfd60b"
  from: "0x700d7ccd114d988f0ceddfcc60dd8c3a2f7b49fb"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x700d7ccd114d988f0ceddfcc60dd8c3a2f7b49fb"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x700d7ccd114d988f0ceddfcc60dd8c3a2f7b49fb"
  is: 63
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x700d7ccd114d988f0ceddfcc60dd8c3a2f7b49fb"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 8143413674537193
  - 15000000000000
  says: "player 1 has 0.0082 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: determine-pid
  source: "0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3"
  file: "F3DClick.sol"
  line: 1169
  has: "_pID = PlayerBook.getPlayerID(msg.sender);"
  says: "the game asks the PlayerBook for a player's id only by calling getPlayerID with its own caller's address"
  for:
  - notes
- id: book-getplayerid
  selector: "0xf3681dfcc199123fafcd4e6e186f66c621ece3b1"
  fn: "getPlayerID(address)(uint256)"
  says: "the PlayerBook dispatches getPlayerID"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28c10-396e-70e6-ad1b-3bb34f4aa12d, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The candidate states what its checks show, and they hold at the block: isHuman (F3DClick.sol lines 216-217) gates withdraw (503-505), the only player payout (lines 535 and 564); every other send pays the operator's addresses only; the node calls agree. It stays a candidate on its open question: the PlayerBook's code is unverified everywhere, so the book's write discipline is not established here."
  claims: "ec2c16acf6e854235bb532d070c60c5347c08fc95bd5f7aafa7e10880c3bceaf"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS4, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked, player 1 (no code) succeeds, decompiled PlayerBook.getPlayerID binds only a fresh id (code/f9c4f1e6...)"
  claims: "877dd2e333a96bc7ec16491c7be9af3418492324c68d8eb75e9e323d2779a88c"
related: []
---

## What happens

F3DClick is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x0a3ed956f14d3c725f2a04117e2f25b12dd3dec3#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0x700d7ccd114d988f0ceddfcc60dd8c3a2f7b49fb), holding 0.0082 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 503-505) carries isHuman, which reads extcodesize of the caller (lines 216-217) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 535 and 564). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too. The address a vault pays comes only from determinePID, which asks the PlayerBook for an id with the caller's own address (F3DClick.sol line 1169), and from the PlayerBook's getPlayerID itself (decompiled, code/f9c4f1e6c89ab5c15c22621c314b8942797848c58ef7da836779cbc8c028143a.sol lines 202-210), which binds the address it is given only to a fresh id, never an existing one.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0x700d7ccd114d988f0ceddfcc60dd8c3a2f7b49fb), which has no code and has sent 63 transactions, it succeeds. Its vaults: 0.0082 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 7 players, 3 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: read; the game's verified source shows the writes above, and the PlayerBook's code is unverified everywhere, so the entry keeps its question.
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3653: the game only ever asks the PlayerBook for a player's own id with its own caller's address (F3DClick.sol line 1169), never an arbitrary one; heimdall 0.9.2 decompiled the PlayerBook (code/f9c4f1e6c89ab5c15c22621c314b8942797848c58ef7da836779cbc8c028143a.sol): getPlayerID writes the caller's address only when it holds no id yet (lines 202-210), and returns an existing id unchanged otherwise. The question closes.
