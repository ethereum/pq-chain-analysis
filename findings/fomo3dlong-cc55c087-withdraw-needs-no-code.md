---
id: fomo3dlong-cc55c087-withdraw-needs-no-code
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
  address: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2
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
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 206
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 207
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  lines:
  - 493
  - 495
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 525
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 554
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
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
  call: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  data: "0x3ccfd60b"
  from: "0xc49739b31770351d46f73c5e9802d90790abbcdf"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xc49739b31770351d46f73c5e9802d90790abbcdf"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xc49739b31770351d46f73c5e9802d90790abbcdf"
  is: 349
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xc49739b31770351d46f73c5e9802d90790abbcdf"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 7500000000000
  says: "player 1 has 0.0000075 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  data: "0x3ccfd60b"
  from: "0x1060d45b684b0de0fdf813b58865f1b0a3502a43"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 131, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x1060d45b684b0de0fdf813b58865f1b0a3502a43"
  is: "delegation"
  says: "player 131's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x1060d45b684b0de0fdf813b58865f1b0a3502a43"
  is: 131
  says: "the delegated address is player 131"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 131
  is:
  - 0
  - 31157918633353208
  - 0
  says: "player 131 has 0.0312 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: book-const
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 121
  has: "0x46162369F33ac6Cf7A21f093F676619C9264629f"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 1120
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x46162369f33ac6cf7a21f093f676619c9264629f"
  file: "PlayerBook.sol"
  line: 360
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x46162369f33ac6cf7a21f093f676619c9264629f"
  file: "PlayerBook.sol"
  line: 364
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 1156
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 1165
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1257
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 1257
  has: "com.transfer(_com);"
  says: "endRound sends ETH to com"
  for:
  - whose
  - notes
- id: send-1369
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 1369
  has: "com.transfer(_com);"
  says: "distributeExternal sends ETH to com"
  for:
  - notes
- id: decl-com
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 124
  has: "address private com = 0xF2bE09314d0F044a537eb4c3d15E2a76feBDD662"
  says: "com is set here"
  for:
  - notes
- id: com-pot
  source: "0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b"
  file: "FoMo3Dlong.sol"
  line: 1240
  has: "uint256 _com = (_pot / 10)"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3Dlong.sol lines 206-207) gates withdraw (493-495), the only player payout (lines 525 and 554); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "8e3992358ca5f71f859f800e5854f1c73a933989888e4e8ed3270a98ffe2656e"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xcc55c087d027c5dd3b0f3c28280c3a3fdd798c8b#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xc49739b31770351d46f73c5e9802d90790abbcdf), holding 0.0000075 ETH, succeeds.
- [Player 131](https://etherscan.io/address/0x1060d45b684b0de0fdf813b58865f1b0a3502a43), whose account already holds an EIP-7702 delegation, is refused today with 0.0312 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 493 and 495) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 206-207). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 525 and 554). A player's address comes from PlayerBook at 0x46162369f33ac6cf7a21f093f676619c9264629f, a constant of the code (line 121). The game writes it itself only for a caller new to the game (lines 1156 and 1165); otherwise only PlayerBook may set it (line 1120). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 360 and 364), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1257 and 1369), pay com only (com is set at line 124). When a round ends, a share of the pot goes to the operator (lines 1240 and 1257), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 1 (0xc49739b31770351d46f73c5e9802d90790abbcdf), which has no code and has sent 349 transactions, it succeeds. Its vaults: 0.0000075 ETH. Player 131 (0x1060d45b684b0de0fdf813b58865f1b0a3502a43) holds an EIP-7702 delegation and is refused today with 0.0312 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
