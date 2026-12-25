---
id: ntech3dlong-b3640c4e-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only ETH payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  name: "NTech3DLong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1287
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
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 488
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 489
  has: "Humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  lines:
  - 758
  - 758
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 771
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 792
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Humans only"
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
  call: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  data: "0x3ccfd60b"
  from: "0xd7adad4a5cb2f0bb1f2314699915af7d165f818a"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xd7adad4a5cb2f0bb1f2314699915af7d165f818a"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xd7adad4a5cb2f0bb1f2314699915af7d165f818a"
  is: 41
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd7adad4a5cb2f0bb1f2314699915af7d165f818a"
  is: 46
  says: "the address is player 46 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 46
  is:
  - 0
  - 109223207099564148
  - 0
  says: "player 46 has 0.109223 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1174
  has: "if (_pID == 0){"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1179
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1149
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 496
  has: "0x410526CD583AF0bE0530166d53Efcd7da969F7B7"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x410526cd583af0be0530166d53efcd7da969f7b7"
  file: "PlayerBook.sol"
  line: 468
  has: "if (pIDxAddr_[_addr] == 0){"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x410526cd583af0be0530166d53efcd7da969f7b7"
  file: "PlayerBook.sol"
  line: 471
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1245
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1245
  has: "communityAddr_.transfer(_com);"
  says: "endRound sends ETH to communityAddr_"
  for:
  - whose
  - notes
- id: send-1255
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1255
  has: "NTFoundationAddr_.transfer(_nt);"
  says: "endRound sends ETH to NTFoundationAddr_"
  for:
  - whose
  - notes
- id: send-1342
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1342
  has: "otherNTech3D_.potSwap.value(_long)();"
  says: "distributeExternal sends ETH to otherNTech3D_ when set"
  for:
  - notes
- id: send-1366
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1366
  has: "communityAddr_.transfer(_com);"
  says: "distributeExternal sends ETH to communityAddr_"
  for:
  - notes
- id: send-1377
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1377
  has: "address(NTTokenSeller_).transfer(_nt);"
  says: "distributeExternal sends ETH to NTTokenSeller_"
  for:
  - notes
- id: decl-community
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 661
  has: "communityAddr_ = address(0x3C07f9f7164Bf72FDBefd9438658fAcD94Ed4439);"
  says: "communityAddr_ is set here (in the constructor)"
  for:
  - notes
- id: decl-foundation
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 663
  has: "NTFoundationAddr_ = address(0x89b2E7Ee504afd522E07F80Ae7b9d4D228AF3fe2);"
  says: "NTFoundationAddr_ is set here (in the constructor)"
  for:
  - notes
- id: decl-seller
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 662
  has: "NTTokenSeller_ = address(0x531100a6b3686E6140f170B0920962A5D7A2DD25);"
  says: "NTTokenSeller_ is set here (in the constructor)"
  for:
  - notes
- id: decl-token
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 659
  has: "NTToken_ = ERC20(address(0x09341B5d43a9b2362141675b9276B777470222Be));"
  says: "NTToken_ is set here (in the constructor)"
  for:
  - notes
- id: setter-token
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 515
  has: "NTToken_ = ERC20(addr);"
  says: "the admin can replace the NTToken_ contract at any time (setNTToken)"
  for:
  - notes
- id: setter-other
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 588
  has: "otherNTech3D_ = OtherNTech3D(_otherNTech3D);"
  says: "the admin can set otherNTech3D_ once (setOtherNTech3D)"
  for:
  - notes
- id: token-read
  storage: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  slot: "0x4"
  is: "0x109341b5d43a9b2362141675b9276b777470222be"
  says: "slot 4 holds NTToken_ (packed with activated_) set in the constructor"
  for:
  - notes
- id: other-read
  storage: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  slot: "0x6"
  is: "0x0"
  says: "otherNTech3D_ holds no address at the block"
  for:
  - notes
- id: token-transfer
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1375
  has: "NTToken_.transfer(msg.sender,amount);"
  says: "distributeExternal pays the buyer NT tokens through NTToken_"
  for:
  - notes
