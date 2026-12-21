---
id: fomo3dlong-d595d882-withdraw-needs-no-code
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
  address: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd595d8820179fffe4f4f31655e3ec49d87a10f95#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 176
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
  source: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  file: "FoMo3Dlong.sol"
  line: 284
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  file: "FoMo3Dlong.sol"
  line: 285
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  file: "FoMo3Dlong.sol"
  lines:
  - 571
  - 573
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  file: "FoMo3Dlong.sol"
  line: 603
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  file: "FoMo3Dlong.sol"
  line: 632
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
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
  call: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  data: "0x3ccfd60b"
  from: "0xaea6555a14181cc15f3ca38a99f277d241fc30f7"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xaea6555a14181cc15f3ca38a99f277d241fc30f7"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xaea6555a14181cc15f3ca38a99f277d241fc30f7"
  is: 7
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xaea6555a14181cc15f3ca38a99f277d241fc30f7"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 52176225675004
  - 69683153871092190
  - 0
  says: "player 7 has 0.0697 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: determine-pid
  source: "0xd595d8820179fffe4f4f31655e3ec49d87a10f95"
  file: "FoMo3Dlong.sol"
  line: 1261
  has: "_pID = PlayerBook.getPlayerID(msg.sender);"
  says: "the game asks the PlayerBook for a player's id only by calling getPlayerID with its own caller's address"
  for:
  - notes
- id: book-getplayerid
  selector: "0x973c83919836cca35dd0f4b2a50103e8f4b858cc"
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
  note: "tools/verify_card.py, another model, from --prepare: The candidate states what its checks show, and they hold at the block: isHuman (FoMo3Dlong.sol lines 284-285) gates withdraw (571-573), the only player payout (lines 603 and 632); every other send pays the operator's addresses only; the node calls agree. It stays a candidate on its open question: the PlayerBook's code is unverified everywhere, so the book's write discipline is not established here."
  claims: "dcdb28e0a18685420738b237ced5406ea0fdfe9fd85981ea8fe212ab915a0335"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS4, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked, player 7 (no code) succeeds, decompiled PlayerBook.getPlayerID binds only a fresh id (code/3dd83b49...)"
  claims: "9ae71ccfb68c58a8e142d75f18a378da4426059ccdea0e6250b9bca93a44fba9"
related: []
---

## What happens

FoMo3Dlong is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xd595d8820179fffe4f4f31655e3ec49d87a10f95#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0xaea6555a14181cc15f3ca38a99f277d241fc30f7), holding 0.0697 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 571-573) carries isHuman, which reads extcodesize of the caller (lines 284-285) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 603 and 632). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too. The address a vault pays comes only from determinePID, which asks the PlayerBook for an id with the caller's own address (FoMo3Dlong.sol line 1261), and from the PlayerBook's getPlayerID itself (decompiled, code/3dd83b49186d27c16cf2f6d09899b47bfa2770e64e357c26492186b49c858455.sol lines 226-233), which binds the address it is given only to a fresh id, never an existing one.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 7 (0xaea6555a14181cc15f3ca38a99f277d241fc30f7), which has no code and has sent 7 transactions, it succeeds. Its vaults: 0.0697 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 8 players, 4 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: read; the game's verified source shows the writes above, and the PlayerBook's code is unverified everywhere, so the entry keeps its question.
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3653: the game only ever asks the PlayerBook for a player's own id with its own caller's address (FoMo3Dlong.sol line 1261), never an arbitrary one; heimdall 0.9.2 decompiled the PlayerBook (code/3dd83b49186d27c16cf2f6d09899b47bfa2770e64e357c26492186b49c858455.sol): getPlayerID writes the caller's address only when it holds no id yet (lines 226-233), and returns an existing id unchanged otherwise. The question closes.
