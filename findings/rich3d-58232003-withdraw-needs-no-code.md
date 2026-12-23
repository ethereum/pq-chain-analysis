---
id: rich3d-58232003-withdraw-needs-no-code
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
  address: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  name: "Rich3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x58232003b3d18021acfc9213d27d6f8b72f4f029#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 11564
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
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 444
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 445
  has: "Humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  lines:
  - 554
  - 554
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 567
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 588
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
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
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  data: "0x3ccfd60b"
  from: "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  is: 9
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  is: 676
  says: "the address is player 676 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 676
  is:
  - 0
  - 868970149578399680
  - 0
  says: "player 676 has 0.86897 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  data: "0x3ccfd60b"
  from: "0xbf6554783aed99b39a27e60fc456a983dbeaac8b"
  reverts_with: "Humans only"
  says: "withdraw called by player 667, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xbf6554783aed99b39a27e60fc456a983dbeaac8b"
  is: "delegation"
  says: "player 667's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xbf6554783aed99b39a27e60fc456a983dbeaac8b"
  is: 667
  says: "the delegated address is player 667"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 667
  is:
  - 0
  - 7876273413822263
  - 0
  says: "player 667 has 0.007876 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 943
  has: "if (_pID == 0){"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 948
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 921
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 449
  has: "0x5d99e9AB040efa45DE99a44C8410Cf8f61Cc3101"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: send-761
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 761
  has: "communityAddr_.transfer(msg.value);"
  says: "buyCore sends a buy before the round starts to communityAddr_"
  for:
  - notes
- id: send-1000
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 1000
  has: "communityAddr_.transfer(_com);"
  says: "endRound sends ETH to communityAddr_"
  for:
  - whose
  - notes
- id: send-1005
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 1005
  has: "FoundationAddr_.transfer(_nt);"
  says: "endRound sends ETH to FoundationAddr_"
  for:
  - whose
  - notes
- id: send-1075
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 1075
  has: "otherRich3D_.potSwap.value(_long)();"
  says: "distributeExternal sends ETH to otherRich3D_ when set"
  for:
  - notes
- id: send-1096
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 1096
  has: "affAddr_.transfer(_aff);"
  says: "distributeExternal sends ETH to affAddr_"
  for:
  - notes
- id: send-1102
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 1102
  has: "agentAddr_.transfer(_agent);"
  says: "distributeExternal sends ETH to agentAddr_"
  for:
  - notes
- id: send-1108
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 1108
  has: "communityAddr_.transfer(_com);"
  says: "distributeExternal sends ETH to communityAddr_"
  for:
  - notes
- id: decl-community
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 517
  has: "communityAddr_ = address(0x1E7360A6f787df468A39AF71411DB5DB70dB7C4e);"
  says: "communityAddr_ is set here (in the constructor)"
  for:
  - notes
- id: decl-foundation
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 518
  has: "FoundationAddr_ = address(0xb1Fa90be11ac08Fca9e5854130EAF9eB595a94E0);"
  says: "FoundationAddr_ is set here (in the constructor)"
  for:
  - notes
- id: decl-aff
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 519
  has: "affAddr_ = address(0x66A300Fc2257B17D6A55c3499AF1FF9308031a77);"
  says: "affAddr_ is set here (in the constructor)"
  for:
  - notes
- id: decl-agent
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 520
  has: "agentAddr_ = address(0x3Ab69d2ac0cD815244A173252457815B3E1F26C4);"
  says: "agentAddr_ is set here (in the constructor)"
  for:
  - notes
- id: setter-other
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  lines:
  - 479
  - 482
  has: "setOtherRich3D"
  says: "the admin can set otherRich3D_ only once (setOtherRich3D)"
  for:
  - notes
- id: other-read
  storage: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  slot: "0x5"
  is: "0x0cea1a3df6035f06dff9a83fcf1cc77711771654"
  says: "otherRich3D_ is already set at the block"
  for:
  - notes
- id: com-pot
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 986
  has: "uint256 _com = (_pot / 50);"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
- id: com-nt
  source: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  file: "Rich3D.sol"
  line: 988
  has: "uint256 _nt = (_pot.mul(potSplit_[_winTID].r3)) / 100;"
  says: "when a round ends, the foundation's share is a cut of the pot"
  for:
  - whose
  - notes
- id: book-create
  bytecode: "0x5d99e9ab040efa45de99a44c8410cf8f61cc3101"
  has: "600160a060020a0381166000908152600860205260408120541515611ddb575060078054600190810191829055600160a060020a0383166000818152600860209081526040808320869055948252600a905292909220805473ffffffffffffffffffffffffffffffffffffffff1916909217909155"
  says: "in the PlayerBook, an address without an id gets the next id, and that id gets the address"
  for:
  - notes
- id: book-count
  call: "0x5d99e9ab040efa45de99a44c8410cf8f61cc3101"
  fn: "pID_()(uint256)"
  is: 760
  says: "the PlayerBook has given out 760 ids"
  for:
  - notes
- id: book-next
  call: "0x5d99e9ab040efa45de99a44c8410cf8f61cc3101"
  fn: "getPlayerID(address)(uint256)"
  args:
  - "0x1212121212121212121212121212121212121212"
  from: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  is: 761
  says: "an address new to the PlayerBook would get the next id, 761"
  for:
  - notes
- id: book-own
  call: "0x5d99e9ab040efa45de99a44c8410cf8f61cc3101"
  fn: "getPlayerID(address)(uint256)"
  args:
  - "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  from: "0x58232003b3d18021acfc9213d27d6f8b72f4f029"
  is: 676
  says: "player 676's address keeps id 676"
  for:
  - notes
