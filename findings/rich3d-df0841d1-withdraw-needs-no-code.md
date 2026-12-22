---
id: rich3d-df0841d1-withdraw-needs-no-code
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
  address: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  name: "Rich3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf0841d1e970cbb375ddfecd477b2c47904bc06f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 177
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
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 445
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 446
  has: "Humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  lines:
  - 555
  - 555
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 568
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 589
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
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
  call: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  data: "0x3ccfd60b"
  from: "0x51d63ea9824cf98627febcfcc01dd2f468d8e3b7"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x51d63ea9824cf98627febcfcc01dd2f468d8e3b7"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x51d63ea9824cf98627febcfcc01dd2f468d8e3b7"
  is: 12
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x51d63ea9824cf98627febcfcc01dd2f468d8e3b7"
  is: 161
  says: "the address is player 161 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 161
  is:
  - 14266711829059476
  - 62778603476248075
  - 0
  says: "player 161 has 0.077045 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 944
  has: "if (_pID == 0){"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 949
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 922
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 450
  has: "0x5d99e9AB040efa45DE99a44C8410Cf8f61Cc3101"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: send-762
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 762
  has: "communityAddr_.transfer(msg.value);"
  says: "buyCore sends a buy before the round starts to communityAddr_"
  for:
  - notes
- id: send-1001
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 1001
  has: "communityAddr_.transfer(_com);"
  says: "endRound sends ETH to communityAddr_"
  for:
  - whose
  - notes
- id: send-1006
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 1006
  has: "FoundationAddr_.transfer(_nt);"
  says: "endRound sends ETH to FoundationAddr_"
  for:
  - whose
  - notes
- id: send-1076
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 1076
  has: "otherRich3D_.potSwap.value(_long)();"
  says: "distributeExternal sends ETH to otherRich3D_ when set"
  for:
  - notes
- id: send-1097
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 1097
  has: "affAddr_.transfer(_aff);"
  says: "distributeExternal sends ETH to affAddr_"
  for:
  - notes
- id: send-1103
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 1103
  has: "agentAddr_.transfer(_agent);"
  says: "distributeExternal sends ETH to agentAddr_"
  for:
  - notes
- id: send-1109
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 1109
  has: "communityAddr_.transfer(_com);"
  says: "distributeExternal sends ETH to communityAddr_"
  for:
  - notes
- id: decl-community
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 518
  has: "communityAddr_ = address(0x1E7360A6f787df468A39AF71411DB5DB70dB7C4e);"
  says: "communityAddr_ is set here (in the constructor)"
  for:
  - notes
- id: decl-foundation
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 519
  has: "FoundationAddr_ = address(0xb1Fa90be11ac08Fca9e5854130EAF9eB595a94E0);"
  says: "FoundationAddr_ is set here (in the constructor)"
  for:
  - notes
- id: decl-aff
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 520
  has: "affAddr_ = address(0x66A300Fc2257B17D6A55c3499AF1FF9308031a77);"
  says: "affAddr_ is set here (in the constructor)"
  for:
  - notes
- id: decl-agent
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 521
  has: "agentAddr_ = address(0x3Ab69d2ac0cD815244A173252457815B3E1F26C4);"
  says: "agentAddr_ is set here (in the constructor)"
  for:
  - notes
- id: setter-other
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  lines:
  - 480
  - 483
  has: "setOtherRich3D"
  says: "the admin can set otherRich3D_ only once (setOtherRich3D)"
  for:
  - notes
- id: other-read
  storage: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  slot: "0x5"
  is: "0x0"
  says: "otherRich3D_ holds no address at the block"
  for:
  - notes
- id: other-branch
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  lines:
  - 1074
  - 1078
  has: "_com = _com.add(_long);"
  says: "when otherRich3D_ holds no address, the pot-swap share goes to communityAddr_"
  for:
  - notes
- id: com-pot
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 987
  has: "uint256 _com = (_pot / 50);"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
- id: com-nt
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 989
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
  from: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  is: 761
  says: "an address new to the PlayerBook would get the next id, 761"
  for:
  - notes
- id: book-own
  call: "0x5d99e9ab040efa45de99a44c8410cf8f61cc3101"
  fn: "getPlayerID(address)(uint256)"
  args:
  - "0x51d63ea9824cf98627febcfcc01dd2f468d8e3b7"
  from: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  is: 161
  says: "player 161's address keeps id 161"
  for:
  - notes
