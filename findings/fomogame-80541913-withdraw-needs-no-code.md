---
id: fomogame-80541913-withdraw-needs-no-code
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
  address: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  name: "FoMoGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x80541913ea10b23a4b63e559a1d0dbea4ae669ac#code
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
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 222
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 223
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  lines:
  - 510
  - 512
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 542
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 571
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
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
  call: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  data: "0x3ccfd60b"
  from: "0x80fcc8f05c4e9fe255a2f43ebc7e7c1dcfb429a9"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x80fcc8f05c4e9fe255a2f43ebc7e7c1dcfb429a9"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x80fcc8f05c4e9fe255a2f43ebc7e7c1dcfb429a9"
  is: 27
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x80fcc8f05c4e9fe255a2f43ebc7e7c1dcfb429a9"
  is: 4
  says: "the address is player 4 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 4
  is:
  - 280834142104259
  - 0
  - 0
  says: "player 4 has 0.0003 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 135
  has: "0x54927f891Cb92bD513fED58f270541844EEB193F"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 1137
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x54927f891cb92bd513fed58f270541844eeb193f"
  file: "PlayerBook.sol"
  line: 397
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x54927f891cb92bd513fed58f270541844eeb193f"
  file: "PlayerBook.sol"
  line: 401
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 1173
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 1182
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1275
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 1275
  has: "address(Team_Forwarder).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "endRound sends ETH to Team_Forwarder"
  for:
  - whose
  - notes
- id: send-1287
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 1287
  has: "address(Team_Forwarder).call.value(_p3d)(bytes4(keccak256(\"deposit()\")))){"
  says: "endRound sends ETH to Team_Forwarder"
  for:
  - notes
- id: send-1389
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 1389
  has: "swapDeposit.transfer(_long);"
  says: "distributeExternal sends ETH to swapDeposit"
  for:
  - notes
- id: send-1392
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 1392
  has: "address(Team_Forwarder).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "distributeExternal sends ETH to Team_Forwarder"
  for:
  - notes
- id: send-1417
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 1417
  has: "address(Team_Forwarder).call.value(_p3d)(bytes4(keccak256(\"deposit()\"))))"
  says: "distributeExternal sends ETH to Team_Forwarder"
  for:
  - notes
- id: decl-team-forwarder
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 134
  has: "ForwarderInterface constant private Team_Forwarder = ForwarderInterface(0xBd4C9a"
  says: "Team_Forwarder is set here"
  for:
  - notes
- id: decl-swapdeposit
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 136
  has: "address private swapDeposit = 0x24F73508ee8FBF5ac39e51C363ff87E736fe659b"
  says: "swapDeposit is set here"
  for:
  - notes
- id: com-pot
  source: "0x80541913ea10b23a4b63e559a1d0dbea4ae669ac"
  file: "FoMoGame.sol"
  line: 1257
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMoGame.sol lines 222-223) gates withdraw (510-512), the only player payout (lines 542 and 571); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "049673b7746d38abc684479eec4add169e5ebe8b310667132c4a3368b090c82d"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x80541913ea10b23a4b63e559a1d0dbea4ae669ac#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 4](https://etherscan.io/address/0x80fcc8f05c4e9fe255a2f43ebc7e7c1dcfb429a9), holding 0.0003 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMoGame.sol lines 510 and 512) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 222-223). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 542 and 571). A player's address comes from PlayerBook at 0x54927f891cb92bd513fed58f270541844eeb193f, a constant of the code (line 135). The game writes it itself only for a caller new to the game (lines 1173 and 1182); otherwise only PlayerBook may set it (line 1137). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 397 and 401), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1275, 1287, 1389, 1392 and 1417), pay Team_Forwarder and swapDeposit only (Team_Forwarder is set at line 134; swapDeposit is set at line 136). When a round ends, a share of the pot goes to the operator (lines 1257 and 1275), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 4 (0x80fcc8f05c4e9fe255a2f43ebc7e7c1dcfb429a9), which has no code and has sent 27 transactions, it succeeds. Its vaults: 0.0003 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
