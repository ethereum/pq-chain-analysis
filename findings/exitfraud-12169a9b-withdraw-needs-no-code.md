---
id: exitfraud-12169a9b-withdraw-needs-no-code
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
  address: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  name: "ExitFraud"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 242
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
  source: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  file: "ExitFraud.sol"
  line: 209
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  file: "ExitFraud.sol"
  line: 210
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  file: "ExitFraud.sol"
  lines:
  - 496
  - 498
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  file: "ExitFraud.sol"
  line: 528
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  file: "ExitFraud.sol"
  line: 557
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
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
  call: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  data: "0x3ccfd60b"
  from: "0xd6bdf795a714140a9739615b2e05d76d075b606d"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xd6bdf795a714140a9739615b2e05d76d075b606d"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xd6bdf795a714140a9739615b2e05d76d075b606d"
  is: 13
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd6bdf795a714140a9739615b2e05d76d075b606d"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 75991966873029402
  - 0
  says: "player 3 has 0.0760 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: determine-pid
  source: "0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f"
  file: "ExitFraud.sol"
  line: 1162
  has: "_pID = PlayerBook.getPlayerID(msg.sender);"
  says: "the game asks the PlayerBook for a player's id only by calling getPlayerID with its own caller's address"
  for:
  - notes
- id: book-getplayerid
  selector: "0x5f62d3685b9f420c6e87549c92cf6f91af018297"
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
  note: "tools/verify_card.py, another model, from --prepare: The candidate states what its checks show, and they hold at the block: isHuman (ExitFraud.sol lines 209-210) gates withdraw (496-498), the only player payout (lines 528 and 557); every other send pays the operator's addresses only; the node calls agree. It stays a candidate on its open question: the PlayerBook's code is unverified everywhere, so the book's write discipline is not established here."
  claims: "882ef4724982c180e734fa72c6901b475a2852c3a26387ef9215e39d2b972364"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS4, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked, player 3 (no code) succeeds, decompiled PlayerBook.getPlayerID binds only a fresh id (code/6bbf7104...)"
  claims: "51f383861a5ad078152011a4f86ef24588babedc3bd29b64300e4c5dfab12850"
related: []
---

## What happens

ExitFraud is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x12169a9b82f2eb2fb1f2ae2f840eadc6b5e1644f#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0xd6bdf795a714140a9739615b2e05d76d075b606d), holding 0.0760 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 496-498) carries isHuman, which reads extcodesize of the caller (lines 209-210) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 528 and 557). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too. The address a vault pays comes only from determinePID, which asks the PlayerBook for an id with the caller's own address (ExitFraud.sol line 1162), and from the PlayerBook's getPlayerID itself (decompiled, code/6bbf710492e5fcacd768a74dff33d64db773594c9c79200364470b10d7533c49.sol lines 130-137), which binds the address it is given only to a fresh id, never an existing one.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 3 (0xd6bdf795a714140a9739615b2e05d76d075b606d), which has no code and has sent 13 transactions, it succeeds. Its vaults: 0.0760 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 10 players, 5 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: read; the game's verified source shows the writes above, and the PlayerBook's code is unverified everywhere, so the entry keeps its question.
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3653: the game only ever asks the PlayerBook for a player's own id with its own caller's address (ExitFraud.sol line 1162), never an arbitrary one; heimdall 0.9.2 decompiled the PlayerBook (code/6bbf710492e5fcacd768a74dff33d64db773594c9c79200364470b10d7533c49.sol): getPlayerID writes the caller's address only when it holds no id yet (lines 130-137), and returns an existing id unchanged otherwise. The question closes.