- id: book-addr
  call: "0x5d99e9ab040efa45de99a44c8410cf8f61cc3101"
  fn: "getPlayerAddr(uint256)(address)"
  args:
  - 161
  is: "0x51d63ea9824cf98627febcfcc01dd2f468d8e3b7"
  says: "the PlayerBook lists that address under id 161"
  for:
  - notes
- id: book-all
  call: "0x9999999999999999999999999999999999999999"
  data: "0x00000000"
  override:
    "0x9999999999999999999999999999999999999999":
      code: "0x6001610140525b6102f86101405111610145577f4d0d35ff000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f735d99e9ab040efa45de99a44c8410cf8f61cc31015afa506040516101605261016051156100cc577f10f01eba000000000000000000000000000000000000000000000000000000005f52610160516004526020604060245f735d99e9ab040efa45de99a44c8410cf8f61cc31015afa5060405161014051146100cc5760016101005101610100525b7fde7874f3000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f73df0841d1e970cbb375ddfecd477b2c47904bc06f5afa50604051156101355760405161016051146101355760016101205101610120525b6001610140510161014052610006565b6040610100f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "a loop over all ids: each address has its own id, and the game has the same address for it"
  for:
  - notes
- id: external-caller
  source: "0xdf0841d1e970cbb375ddfecd477b2c47904bc06f"
  file: "Rich3D.sol"
  line: 889
  has: "distributeExternal(_rID, _pID, _eth, _affID, _team, _eventData_)"
  says: "distributeExternal, the only user of otherRich3D_, runs when keys are bought"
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
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size gate, full withdraw payout, and round-end operator share; the PlayerBook has no verified source and otherRich3D_ is still settable once, so it stays a candidate."
  claims: "0d4bae08157122a48fd1a8898508eeb805cf87704772e5573c8d842dd46880a4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source shows withdraw as the only function that pays a player ETH, it goes to the caller's own id, and isHuman refuses any caller with code. The plain player call succeeds and the coded one reverts at the block. The book's writes, the other sends and the setters are each backed by a check."
  claims: "22851a92223d29b9d365de8e32cb3d2d10fdb42b62ca257ddbb57a5e2d267857"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xdf0841d1e970cbb375ddfecd477b2c47904bc06f#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "Humans only"; [player 161](https://etherscan.io/address/0x51d63ea9824cf98627febcfcc01dd2f468d8e3b7), holding 0.077045 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (Rich3D.sol line 555) carries isHuman, which reads the code size of the caller and reverts with "Humans only" unless it is zero (lines 445-446). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 568 and 589). A player's address comes from the PlayerBook at 0x5d99e9AB040efa45DE99a44C8410Cf8f61Cc3101, a constant of the code (line 450). The game writes it itself only for a caller new to the game (lines 944 and 949); otherwise only the PlayerBook may set it (line 922), and it does so only with an id and the address that id was created for. The PlayerBook is unverified; its bytecode gives an address without an id the next number and stores the address under that new number, and no other write there touches a player's address. The other sends of ETH, in buyCore, endRound and distributeExternal (lines 762, 1001, 1006, 1076, 1097, 1103 and 1109), pay communityAddr_, FoundationAddr_, affAddr_, agentAddr_ and otherRich3D_ only. communityAddr_, FoundationAddr_, affAddr_ and agentAddr_ are set in the constructor at lines 518-521. otherRich3D_ holds no address at the block, and the admin's one-shot setter (lines 480-483) can still set it; until then, the pot-swap share goes to communityAddr_ instead (lines 1074-1078 and 1107-1109). That share is taken only when keys are bought (line 889); withdraw and endRound never use otherRich3D_, so the setter can't change what a player withdraws. When a round ends, a share of the pot goes to the operator (lines 987, 989, 1001 and 1006), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "Humans only"; from player 161 (0x51d63ea9824cf98627febcfcc01dd2f468d8e3b7), which has no code and has sent 12 transactions, it succeeds. Its vaults: 0.077045 ETH. No player with a balance holds an EIP-7702 delegation today.
- PlayerBook: its bytecode was walked with symbolic values and every storage write listed. The same walk of NTech3D's verified PlayerBook gives its source's writes. One write stores a player's address, in the function that creates ids.
- Every id was read at the block: each address has its own id, and the game stores the same address.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: left a candidate; its PlayerBook has no verified source, and the admin can still set otherRich3D_ once.
- 2026-12-22: #3778: confirmed; the PlayerBook question is answered from its bytecode, and the open setter only affects a share of new buys.