- id: com-pot
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1227
  has: "uint256 _com = (_pot / 50);"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
- id: com-nt
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1231
  has: "uint256 _nt = (_pot.mul(potSplit_[_winTID].nt)) / 100;"
  says: "when a round ends, the NT foundation's share is a cut of the pot"
  for:
  - whose
  - notes
- id: book-count
  call: "0x410526cd583af0be0530166d53efcd7da969f7b7"
  fn: "pID_()(uint256)"
  is: 394
  says: "the PlayerBook has given out 394 ids"
  for:
  - notes
- id: book-next
  call: "0x410526cd583af0be0530166d53efcd7da969f7b7"
  fn: "getPlayerID(address)(uint256)"
  args:
  - "0x1212121212121212121212121212121212121212"
  from: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  is: 395
  says: "an address new to the PlayerBook would get the next id, 395"
  for:
  - notes
- id: book-own
  call: "0x410526cd583af0be0530166d53efcd7da969f7b7"
  fn: "getPlayerID(address)(uint256)"
  args:
  - "0xd7adad4a5cb2f0bb1f2314699915af7d165f818a"
  from: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  is: 46
  says: "player 46's address keeps id 46"
  for:
  - notes
- id: book-addr
  call: "0x410526cd583af0be0530166d53efcd7da969f7b7"
  fn: "getPlayerAddr(uint256)(address)"
  args:
  - 46
  is: "0xd7adad4a5cb2f0bb1f2314699915af7d165f818a"
  says: "the PlayerBook lists that address under id 46"
  for:
  - notes
- id: book-all
  call: "0x9999999999999999999999999999999999999999"
  data: "0x00000000"
  override:
    "0x9999999999999999999999999999999999999999":
      code: "0x6001610140525b61018a6101405111610145577f4d0d35ff000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f73410526cd583af0be0530166d53efcd7da969f7b75afa506040516101605261016051156100cc577f10f01eba000000000000000000000000000000000000000000000000000000005f52610160516004526020604060245f73410526cd583af0be0530166d53efcd7da969f7b75afa5060405161014051146100cc5760016101005101610100525b7fde7874f3000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f73b3640c4e8b8317cbe65aa4f20c7851996e6b406c5afa50604051156101355760405161016051146101355760016101205101610120525b6001610140510161014052610006565b6040610100f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "a loop over all ids: each address has its own id, and the game has the same address for it"
  for:
  - notes
- id: external-caller
  source: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  file: "NTech3DLong.sol"
  line: 1112
  has: "distributeExternal("
  says: "distributeExternal, the only user of NTToken_ and otherNTech3D_ among the game's payouts, runs when keys are bought"
  for:
  - notes
- id: coded-code
  code: "0xafcc560a6786fa2c4cbaf1160fc0e7fc0ad942e0"
  is: contract
  bytes: 64
  says: "player 392's account has 64 bytes of contract code"
  for:
  - evidence-3
  - notes
- id: coded-id
  call: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xafcc560a6786fa2c4cbaf1160fc0e7fc0ad942e0"
  is: 392
  says: "that address is player 392"
  for:
  - evidence-3
- id: coded-vaults
  call: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 392
  is:
  - 3730552370909206
  - 1942996026515129
  - 0
  says: "player 392 has 0.005674 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: coded-refused
  call: "0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c"
  data: "0x3ccfd60b"
  from: "0xafcc560a6786fa2c4cbaf1160fc0e7fc0ad942e0"
  "reverts_with": "Humans only"
  says: "withdraw called by player 392 reverts at the code-size check today"
  for:
  - evidence-3
  - notes
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b61018a606051116100b1577f630664340000000000000000000000000000000000000000000000000000000061010052606051610104526000610200526000610220526000610240526060610200602461010073b3640c4e8b8317cbe65aa4f20c7851996e6b406c5afa156100ab5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000814af8f43653712'
  says: 'a loop over all 394 players: 36 are owed 0.5823 ETH together'
  for:
  - whose
  - notes
