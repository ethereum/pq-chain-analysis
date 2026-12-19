---
id: fomofair-c355cbb4-withdraw-needs-no-code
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
  address: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  name: "FoMoFAIR"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 261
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
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 217
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 218
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  lines:
  - 504
  - 506
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 536
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 565
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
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
  call: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  data: "0x3ccfd60b"
  from: "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: 254
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: 6
  says: "the address is player 6 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 6
  is:
  - 0
  - 75078046875000100
  - 0
  says: "player 6 has 0.0751 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 1167
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 1176
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 1131
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 130
  has: "0xAcd1aE32f6519ED27eC245462d4154584451bb38"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xacd1ae32f6519ed27ec245462d4154584451bb38"
  file: "PlayerBook.sol"
  line: 377
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xacd1ae32f6519ed27ec245462d4154584451bb38"
  file: "PlayerBook.sol"
  line: 381
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1373
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 1373
  has: "admin.transfer(_com);"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 136
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: pot-kept
  source: "0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654"
  file: "FoMoFAIR.sol"
  line: 1269
  has: "round_[_rID].pot = _pot.add(_p3d).add(_com)"
  says: "when a round ends, the community share stays in the game instead of going to the operator"
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMoFAIR.sol 217-218) gates withdraw (504), the only payout to a player (536, 565); other sends go to operator addresses; ids keep their address (1167, 1131); node calls agree"
  claims: "c6af44b8a9d6b196beeecd856cfd6ffdd49a22bf3db88df34824f31d6275e46d"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xc355cbb42a48b6a63e6738c7e15a8b8918eb6654#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 6](https://etherscan.io/address/0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6), holding 0.0751 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMoFAIR.sol lines 504-506) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 217-218). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 536 and 565). A player's address comes from the PlayerBook at 0xacd1ae32f6519ed27ec245462d4154584451bb38, a constant of the code (line 130). The game writes it itself only for a caller new to the game (lines 1167 and 1176); otherwise only the PlayerBook may set it (line 1131). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 377 and 381), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal (line 1373), pay admin only (admin is set at line 136). When a round ends, no share of the pot goes to the operator (line 1269); the operator takes its fees from each buy as it comes in, so what the game holds is the players'. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 6 (0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6), which has no code and has sent 254 transactions, it succeeds. Its vaults: 0.0751 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
