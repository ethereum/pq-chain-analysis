---
id: f3dshopquick-607bad7a-withdraw-needs-no-code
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
  address: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
  name: "F3DShopQuick"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x607bad7a2969019ade64cb1b74f60fffa20cc3e5#code
  proxy_of:
  copies: 2
  family: "0xf7accc3390a7330ec356aed2871f7ad7dfeebcaa1aaa4889691b2be61f1b93ff"
  upgradeable: "no"
  admin:
value:
  usd: 2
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
  source: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
  file: "F3DShopQuick.sol"
  line: 208
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
  file: "F3DShopQuick.sol"
  line: 209
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
  file: "F3DShopQuick.sol"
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
  source: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
  file: "F3DShopQuick.sol"
  line: 528
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
  file: "F3DShopQuick.sol"
  line: 557
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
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
  call: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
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
  call: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x700d7ccd114d988f0ceddfcc60dd8c3a2f7b49fb"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x607bad7a2969019ade64cb1b74f60fffa20cc3e5"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 240000000000000
  - 281612193571428
  - 0
  says: "player 1 has 0.0005 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: gate-origin
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 204
  has: tx.origin
  says: isHuman also requires the caller to be the transaction's sender
  for:
  - notes
- id: vaults
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 1705
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - notes
  - whose
- id: fee-1
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 1441
  has: if (!address(coin_base).call.value(_com)())
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 1458
  has: coin_base.transfer(_p3d);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-3
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 1573
  has: if (!address(coin_base).call.value(_com)())
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-4
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 1605
  has: coin_base.transfer(_p3d);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: pb-only
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 1271
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
- id: addr-new
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 1316
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0x077c6697c0e6861b0e058bc3d5ba77b9f37434c6'
  file: PlayerBook.sol
  lines:
  - 458
  - 462
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: book-constant
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 120
  has: PlayerBookInterface constant private PlayerBook
  says: the PlayerBook address is a constant of the code
  for:
  - notes
- id: fee-to-1
  source: '0x607bad7a2969019ade64cb1b74f60fffa20cc3e5'
  file: F3DShopQuick.sol
  line: 126
  has: address private coin_base = 0x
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
  claims: "c8f73ad7c0090f8f57d2f7d7e710e6fab7a0f5483ddbd2be74b773834a4eadc1"
- who: "skylenet:T-01a2958f-2a2f-73ef-91bf-8dc76d73d29b, Z.ai GLM"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled by the re-run checks: withdraw is the only payout (gate, payout-1/2, fee-1..4) and the book is a fixed constant (book-constant, pb-only, pb-new)"
  claims: "3b231e8f140d08a5e90ffa3e5bbc587fd6047403ca3617be7a47110a19269073"
related: []
---

## What happens

F3DShopQuick keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0x607bad7a2969019ade64cb1b74f60fffa20cc3e5#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0x700d7ccd114d988f0ceddfcc60dd8c3a2f7b49fb), holding 0.0005 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 496-498) carries isHuman, which requires the caller to be the transaction's sender (line 204), reads the caller's code size (lines 208-209) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1705 (lines 528 and 557). The game's other ETH sends pay fee addresses set when it was deployed (line 126; lines 1441, 1458, 1573 and 1605). The game writes a player's address when a new caller first plays (line 1316); only the PlayerBook at 0x077c6697c0e6861b0e058bc3d5ba77b9f37434c6 may also send one (line 1271), and it gives an address only to a player id it has just created (PlayerBook lines 458-462). The book's address is a constant of the game's code (line 120), so no function can replace the registry.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0x700d7ccd114d988f0ceddfcc60dd8c3a2f7b49fb), which has no code and has sent 63 transactions, it succeeds. Its vaults: 0.0005 ETH.

- The book's address is a constant of the game's code (line 120): no function can replace the registry.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3558: confirmed by a second reader.
- 2026-12-20: #4091: read whether the game's PlayerBook could be swapped: its address is a constant of the code, so no function can replace it.
