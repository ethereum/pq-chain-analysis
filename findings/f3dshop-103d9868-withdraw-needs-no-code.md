---
id: f3dshop-103d9868-withdraw-needs-no-code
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
  address: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  name: "F3DShop"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1613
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
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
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
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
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
  call: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  data: "0x3ccfd60b"
  from: "0x1f9bcd79b7d964c0da124c94c990c069a44e0ce9"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x1f9bcd79b7d964c0da124c94c990c069a44e0ce9"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x1f9bcd79b7d964c0da124c94c990c069a44e0ce9"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x1f9bcd79b7d964c0da124c94c990c069a44e0ce9"
  is: 36
  says: "the address is player 36 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 36
  is:
  - 0
  - 286344181530903276
  - 0
  says: "player 36 has 0.2863 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  data: "0x3ccfd60b"
  from: "0x689111bdcf94c44e23814bba772912dca0c21704"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 95, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x689111bdcf94c44e23814bba772912dca0c21704"
  is: "delegation"
  says: "player 95's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x689111bdcf94c44e23814bba772912dca0c21704"
  is: 95
  says: "the delegated address is player 95"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 95
  is:
  - 0
  - 46912910406263
  - 0
  says: "player 95 has 0.0000469129 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 1166
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 1175
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 1130
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 128
  has: "0x077c6697C0e6861b0e058bc3D5ba77b9f37434C6"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x077c6697c0e6861b0e058bc3d5ba77b9f37434c6"
  file: "PlayerBook.sol"
  line: 458
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x077c6697c0e6861b0e058bc3d5ba77b9f37434c6"
  file: "PlayerBook.sol"
  line: 462
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1269
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 1269
  has: "coin_base.transfer(_com);"
  says: "endRound sends ETH to coin_base"
  for:
  - whose
  - notes
- id: send-1374
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 1374
  has: "address(coin_base).call.value(_com)())"
  says: "distributeExternal sends ETH to coin_base"
  for:
  - notes
- id: send-1406
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 1406
  has: "coin_base.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to coin_base"
  for:
  - notes
- id: decl-coin-base
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 135
  has: "address private coin_base = 0x4D79AAe78608CF0317F4f785cAF449faDC1ff983"
  says: "coin_base is set here"
  for:
  - notes
- id: com-pot
  source: "0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4"
  file: "F3DShop.sol"
  line: 1250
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
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (F3DShop.sol 216-217) gates withdraw (503), the only payout to a player (535, 564); other sends go to operator addresses; ids keep their address (1166, 1130); node calls agree"
  claims: "61b851b1f639904e6ce1707b4c8184defff0c9a11c36a582d65a27142f0d1535"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x103d98686ced96f1d2cf1a0d1eabdd63c9c027e4#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 36](https://etherscan.io/address/0x1f9bcd79b7d964c0da124c94c990c069a44e0ce9), holding 0.2863 ETH, succeeds.
- [Player 95](https://etherscan.io/address/0x689111bdcf94c44e23814bba772912dca0c21704), whose account already holds an EIP-7702 delegation, is refused today with 0.0000469129 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (F3DShop.sol lines 503-505) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 216-217). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 535 and 564). A player's address comes from the PlayerBook at 0x077c6697c0e6861b0e058bc3d5ba77b9f37434c6, a constant of the code (line 128). The game writes it itself only for a caller new to the game (lines 1166 and 1175); otherwise only the PlayerBook may set it (line 1130). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 458 and 462), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1269, 1374 and 1406), pay coin_base only (coin_base is set at line 135). When a round ends, a share of the pot goes to the operator (lines 1250 and 1269), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 36 (0x1f9bcd79b7d964c0da124c94c990c069a44e0ce9), which has no code and has sent 6 transactions, it succeeds. Its vaults: 0.2863 ETH. Player 95 (0x689111bdcf94c44e23814bba772912dca0c21704) holds an EIP-7702 delegation and is refused today with 0.0000469129 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