- id: open-pot
  call: '0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c'
  data: '0x747dff42'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000482e1b992789d6c5e3000000000000000000000000000000000000000000000000000000006b2677ef000000000000000000000000000000000000000000000000000000006b234a170000000000000000000000000000000000000000000000000098c445ad57839d0000000000000000000000000000000000000000000000000000000000000f5b0000000000000000000000008d564a93634fd8ac80a00c4700065de2c7e8ab8200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016345785d8a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a8b8f63f2fa80ab58'
  says: the sixth value, the open pot, is 0.043000 ETH
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size gate on withdraw, its full ETH payout, and the round-end operator share; the admin can replace NTToken_ and set otherNTech3D_, so it stays a candidate on its question."
  claims: "b86dce34984595388afd76075c58d18f1be56833d221f6d44c680aa5bf42a604"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source shows withdraw as the only function that pays a player ETH, it goes to the caller's own id, and isHuman refuses any caller with code. The plain player call succeeds and the coded one reverts at the block. The book's writes, the other sends and the setters are each backed by a check."
  claims: "fada1fb146f5a621862a449e31c59b8973d1164abf6fe7f4c3f5ca7b29fc33a7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose mixed to users."
  claims: "51cfdbc6d45ebc9bee486bd616cd77ce8c688049dbceaec82beb33716c89c54b"
related: []
---

## What happens

This FoMo3D-style game keeps players' ETH winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xb3640c4e8b8317cbe65aa4f20c7851996e6b406c#code) pays out players' ETH only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "Humans only"; [player 46](https://etherscan.io/address/0xd7adad4a5cb2f0bb1f2314699915af7d165f818a), holding 0.109223 ETH, succeeds.
- [Player 392](https://etherscan.io/address/0xafcc560a6786fa2c4cbaf1160fc0e7fc0ad942e0), whose account has contract code, is refused today with 0.005674 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (NTech3DLong.sol line 758) carries isHuman, which reads the code size of the caller and reverts with "Humans only" unless it is zero (lines 488-489). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 771 and 792). A player's address comes from the PlayerBook at 0x410526CD583AF0bE0530166d53Efcd7da969F7B7, a constant of the code (line 496). The game writes it itself only for a caller new to the game (lines 1174 and 1179); otherwise only the PlayerBook may set it (line 1149). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 468 and 471), so an id keeps the address it was created for. The other sends of ETH, in endRound and distributeExternal (lines 1245, 1255, 1342, 1366 and 1377), pay communityAddr_, NTFoundationAddr_, NTTokenSeller_ and otherNTech3D_ only (communityAddr_ is set at line 661, NTFoundationAddr_ at line 663 and NTTokenSeller_ at line 662, in the constructor; otherNTech3D_ holds no address at the block and can be set once by the admin at line 588). When a round ends, a share of the pot goes to the operator (lines 1227, 1231, 1245 and 1255); the open pot is under 0.043 ETH, so the money is the players'. distributeExternal also pays the buyer NT tokens through NTToken_ (line 1375), which holds the token contract set in the constructor (line 659) and which the admin can replace at any time (setNTToken, lines 513-515). distributeExternal runs only when keys are bought (line 1112); withdraw and endRound use neither contract, so the admin's two setters can't change what a player withdraws. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "Humans only"; from player 46 (0xd7adad4a5cb2f0bb1f2314699915af7d165f818a), which has no code and has sent 41 transactions, it succeeds. Its vaults: 0.109223 ETH. No player with a balance holds an EIP-7702 delegation today. Player 392 (0xafcc560a) has 64 bytes of contract code and is refused with 0.005674 ETH in its vaults; it is the only player with code and a balance.
- Every id was read at the block: each address has its own id in the PlayerBook, and the game stores the same address.
- Whose: the operator's part is 2% of the open pot (0.04300 ETH) plus its own account's vaults (0.0000 ETH): 0.11% of the 0.8218 ETH held, so users. Of 394 players, 36 are owed 0.5823 ETH.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: left a candidate; the admin can replace the NTToken_ contract at any time.
- 2026-12-22: #3778: confirmed; the admin's two setters only affect new buys; player 392, which has code, is added.
- 2026-12-23: #4849: every player read; `whose` mixed to users.
