---
id: ok3d-ecff8fc2-withdraw-needs-no-code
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
  address: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  name: "OK3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xecff8fc2a19f83fc855618704f38725756dbcae3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 196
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
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 231
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 232
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  lines:
  - 518
  - 520
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 550
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 579
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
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
  call: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  data: "0x3ccfd60b"
  from: "0x00b38ed3152d476a06693cd4482d6839b24eda51"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x00b38ed3152d476a06693cd4482d6839b24eda51"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x00b38ed3152d476a06693cd4482d6839b24eda51"
  is: 3
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x00b38ed3152d476a06693cd4482d6839b24eda51"
  is: 12
  says: "the address is player 12 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 12
  is:
  - 80262250549116348
  - 708965721728908
  - 0
  says: "player 12 has 0.0810 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 137
  has: "0x5015A6E288FF4AC0c62bf1DA237c24c3Fb849188"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 1145
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x5015a6e288ff4ac0c62bf1da237c24c3fb849188"
  file: "PlayerBook.sol"
  line: 398
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x5015a6e288ff4ac0c62bf1da237c24c3fb849188"
  file: "PlayerBook.sol"
  line: 402
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 1181
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 1190
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1284
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 1284
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1389
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 1389
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1425
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 1425
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 143
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0xecff8fc2a19f83fc855618704f38725756dbcae3"
  file: "OK3D.sol"
  line: 1265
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
- who: "skylenet:T-01a28c10-396e-70e6-ad1b-3bb34f4aa12d, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (OK3D.sol lines 231-232) gates withdraw (518-520), the only player payout (lines 550 and 579); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "1e4116305ffeefba56de233f76a257238b74c05f9ea840be5e7fa91547d81fb8"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xecff8fc2a19f83fc855618704f38725756dbcae3#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 12](https://etherscan.io/address/0x00b38ed3152d476a06693cd4482d6839b24eda51), holding 0.0810 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (OK3D.sol lines 518 and 520) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 231-232). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 550 and 579). A player's address comes from PlayerBook at 0x5015a6e288ff4ac0c62bf1da237c24c3fb849188, a constant of the code (line 137). The game writes it itself only for a caller new to the game (lines 1181 and 1190); otherwise only PlayerBook may set it (line 1145). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 398 and 402), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1284, 1389 and 1425), pay admin only (admin is set at line 143). When a round ends, a share of the pot goes to the operator (lines 1265 and 1284), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 12 (0x00b38ed3152d476a06693cd4482d6839b24eda51), which has no code and has sent 3 transactions, it succeeds. Its vaults: 0.0810 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