- id: book-addr
  call: "0x5d99e9ab040efa45de99a44c8410cf8f61cc3101"
  fn: "getPlayerAddr(uint256)(address)"
  args:
  - 676
  is: "0xae844101bf3b0f6af0e86093d0bd80e03105035b"
  says: "the PlayerBook lists that address under id 676"
  for:
  - notes
- id: book-all
  call: "0x9999999999999999999999999999999999999999"
  data: "0x00000000"
  override:
    "0x9999999999999999999999999999999999999999":
      code: "0x6001610140525b6102f86101405111610145577f4d0d35ff000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f735d99e9ab040efa45de99a44c8410cf8f61cc31015afa506040516101605261016051156100cc577f10f01eba000000000000000000000000000000000000000000000000000000005f52610160516004526020604060245f735d99e9ab040efa45de99a44c8410cf8f61cc31015afa5060405161014051146100cc5760016101005101610100525b7fde7874f3000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f7358232003b3d18021acfc9213d27d6f8b72f4f0295afa50604051156101355760405161016051146101355760016101205101610120525b6001610140510161014052610006565b6040610100f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "a loop over all ids: each address has its own id, and the game has the same address for it"
  for:
  - notes
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b6102f8606051116100b1577f63066434000000000000000000000000000000000000000000000000000000006101005260605161010452600061020052600061022052600061024052606061020060246101007358232003b3d18021acfc9213d27d6f8b72f4f0295afa156100ab5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000649ad35a109cb284'
  says: 'a loop over all 760 players: 144 are owed 7.2493 ETH together'
  for:
  - whose
  - notes
- id: open-pot
  call: '0x58232003b3d18021acfc9213d27d6f8b72f4f029'
  data: '0x747dff42'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000482e1b992789d6c5e3000000000000000000000000000000000000000000000000000000006b2681df000000000000000000000000000000000000000000000000000000006ae2cf3f00000000000000000000000000000000000000000000000000470de4df8201f30000000000000000000000000000000000000000000000000000000000001db2000000000000000000000000467320b0572fe86664a1b8f28f20c07f9f62c564000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016345785d8a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000619f1edfef2a08778'
  says: the sixth value, the open pot, is 0.020000 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size gate, full withdraw payout, round-end operator share, and closed otherRich3D_ setter; the PlayerBook has no verified source, so it stays a candidate."
  claims: "d0bd64e3faf0af3b128f1899d0284a54fe216e2ab89a86f85db5a83670657148"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source shows withdraw as the only function that pays a player ETH, it goes to the caller's own id, and isHuman refuses any caller with code. The plain player call succeeds and the coded one reverts at the block. The book's writes, the other sends and the setters are each backed by a check."
  claims: "bda32ddd1e7afaf7a9ae0ba71c0bdc7a84ca63855f556d4e85e18b2c4e224120"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose mixed to users."
  claims: "90eb45fad18bf6163f4e7640362e19739f52f5cd20c5079ac5767cc65ce2ee36"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x58232003b3d18021acfc9213d27d6f8b72f4f029#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "Humans only"; [player 676](https://etherscan.io/address/0xae844101bf3b0f6af0e86093d0bd80e03105035b), holding 0.86897 ETH, succeeds.
- [Player 667](https://etherscan.io/address/0xbf6554783aed99b39a27e60fc456a983dbeaac8b), whose account already holds an EIP-7702 delegation, is refused today with 0.007876 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (Rich3D.sol line 554) carries isHuman, which reads the code size of the caller and reverts with "Humans only" unless it is zero (lines 444-445). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 567 and 588). A player's address comes from the PlayerBook at 0x5d99e9AB040efa45DE99a44C8410Cf8f61Cc3101, a constant of the code (line 449). The game writes it itself only for a caller new to the game (lines 943 and 948); otherwise only the PlayerBook may set it (line 921), and it does so only with an id and the address that id was created for. The PlayerBook is unverified; its bytecode gives an address without an id the next number and stores the address under that new number, and no other write there touches a player's address. The other sends of ETH, in buyCore, endRound and distributeExternal (lines 761, 1000, 1005, 1075, 1096, 1102 and 1108), pay communityAddr_, FoundationAddr_, affAddr_, agentAddr_ and otherRich3D_ only. communityAddr_, FoundationAddr_, affAddr_ and agentAddr_ are set in the constructor at lines 517-520. otherRich3D_ was set through the admin's one-shot setter (lines 479-483) and holds 0x0cea1a3df6035f06dff9a83fcf1cc77711771654 at the block, so the setter is closed. When a round ends, a share of the pot goes to the operator (lines 986, 988, 1000 and 1005); the open pot is under 0.02 ETH, so the money is the players'. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "Humans only"; from player 676 (0xae844101bf3b0f6af0e86093d0bd80e03105035b), which has no code and has sent 9 transactions, it succeeds. Its vaults: 0.86897 ETH. Player 667 (0xbf6554783aed99b39a27e60fc456a983dbeaac8b) already holds an EIP-7702 delegation and is refused today with 0.007876 ETH in its vaults; 2 delegated players with a balance in all.
- PlayerBook: its bytecode was walked with symbolic values and every storage write listed. The same walk of NTech3D's verified PlayerBook gives its source's writes. One write stores a player's address, in the function that creates ids.
- Every id was read at the block: each address has its own id, and the game stores the same address.
- Whose: the operator's part is 12% of the open pot (0.02000 ETH) plus nothing in its own accounts (0.0000 ETH): 0.03% of the 7.3819 ETH held, so users. Of 760 players, 144 are owed 7.2493 ETH.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: left a candidate; its PlayerBook has no verified source, so whether it writes an address only to the id it creates for it is not established here.
- 2026-12-22: #3778: confirmed; the PlayerBook question is answered from its bytecode.
- 2026-12-23: #4849: every player read; `whose` mixed to users.
