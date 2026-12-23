---
id: poohmo-1a050d77-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  name: "POOHMO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a050d77003caee532df18d04d86b99ca15bf9e8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 9044
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 201
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 202
  has: "require("
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  lines:
  - 468
  - 470
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 500
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 529
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts: true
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
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  data: "0x3ccfd60b"
  from: "0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9"
  is: 472
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9"
  is: 124
  says: "the address is player 124 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 124
  is:
  - 2981271286286407202
  - 8719728767122950
  - 0
  says: "player 124 has 2.989991 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  data: "0x3ccfd60b"
  from: "0x18a57da87a37eaad6e380afce94803a87e9b2446"
  reverts: true
  says: "withdraw called by player 48, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x18a57da87a37eaad6e380afce94803a87e9b2446"
  is: "delegation"
  says: "player 48's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x18a57da87a37eaad6e380afce94803a87e9b2446"
  is: 48
  says: "the delegated address is player 48"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 48
  is:
  - 0
  - 10048569491063940
  - 0
  says: "player 48 has 0.010049 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: gate-origin
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 203
  has: "require(_addr == tx.origin);"
  says: "isHuman also requires the caller to be the transaction's sender"
  for:
  - notes
- id: pid-new
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1077
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1086
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1041
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 172
  has: "PlayerBook = PlayerBookInterface(playerbook);"
  says: "the constructor sets the PlayerBook once"
  for:
  - notes
- id: book-read
  storage: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  slot: "0x0"
  is: "0x9ffbbea8028165c97ba98a7e0dd367a2ce6788e2"
  says: "the PlayerBook the game holds at the block"
  for:
  - notes
- id: book-new
  source: "0x9ffbbea8028165c97ba98a7e0dd367a2ce6788e2"
  file: "PlayerBook.sol"
  line: 344
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x9ffbbea8028165c97ba98a7e0dd367a2ce6788e2"
  file: "PlayerBook.sol"
  line: 348
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1167
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1167
  has: "admin.transfer(_dev);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1169
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1169
  has: "flushDivs.call.value(_POOH)(bytes4(keccak256(\"donate()\")));"
  says: "endRound sends ETH to flushDivs"
  for:
  - whose
  - notes
- id: send-1253
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1253
  has: "if (!address(admin).call.value(_dev)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1279
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1279
  has: "flushDivs.call.value(_POOH)(bytes4(keccak256(\"donate()\")));"
  says: "distributeExternal sends ETH to flushDivs"
  for:
  - notes
- id: send-1295
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1295
  has: "admin.transfer(msg.value);"
  says: "potSwap forwards incoming ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 131
  has: "address private admin = msg.sender;"
  says: "admin is set here"
  for:
  - notes
- id: decl-flushdivs
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 171
  has: "flushDivs = whaleContract;"
  says: "flushDivs is set here (in the constructor)"
  for:
  - notes
- id: com-pot
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1148
  has: "uint256 _dev = (_pot / 50);"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
- id: com-pooh
  source: "0x1a050d77003caee532df18d04d86b99ca15bf9e8"
  file: "POOHMO.sol"
  line: 1150
  has: "uint256 _POOH = (_pot.mul(potSplit_[_winTID].pooh)) / 100;"
  says: "the round-end dividend share is a cut of the pot"
  for:
  - whose
  - notes
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b60ec606051116100b0577f6306643400000000000000000000000000000000000000000000000000000000610100526060516101045260006102005260006102205260006102405260606102006024610100731a050d77003caee532df18d04d86b99ca15bf9e85afa156100aa5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000002b6fac355def0302'
  says: 'a loop over all 236 players: 112 are owed 3.1299 ETH together'
  for:
  - whose
  - notes
- id: open-pot
  call: '0x1a050d77003caee532df18d04d86b99ca15bf9e8'
  data: '0x747dff42'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000699a72f7000000000000000000000000000000000000000000000000000000006999ca37000000000000000000000000000000000000000000000000000023efd78722a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the sixth value, the open pot, is 0.000040 ETH
  for:
  - whose
  - notes
- id: buy-shares
  source: '0x1a050d77003caee532df18d04d86b99ca15bf9e8'
  file: POOHMO.sol
  line: 1310
  has: _eth.mul(14)
  says: 14% comes off each buy before the pot; 1% to the operator and 10% for referrals are all that is paid of it
  for:
  - notes
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e53-0a04-7530-bbcd-e65a70b5c309, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size and tx.origin gate on withdraw, its full payout, and the PlayerBook's write-once address; the round-end share to admin makes whose mixed."
  claims: "cac7ac3219ad35bd3555ddafb74017ed080bb864f276943b46e072944c7e1b33"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose mixed to users; the ETH in no vault explained."
  claims: "00474b8540103f3f9852461b1867658257f0117b2fadab9c32fdbcf064647a64"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x1a050d77003caee532df18d04d86b99ca15bf9e8#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts; [player 124](https://etherscan.io/address/0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9), holding 2.989991 ETH, succeeds.
- [Player 48](https://etherscan.io/address/0x18a57da87a37eaad6e380afce94803a87e9b2446), whose account already holds an EIP-7702 delegation, is refused today with 0.010049 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (POOHMO.sol lines 468-470) carries isHuman, which requires the caller to be the transaction's sender (line 203) and reads the code size of the caller, reverting unless it is zero (lines 201-202). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 500 and 529). A player's address comes from the PlayerBook at 0x9ffbbea8028165c97ba98a7e0dd367a2ce6788e2, set once by the constructor (line 172); the game holds it in slot 0 at the block. The game writes it itself only for a caller new to the game (lines 1077 and 1086); otherwise only the PlayerBook may set it (line 1041). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 344 and 348), so an id keeps the address it was created for. The other sends of ETH, in endRound, distributeExternal and potSwap (lines 1167, 1169, 1253, 1279 and 1295), pay admin and flushDivs only (admin is set at line 131; flushDivs is set in the constructor at line 171). When a round ends, a share of the pot goes to the operator (lines 1148, 1150, 1167 and 1169); the open pot is under 0.0001 ETH, so almost none of the money is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts; from player 124 (0xc9fb528e6e478d7c36dd66cebad79ee0b2c87ac9), which has no code and has sent 472 transactions, it succeeds. Its vaults: 2.989991 ETH. Player 48 (0x18a57da87a37eaad6e380afce94803a87e9b2446) already holds an EIP-7702 delegation and is refused today with 0.010049 ETH in its vaults; 6 delegated players with a balance in all.
- Whose: the operator's part is 12% of the open pot (0.00004 ETH) plus nothing in its own accounts (0.0000 ETH): 0.00% of the 5.7736 ETH held, so users. Of 236 players, 112 are owed 3.1299 ETH.
- The other 2.6437 ETH: line 1310 takes 14% off each buy, but 1% and 10% are all that is paid of it; the last 3% (of 88.12 ETH bought) is recorded nowhere, and nothing moves it.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: confirmed.
- 2026-12-23: #4849: every player read; `whose` mixed to users; the ETH in no vault explained.
