---
id: bigone-8f71649b-withdraw-needs-no-code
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
  address: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  name: "BigOne"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8f71649bd9404ef7095ae2528762528099a44f45#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 102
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
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 153
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 154
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  lines:
  - 374
  - 376
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 402
  has: "plyr_[_pID].addr.transfer(_eth.sub(_withdrawFee));"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8f71649bd9404ef7095ae2528762528099a44f45"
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
  call: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  data: "0x3ccfd60b"
  from: "0xe27c188521248a49adfc61090d3c8ab7c3754e0a"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xe27c188521248a49adfc61090d3c8ab7c3754e0a"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xe27c188521248a49adfc61090d3c8ab7c3754e0a"
  is: 142
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe27c188521248a49adfc61090d3c8ab7c3754e0a"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 32
  - 3
  - 0
  says: "player 1 has 0. ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  data: "0x3ccfd60b"
  from: "0x901c46fb2d17de6faf6bb3afbfe02dcff1630cf8"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 3, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x901c46fb2d17de6faf6bb3afbfe02dcff1630cf8"
  is: "delegation"
  says: "player 3's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x901c46fb2d17de6faf6bb3afbfe02dcff1630cf8"
  is: 3
  says: "the delegated address is player 3"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 32
  - 3
  - 0
  says: "player 3 has 0. ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: book-const
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 98
  has: "0x5576250692275701eFdE5EEb51596e2D9460790b"
  says: "UserDataManager is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 678
  has: "msg.sender == address(UserDataManager)"
  says: "only UserDataManager may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x5576250692275701efde5eeb51596e2d9460790b"
  file: "UserDataManager.sol"
  line: 266
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x5576250692275701efde5eeb51596e2d9460790b"
  file: "UserDataManager.sol"
  line: 270
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 695
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 702
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-591
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 591
  has: "plyr_[_pID].addr.transfer(msg.value);"
  says: "buyCore sends ETH to plyr_[_pID].addr"
  for:
  - notes
- id: send-762
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 762
  has: "shareCom1.transfer((_p3d.div(2)));"
  says: "distributeExternal sends ETH to shareCom1"
  for:
  - notes
- id: send-763
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 763
  has: "shareCom2.transfer((_p3d.div(10)));"
  says: "distributeExternal sends ETH to shareCom2"
  for:
  - notes
- id: send-764
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 764
  has: "admin.transfer((_p3d.div(10).mul(4)));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-817
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 817
  has: "shareCom1.transfer((_rest.div(2)));"
  says: "distributeWinning sends ETH to shareCom1"
  for:
  - notes
- id: send-818
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 818
  has: "shareCom2.transfer((_rest.div(10)));"
  says: "distributeWinning sends ETH to shareCom2"
  for:
  - notes
- id: send-819
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 819
  has: "admin.transfer((_rest.div(10).mul(4)));"
  says: "distributeWinning sends ETH to admin"
  for:
  - notes
- id: send-824
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 824
  has: "shareCom1.transfer((_amount.div(2)));"
  says: "distributeWinning sends ETH to shareCom1"
  for:
  - notes
- id: send-825
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 825
  has: "shareCom2.transfer((_amount.div(10)));"
  says: "distributeWinning sends ETH to shareCom2"
  for:
  - notes
- id: send-826
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 826
  has: "admin.transfer((_amount.div(10).mul(4)));"
  says: "distributeWinning sends ETH to admin"
  for:
  - notes
- id: decl-sharecom1
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 104
  has: "address private shareCom1 = 0xdcd90eA01E441654C9e8e8fcfBF407781d196287"
  says: "shareCom1 is set here"
  for:
  - notes
- id: decl-sharecom2
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 105
  has: "address private shareCom2 = 0xaF63842fb4A9B3769E0e1b7DAb9C5068dB78d3d3"
  says: "shareCom2 is set here"
  for:
  - notes
- id: decl-admin
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 103
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: withdraw-fee
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 396
  has: "_withdrawFee = _eth.div(5)"
  says: "withdraw keeps a part of each payout as a fee"
  for:
  - notes
- id: withdraw-fee-send
  source: "0x8f71649bd9404ef7095ae2528762528099a44f45"
  file: "BigOne.sol"
  line: 398
  has: "shareCom1.transfer((_withdrawFee.div(2)));"
  says: "the fee goes to the operator's addresses"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (BigOne.sol lines 153-154) gates withdraw (374-376), the only player payout (lines 402); every other send pays the operator's addresses only. withdraw keeps a part of each payout as an operator fee (396, paid at 398). The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "aff3a8d53743fcf9ace2ec04de9625a6f26eeff7103531acd5bd988f83f120e3"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x8f71649bd9404ef7095ae2528762528099a44f45#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xe27c188521248a49adfc61090d3c8ab7c3754e0a), holding 0. ETH, succeeds.
- [Player 3](https://etherscan.io/address/0x901c46fb2d17de6faf6bb3afbfe02dcff1630cf8), whose account already holds an EIP-7702 delegation, is refused today with 0. ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (BigOne.sol lines 374 and 376) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 153-154). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (line 402). A player's address comes from UserDataManager at 0x5576250692275701efde5eeb51596e2d9460790b, a constant of the code (line 98). The game writes it itself only for a caller new to the game (lines 695 and 702); otherwise only UserDataManager may set it (line 678). UserDataManager writes an address to an id only when it creates that id for a new address (UserDataManager.sol lines 266 and 270), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and distributeWinning (lines 762, 763, 764, 817, 818, 819, 824, 825 and 826), pay admin and shareCom1 and shareCom2 only (shareCom1 is set at line 104; shareCom2 is set at line 105; admin is set at line 103). The send in buyCore (line 591) returns a buyer's own ETH in the same transaction. withdraw itself keeps a part of each payout as a fee for the operator's addresses (396 and lines 398, 399 and 400). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 1 (0xe27c188521248a49adfc61090d3c8ab7c3754e0a), which has no code and has sent 142 transactions, it succeeds. Its vaults: 0. ETH. Player 3 (0x901c46fb2d17de6faf6bb3afbfe02dcff1630cf8) holds an EIP-7702 delegation and is refused today with 0. ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
