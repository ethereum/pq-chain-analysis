---
id: duang8-6bfa4245-withdraw-needs-no-code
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
  address: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  name: "Duang8"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6bfa42451ff3df4b491c4c9d933c019f80060593#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 63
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
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 233
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 234
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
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
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 543
  has: "plyr_[_pID].addr.transfer(_eth.sub(_withdrawFee));"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 581
  has: "plyr_[_pID].addr.transfer(_eth.sub(_withdrawFee));"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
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
  call: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  data: "0x3ccfd60b"
  from: "0x8a7c51fccb8149f50327c4dcbc191706f0078c53"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x8a7c51fccb8149f50327c4dcbc191706f0078c53"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x8a7c51fccb8149f50327c4dcbc191706f0078c53"
  is: 34
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x8a7c51fccb8149f50327c4dcbc191706f0078c53"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 445484122159176
  - 13354962632867280
  - 0
  says: "player 7 has 0.0138 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 138
  has: "0xE840E25BaB3F1F02eb1244a3aDC8965F5864f22E"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1078
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xe840e25bab3f1f02eb1244a3adc8965f5864f22e"
  file: "PlayerBook.sol"
  line: 419
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xe840e25bab3f1f02eb1244a3adc8965f5864f22e"
  file: "PlayerBook.sol"
  line: 423
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1114
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1123
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1215
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1215
  has: "shareCom.transfer((_com / 2));"
  says: "endRound sends ETH to shareCom"
  for:
  - whose
  - notes
- id: send-1216
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1216
  has: "admin.transfer((_com / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1339
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1339
  has: "if (address(admin).call.value((_com / 2))() == false)"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1345
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1345
  has: "if (address(shareCom).call.value((_com / 2))() == false)"
  says: "distributeExternal sends ETH to shareCom"
  for:
  - notes
- id: send-1365
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1365
  has: "shareCom.transfer((_amount / 2));"
  says: "distributeExternal sends ETH to shareCom"
  for:
  - notes
- id: send-1366
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1366
  has: "admin.transfer((_amount / 2));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1388
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1388
  has: "groupCut.transfer(_aff1);"
  says: "distributeAff sends ETH to groupCut"
  for:
  - notes
- id: decl-sharecom
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 145
  has: "address private shareCom = 0x2F0839f736197117796967452310F025a330DA45"
  says: "shareCom is set here"
  for:
  - notes
- id: decl-admin
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 144
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: decl-groupcut
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 146
  has: "address private groupCut = 0x2924C3BfA7A20eB7AEcB6c38F4576eDcf7a72Df3"
  says: "groupCut is set here"
  for:
  - notes
- id: com-pot
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 1198
  has: "uint256 _com = (_pot / 10)"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
- id: withdraw-fee
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 537
  has: "_withdrawFee = _eth / 10"
  says: "withdraw keeps a part of each payout as a fee"
  for:
  - notes
- id: withdraw-fee-send
  source: "0x6bfa42451ff3df4b491c4c9d933c019f80060593"
  file: "Duang8.sol"
  line: 540
  has: "shareCom.transfer(_p1);"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (Duang8.sol lines 233-234) gates withdraw (502-504), the only player payout (lines 543 and 581); every other send pays the operator's addresses only. withdraw keeps a part of each payout as an operator fee (537, paid at 540). The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "1f67e458d8050e02a650747313e532aa222a8a8d854d4306caa927c1ab010667"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x6bfa42451ff3df4b491c4c9d933c019f80060593#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0x8a7c51fccb8149f50327c4dcbc191706f0078c53), holding 0.0138 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (Duang8.sol lines 502 and 504) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 233-234). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 543 and 581). A player's address comes from PlayerBook at 0xe840e25bab3f1f02eb1244a3adc8965f5864f22e, a constant of the code (line 138). The game writes it itself only for a caller new to the game (lines 1114 and 1123); otherwise only PlayerBook may set it (line 1078). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 419 and 423), so an id keeps the address it was created for. The other sends of ETH, in distributeAff and distributeExternal and endRound (lines 1215, 1216, 1339, 1345, 1365, 1366 and 1388), pay admin and groupCut and shareCom only (shareCom is set at line 145; admin is set at line 144; groupCut is set at line 146). When a round ends, a share of the pot goes to the operator (lines 1198 and 1215), so part of what the game holds is the operator's. withdraw itself keeps a part of each payout as a fee for the operator's addresses (537 and lines 540, 541, 578 and 579). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 7 (0x8a7c51fccb8149f50327c4dcbc191706f0078c53), which has no code and has sent 34 transactions, it succeeds. Its vaults: 0.0138 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
