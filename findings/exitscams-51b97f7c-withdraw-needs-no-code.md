---
id: exitscams-51b97f7c-withdraw-needs-no-code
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
  address: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  name: "ExitScams"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51b97f7c35b126379e6d88f52114ce5a24bb83be#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15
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
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  lines:
  - 503
  - 505
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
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
  call: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  data: "0x3ccfd60b"
  from: "0x44c4fa4e8c0fbb9f903c542525aa3db50317cf41"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x44c4fa4e8c0fbb9f903c542525aa3db50317cf41"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x44c4fa4e8c0fbb9f903c542525aa3db50317cf41"
  is: 19
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x44c4fa4e8c0fbb9f903c542525aa3db50317cf41"
  is: 6
  says: "the address is player 6 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 6
  is:
  - 3244046625000014
  - 2454518281250016
  - 0
  says: "player 6 has 0.0057 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 131
  has: "0x1DD1EF4696B14C82eB199f7BB13F2f0059cb6382"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 1121
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x1dd1ef4696b14c82eb199f7bb13f2f0059cb6382"
  file: "PlayerBook.sol"
  line: 396
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x1dd1ef4696b14c82eb199f7bb13f2f0059cb6382"
  file: "PlayerBook.sol"
  line: 400
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 1157
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 1166
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1258
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 1258
  has: "community1.transfer(_com/2);"
  says: "endRound sends ETH to community1"
  for:
  - whose
  - notes
- id: send-1259
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 1259
  has: "community2.transfer(_com/2);"
  says: "endRound sends ETH to community2"
  for:
  - notes
- id: send-1373
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 1373
  has: "community1.transfer(_com/2);"
  says: "distributeExternal sends ETH to community1"
  for:
  - notes
- id: send-1374
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 1374
  has: "community2.transfer(_com/2);"
  says: "distributeExternal sends ETH to community2"
  for:
  - notes
- id: decl-community1
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 129
  has: "address private community1 = 0x28a52B6FB427cf299b67f68835c7A37Bf80db915"
  says: "community1 is set here"
  for:
  - notes
- id: decl-community2
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 130
  has: "address private community2 = 0x366b8C3Dd186A29dCaA9C148F39cdf741997A168"
  says: "community2 is set here"
  for:
  - notes
- id: com-pot
  source: "0x51b97f7c35b126379e6d88f52114ce5a24bb83be"
  file: "ExitScams.sol"
  line: 1241
  has: "uint256 _com = (_pot.mul(11) / 50)"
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
- who: "skylenet:T-01a28c10-396e-70e6-ad1b-3bb34f4aa12d, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (ExitScams.sol lines 216-217) gates withdraw (503-505), the only player payout (lines 535 and 564); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "dcba90d68556470ef36428731798a34811be2a308976da8f24599d7d8e759dde"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x51b97f7c35b126379e6d88f52114ce5a24bb83be#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 6](https://etherscan.io/address/0x44c4fa4e8c0fbb9f903c542525aa3db50317cf41), holding 0.0057 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (ExitScams.sol lines 503 and 505) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 216-217). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 535 and 564). A player's address comes from PlayerBook at 0x1dd1ef4696b14c82eb199f7bb13f2f0059cb6382, a constant of the code (line 131). The game writes it itself only for a caller new to the game (lines 1157 and 1166); otherwise only PlayerBook may set it (line 1121). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 396 and 400), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1258, 1259, 1373 and 1374), pay community1 and community2 only (community1 is set at line 129; community2 is set at line 130). When a round ends, a share of the pot goes to the operator (lines 1241 and 1258), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 6 (0x44c4fa4e8c0fbb9f903c542525aa3db50317cf41), which has no code and has sent 19 transactions, it succeeds. Its vaults: 0.0057 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
