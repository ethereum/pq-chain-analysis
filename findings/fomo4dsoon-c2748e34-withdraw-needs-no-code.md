---
id: fomo4dsoon-c2748e34-withdraw-needs-no-code
format: 2
title: Players whose account takes code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then withdraw, its only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  name: "FoMo4DSoon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2748e342411a2b1f84f9fa807d4e1c81365da1c#code
  proxy_of:
  copies: 2
  family: "0x8c352448225aea4cb40f0bddb46d2d26bc383a362a83fb4acc0ad5d6c7bac22b"
  upgradeable: "no"
  admin:
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before their accounts take code.
evidence_level: onchain
checks:
- id: gate
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  line: 186
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  line: 187
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  lines:
  - 469
  - 471
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  line: 501
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  file: "FoMo4DSoon.sol"
  line: 530
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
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
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  data: "0x3ccfd60b"
  from: "0xe9c6f61b80505b211027955df0d45f9c12009da4"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xe9c6f61b80505b211027955df0d45f9c12009da4"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xe9c6f61b80505b211027955df0d45f9c12009da4"
  is: 237
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe9c6f61b80505b211027955df0d45f9c12009da4"
  is: 103
  says: "the address is player 103 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xc2748e342411a2b1f84f9fa807d4e1c81365da1c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 103
  is:
  - 322191766769267
  - 680275464212828
  - 0
  says: "player 103 has 0.0010 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: gate-origin
  source: '0xc2748e342411a2b1f84f9fa807d4e1c81365da1c'
  file: FoMo4DSoon.sol
  line: 182
  has: tx.origin
  says: isHuman also requires the caller to be the transaction's sender
  for:
  - notes
- id: vaults
  source: '0xc2748e342411a2b1f84f9fa807d4e1c81365da1c'
  file: FoMo4DSoon.sol
  line: 1542
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - notes
  - whose
- id: fee-1
  source: '0xc2748e342411a2b1f84f9fa807d4e1c81365da1c'
  file: FoMo4DSoon.sol
  line: 1333
  has: owner_.transfer(_own);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0xc2748e342411a2b1f84f9fa807d4e1c81365da1c'
  file: FoMo4DSoon.sol
  line: 1438
  has: owner_.transfer(_own);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: pb-only
  source: '0xc2748e342411a2b1f84f9fa807d4e1c81365da1c'
  file: FoMo4DSoon.sol
  line: 1180
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
- id: addr-new
  source: '0xc2748e342411a2b1f84f9fa807d4e1c81365da1c'
  file: FoMo4DSoon.sol
  line: 1225
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0xeb367060583fd067edec36202339360071e617db'
  file: PlayerBook.sol
  lines:
  - 324
  - 328
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: book-constant
  source: '0xc2748e342411a2b1f84f9fa807d4e1c81365da1c'
  file: FoMo4DSoon.sol
  line: 120
  has: PlayerBookInterface constant private PlayerBook
  says: the PlayerBook address is a constant of the code
  for:
  - notes
- id: fee-to-1
  source: '0xc2748e342411a2b1f84f9fa807d4e1c81365da1c'
  file: FoMo4DSoon.sol
  line: 150
  has: owner_ = msg.sender;
  says: the game sets this fee address when it is deployed, and no function changes it
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman gates withdraw, the only payout of the vaults; other ETH sends go to fee addresses set once at deployment; node checks all pass"
  claims: "ee4e038a18851a8f56025c90fec22ff64769b11d6da49d7d3fbfbce799813eb6"
- who: "skylenet:T-01a2958f-2a2f-73ef-91bf-8dc76d73d29b, Z.ai GLM"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled by the re-run checks: withdraw is the only payout (gate, payout-1/2, fee-1/2) and the book is a fixed constant (book-constant, pb-only, pb-new)"
  claims: "1c9d618d1750b1317361f8e471dc8ac0284db7ed4c019c3ae369bf7e39b729dd"
related: []
---

## What happens

FoMo4DSoon keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0xc2748e342411a2b1f84f9fa807d4e1c81365da1c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 103](https://etherscan.io/address/0xe9c6f61b80505b211027955df0d45f9c12009da4), holding 0.0010 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 469-471) carries isHuman, which requires the caller to be the transaction's sender (line 182), reads the caller's code size (lines 186-187) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1542 (lines 501 and 530). The game's other ETH sends pay fee addresses set when it was deployed (line 150; lines 1333 and 1438). The game writes a player's address when a new caller first plays (line 1225); only the PlayerBook at 0xeb367060583fd067edec36202339360071e617db may also send one (line 1180), and it gives an address only to a player id it has just created (PlayerBook lines 324-328). The book's address is a constant of the game's code (line 120), so no function can replace the registry.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 103 (0xe9c6f61b80505b211027955df0d45f9c12009da4), which has no code and has sent 237 transactions, it succeeds. Its vaults: 0.0010 ETH.

- The book's address is a constant of the game's code (line 120): no function can replace the registry.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3558: confirmed by a second reader.
- 2026-12-20: #4091: read whether the game's PlayerBook could be swapped: its address is a constant of the code, so no function can replace it.
