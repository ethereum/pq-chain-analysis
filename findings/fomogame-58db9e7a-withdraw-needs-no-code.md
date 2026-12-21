---
id: fomogame-58db9e7a-withdraw-needs-no-code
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
  address: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  name: "FoMoGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x58db9e7a4afca731d824eeefa55ce37666aa3eaf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 713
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
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 221
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 222
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  lines:
  - 509
  - 511
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 541
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 570
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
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
  call: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  data: "0x3ccfd60b"
  from: "0x2176596ef0e65834d45e30b5ceab97c0cd41ddf5"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x2176596ef0e65834d45e30b5ceab97c0cd41ddf5"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x2176596ef0e65834d45e30b5ceab97c0cd41ddf5"
  is: 676
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x2176596ef0e65834d45e30b5ceab97c0cd41ddf5"
  is: 9
  says: "the address is player 9 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 9
  is:
  - 0
  - 383419302197733562
  - 0
  says: "player 9 has 0.3834 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: gate-origin
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 217
  has: "require (_addr == tx.origin);"
  says: "isHuman also requires the caller to be the transaction sender"
  for:
  - notes
- id: book-constant
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 132
  has: "PlayerBookInterface constant private PlayerBook"
  says: "the PlayerBook address is a constant of the code"
  for:
  - notes
- id: new-caller
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  lines:
  - 1175
  - 1181
  has: "plyr_[_pID].addr = msg.sender;"
  says: "for a caller new to the game, the game writes its address under the id the PlayerBook gives it"
  for:
  - notes
- id: book-only
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 1136
  has: "require (msg.sender == address(PlayerBook)"
  says: "only the PlayerBook can set a player's address in the game"
  for:
  - notes
- id: book-pid
  source: "0x463a61560e0eff1a7ec771eeb9fd1c93fb075c2e"
  file: "PlayerBook.sol"
  line: 299
  has: "uint256 _pID = pIDxAddr_[_addr];"
  says: "the PlayerBook sends the game the id it holds for the calling address"
  for:
  - notes
- id: book-new-id
  source: "0x463a61560e0eff1a7ec771eeb9fd1c93fb075c2e"
  file: "PlayerBook.sol"
  lines:
  - 398
  - 402
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address to an id only when it creates that id for a new address"
  for:
  - notes
- id: com-pot
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 1256
  has: "uint256 _com = (_pot / 50);"
  says: "when a round ends, 2% of the pot is the team's"
  for:
  - whose
  - notes
- id: com-send
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 1274
  has: "address(Team_Forwarder).call.value(_com)"
  says: "the round's team share goes to the team forwarder"
  for:
  - whose
  - notes
- id: send-1286
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 1286
  has: "address(Team_Forwarder).call.value(_p3d)"
  says: "another round-end share goes to the team forwarder"
  for:
  - notes
- id: send-1399
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 1399
  has: "backup.transfer(_aff);"
  says: "an unclaimed affiliate share goes to a backup address fixed in the code"
  for:
  - notes
- id: send-1403
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 1403
  has: "address(Team_Forwarder).call.value(_com)"
  says: "each buy sends the team its share"
  for:
  - notes
- id: send-1414
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 1414
  has: "address(Team_Forwarder).call.value(_p3d)"
  says: "each buy sends the team forwarder a second share"
  for:
  - notes
- id: forwarder-constant
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 131
  has: "ForwarderInterface constant private Team_Forwarder"
  says: "the team forwarder is a constant of the code"
  for:
  - notes
- id: activate
  source: "0x58db9e7a4afca731d824eeefa55ce37666aa3eaf"
  file: "FoMoGame.sol"
  line: 1565
  has: "function activate()"
  says: "activate starts the game"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMoGame.sol 217-222) gates withdraw, the only payout to a player (541, 570); other sends go to the forwarder or backup; ids keep their address (1172-1181, PlayerBook 398-402)"
  claims: "3c34129c1777edeabd70b7949b8ae303a3c89424fc38fe16f1799d1f472e78ae"
related: []
---

## What happens

This game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x58db9e7a4afca731d824eeefa55ce37666aa3eaf#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 9](https://etherscan.io/address/0x2176596ef0e65834d45e30b5ceab97c0cd41ddf5), with no code, can withdraw 0.3834 ETH.

## Reviewer notes

### Mechanism

withdraw (FoMoGame.sol lines 509-511) carries isActivated and isHuman. isHuman requires the caller to be the transaction's sender (line 217) and reads the code size of the caller, reverting with "sorry humans only" unless it is zero (lines 221-222). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 541 and 570). A player's address comes from the PlayerBook at 0x463a61560e0eff1a7ec771eeb9fd1c93fb075c2e, a constant of the code (line 132). The game writes it itself only for a caller new to the game, under the id the PlayerBook gives that caller (lines 1172-1181); otherwise only the PlayerBook may set it (line 1136). The PlayerBook sends the game the id it holds for the calling address (PlayerBook.sol line 299) and writes an address to an id only when it creates that id for a new address (lines 398-402), so an id keeps the address it was created for. The other sends of ETH pay addresses fixed in the code: the team forwarder (line 131) its share of each buy and of the pot when a round ends (lines 1274, 1286, 1403, 1414), and a backup address unclaimed affiliate shares (line 1399). activate (line 1565) starts the game. When a round ends, 2% of the pot is the team's (lines 1256, 1274), so part of what the game holds is the operator's.

### Checks

- At block 26,653,800: activated_ is true; withdraw from WETH (a contract) reverts with "sorry humans only"; from player 9 (0x2176596ef0e65834d45e30b5ceab97c0cd41ddf5), which has no code and has sent 676 transactions, it succeeds. Its vaults: 0.3834 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3557: confirmed.
