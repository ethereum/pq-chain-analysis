---
id: fomo3dlong-fc11ee30-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfc11ee30936eff859cafe63cf0aaa425c43304a2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 436
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 219
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 220
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  lines:
  - 502
  - 504
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 534
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 563
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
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
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  data: "0x3ccfd60b"
  from: "0xb60f39a5033c6516cf0e530dc9b8708de8622b1c"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xb60f39a5033c6516cf0e530dc9b8708de8622b1c"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xb60f39a5033c6516cf0e530dc9b8708de8622b1c"
  is: 11
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb60f39a5033c6516cf0e530dc9b8708de8622b1c"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 84233863013063182
  - 0
  says: "player 3 has 0.0842 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  data: "0x3ccfd60b"
  from: "0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 4, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb"
  is: "delegation"
  says: "player 4's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb"
  is: 4
  says: "the delegated address is player 4"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 4
  is:
  - 0
  - 4750068150802
  - 0
  says: "player 4 has 0.0000047501 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 1240
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 1249
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 1204
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 131
  has: "0xE77976045DD7D4BF446f048892526924CE94B16E"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xe77976045dd7d4bf446f048892526924ce94b16e"
  file: "PlayerBook.sol"
  line: 360
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xe77976045dd7d4bf446f048892526924ce94b16e"
  file: "PlayerBook.sol"
  line: 364
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1328
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 1328
  has: "com.transfer(_com);"
  says: "endRound sends ETH to com"
  for:
  - whose
  - notes
- id: send-1442
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 1442
  has: "com.transfer(_com);"
  says: "distributeExternal sends ETH to com"
  for:
  - notes
- id: decl-com
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 126
  has: "address private com = 0x0787c7510b21305eea4c267fafd46ab85bdec67e; // community d"
  says: "com is set here"
  for:
  - notes
- id: com-pot
  source: "0xfc11ee30936eff859cafe63cf0aaa425c43304a2"
  file: "FoMo3Dlong.sol"
  line: 1311
  has: "uint256 _com = (_pot / 50)"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMo3Dlong.sol 219-220) gates withdraw (502), the only payout to a player (534, 563); other sends go to operator addresses; ids keep their address (1240, 1204); node calls agree"
  claims: "1896ac0a1e736ebe69005cb207ed467f1dbef151679d284fd1f159cf9ebfb6f1"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xfc11ee30936eff859cafe63cf0aaa425c43304a2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0xb60f39a5033c6516cf0e530dc9b8708de8622b1c), holding 0.0842 ETH, succeeds.
- [Player 4](https://etherscan.io/address/0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb), whose account already holds an EIP-7702 delegation, is refused today with 0.0000047501 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 502-504) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 219-220). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 534 and 563). A player's address comes from the PlayerBook at 0xe77976045dd7d4bf446f048892526924ce94b16e, a constant of the code (line 131). The game writes it itself only for a caller new to the game (lines 1240 and 1249); otherwise only the PlayerBook may set it (line 1204). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 360 and 364), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1328 and 1442), pay com only (com is set at line 126). When a round ends, a share of the pot goes to the operator (lines 1311 and 1328), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 3 (0xb60f39a5033c6516cf0e530dc9b8708de8622b1c), which has no code and has sent 11 transactions, it succeeds. Its vaults: 0.0842 ETH. Player 4 (0xd4c2bff60efb01d4af528da02fba2c5e7a0424cb) holds an EIP-7702 delegation and is refused today with 0.0000047501 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
