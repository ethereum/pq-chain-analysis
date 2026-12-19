---
id: hx-ab4e6f10-withdraw-needs-no-code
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
  address: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  name: "HX"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab4e6f106fff4e80f8d0689c61d235fc430f629e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 6936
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
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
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
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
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
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  data: "0x3ccfd60b"
  from: "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: 314
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8"
  is: 16
  says: "the address is player 16 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 16
  is:
  - 3896114088433744122
  - 701525788867084
  - 0
  says: "player 16 has 3.8968 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  data: "0x3ccfd60b"
  from: "0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 10, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c"
  is: "delegation"
  says: "player 10's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c"
  is: 10
  says: "the delegated address is player 10"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 0
  - 3750000000000
  says: "player 10 has 0.00000375 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 1157
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 1166
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 1121
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 131
  has: "0xF7ca07Ff0389d5690EB9306c490842D837A3fA49"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xf7ca07ff0389d5690eb9306c490842d837a3fa49"
  file: "PlayerBook.sol"
  line: 394
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xf7ca07ff0389d5690eb9306c490842d837a3fa49"
  file: "PlayerBook.sol"
  line: 398
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1259
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 1259
  has: "community_addr.transfer(_com);"
  says: "endRound sends ETH to community_addr"
  for:
  - whose
  - notes
- id: send-1265
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 1265
  has: "token_community_addr.transfer(_p3d);"
  says: "endRound sends ETH to token_community_addr"
  for:
  - notes
- id: send-1366
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 1366
  has: "token_community_addr.transfer(_p3d);"
  says: "distributeExternal sends ETH to token_community_addr"
  for:
  - notes
- id: send-1381
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 1381
  has: "community_addr.transfer(_com);"
  says: "distributeExternal sends ETH to community_addr"
  for:
  - notes
- id: decl-community-addr
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 129
  has: "address community_addr = 0xb007f725F9260CD57D5e894f3ad33A80F0f02BA3"
  says: "community_addr is set here"
  for:
  - notes
- id: decl-token-community-addr
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 130
  has: "address token_community_addr = 0xBEFB937103A56b866B391b4973F9E8CCb44Bb851"
  says: "token_community_addr is set here"
  for:
  - notes
- id: com-pot
  source: "0xab4e6f106fff4e80f8d0689c61d235fc430f629e"
  file: "HX.sol"
  line: 1241
  has: "uint256 _com = (_pot.mul(2) / 100)"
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
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (HX.sol 216-217) gates withdraw (503), the only payout to a player (535, 564); other sends go to operator addresses; ids keep their address (1157, 1121); node calls agree"
  claims: "28a4c531ba38e78b16251e538f7e00d27939c97a16748ddb1be4e548454d53da"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xab4e6f106fff4e80f8d0689c61d235fc430f629e#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 16](https://etherscan.io/address/0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8), holding 3.8968 ETH, succeeds.
- [Player 10](https://etherscan.io/address/0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c), whose account already holds an EIP-7702 delegation, is refused today with 0.00000375 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (HX.sol lines 503-505) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 216-217). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 535 and 564). A player's address comes from the PlayerBook at 0xf7ca07ff0389d5690eb9306c490842d837a3fa49, a constant of the code (line 131). The game writes it itself only for a caller new to the game (lines 1157 and 1166); otherwise only the PlayerBook may set it (line 1121). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 394 and 398), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1259, 1265, 1366 and 1381), pay community_addr and token_community_addr only (community_addr is set at line 129; token_community_addr is set at line 130). When a round ends, a share of the pot goes to the operator (lines 1241 and 1259), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 16 (0x3e6eaa2eae95c303d79366511ee8c04de1be0ad8), which has no code and has sent 314 transactions, it succeeds. Its vaults: 3.8968 ETH. Player 10 (0x4f7121f7a66324d18b3ad2177a1265edb1c5f79c) holds an EIP-7702 delegation and is refused today with 0.00000375 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
