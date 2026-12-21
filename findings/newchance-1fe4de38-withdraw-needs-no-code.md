---
id: newchance-1fe4de38-withdraw-needs-no-code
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
  address: "0x1fe4de38647778255a47060769942c360fbc5b71"
  name: "NewChance"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1fe4de38647778255a47060769942c360fbc5b71#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 30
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
  source: "0x1fe4de38647778255a47060769942c360fbc5b71"
  file: "NewChance.sol"
  line: 209
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x1fe4de38647778255a47060769942c360fbc5b71"
  file: "NewChance.sol"
  line: 210
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x1fe4de38647778255a47060769942c360fbc5b71"
  file: "NewChance.sol"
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
  source: "0x1fe4de38647778255a47060769942c360fbc5b71"
  file: "NewChance.sol"
  line: 528
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x1fe4de38647778255a47060769942c360fbc5b71"
  file: "NewChance.sol"
  line: 557
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x1fe4de38647778255a47060769942c360fbc5b71"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x1fe4de38647778255a47060769942c360fbc5b71"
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
  call: "0x1fe4de38647778255a47060769942c360fbc5b71"
  data: "0x3ccfd60b"
  from: "0xd43e7df27a3dd2c9cb52c453d588063493fc6861"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xd43e7df27a3dd2c9cb52c453d588063493fc6861"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xd43e7df27a3dd2c9cb52c453d588063493fc6861"
  is: 35
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x1fe4de38647778255a47060769942c360fbc5b71"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd43e7df27a3dd2c9cb52c453d588063493fc6861"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x1fe4de38647778255a47060769942c360fbc5b71"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 17760000000000
  - 17642929062500097
  - 0
  says: "player 3 has 0.0177 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: determine-pid
  source: "0x1fe4de38647778255a47060769942c360fbc5b71"
  file: "NewChance.sol"
  line: 1162
  has: "_pID = PlayerBook.getPlayerID(msg.sender);"
  says: "the game asks the PlayerBook for a player's id only by calling getPlayerID with its own caller's address"
  for:
  - notes
- id: book-getplayerid
  selector: "0xdf762c13796758d89c91f7fdac1287b8eeb294c4"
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
  note: "tools/verify_card.py, another model, from --prepare: The candidate states what its checks show, and they hold at the block: isHuman (NewChance.sol lines 209-210) gates withdraw (496-498), the only player payout (lines 528 and 557); every other send pays the operator's addresses only; the node calls agree. It stays a candidate on its open question: the PlayerBook's code is unverified everywhere, so the book's write discipline is not established here."
  claims: "cf84c6fcbd81f00948e363fc2d655c03a4cc08325f28fb622ee2529432ff6a35"
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS4, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked, player 3 (no code) succeeds, decompiled PlayerBook.getPlayerID binds only a fresh id (code/ca4b4b15...)"
  claims: "e6f4da61f689cded1d592e3e484707f3696d0a79925a36ac67318cc9932a9e64"
related: []
---

## What happens

NewChance is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x1fe4de38647778255a47060769942c360fbc5b71#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0xd43e7df27a3dd2c9cb52c453d588063493fc6861), holding 0.0177 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 496-498) carries isHuman, which reads extcodesize of the caller (lines 209-210) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 528 and 557). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too. The address a vault pays comes only from determinePID, which asks the PlayerBook for an id with the caller's own address (NewChance.sol line 1162), and from the PlayerBook's getPlayerID itself (decompiled, code/ca4b4b15764378cb3ba377719d57144028cf6ec8704e2dad384912f78c2610ac.sol lines 130-137), which binds the address it is given only to a fresh id, never an existing one.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 3 (0xd43e7df27a3dd2c9cb52c453d588063493fc6861), which has no code and has sent 35 transactions, it succeeds. Its vaults: 0.0177 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 5 players, 3 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: read; the game's verified source shows the writes above, and the PlayerBook's code is unverified everywhere, so the entry keeps its question.
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3653: the game only ever asks the PlayerBook for a player's own id with its own caller's address (NewChance.sol line 1162), never an arbitrary one; heimdall 0.9.2 decompiled the PlayerBook (code/ca4b4b15764378cb3ba377719d57144028cf6ec8704e2dad384912f78c2610ac.sol): getPlayerID writes the caller's address only when it holds no id yet (lines 130-137), and returns an existing id unchanged otherwise. The question closes.
