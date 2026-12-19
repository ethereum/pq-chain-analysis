---
id: supercard-a8a259af-withdraw-needs-no-code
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
  address: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  name: "SuperCard"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1035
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
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 235
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 236
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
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
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 560
  has: "plyr_[_pID].addr.transfer(ethout);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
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
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  data: "0x3ccfd60b"
  from: "0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3"
  is: 9
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3"
  is: 18
  says: "the address is player 18 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 18
  is:
  - 222854169990066562
  - 15534270746140911
  - 0
  says: "player 18 has 0.2384 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  data: "0x3ccfd60b"
  from: "0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 10, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4"
  is: "delegation"
  says: "player 10's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4"
  is: 10
  says: "the delegated address is player 10"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 10
  is:
  - 0
  - 250466622761267120
  - 0
  says: "player 10 has 0.2505 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 1146
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 1157
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 1110
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 136
  has: "0xbac825cdb506dcf917a7715a4bf3fa1b06abe3e4"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xbac825cdb506dcf917a7715a4bf3fa1b06abe3e4"
  file: "PlayerBook.sol"
  line: 401
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xbac825cdb506dcf917a7715a4bf3fa1b06abe3e4"
  file: "PlayerBook.sol"
  line: 405
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1243
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 1243
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1370
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 1370
  has: "admin.transfer(_p3d);"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 142
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1"
  file: "SuperCard.sol"
  line: 1225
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
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (SuperCard.sol 235-236) gates withdraw (504), the only payout to a player (560); other sends go to operator addresses; ids keep their address (1146, 1110); node calls agree"
  claims: "51695f0b87f460a7d48d82aaf98fcd5304d25decacb64827b02a57b448d120f8"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xa8a259af6ad5e8662a1b0be91e721de8a26c91d1#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 18](https://etherscan.io/address/0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3), holding 0.2384 ETH, succeeds.
- [Player 10](https://etherscan.io/address/0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4), whose account already holds an EIP-7702 delegation, is refused today with 0.2505 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (SuperCard.sol lines 504-506) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 235-236). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (line 560). A player's address comes from the PlayerBook at 0xbac825cdb506dcf917a7715a4bf3fa1b06abe3e4, a constant of the code (line 136). The game writes it itself only for a caller new to the game (lines 1146 and 1157); otherwise only the PlayerBook may set it (line 1110). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 401 and 405), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1243 and 1370), pay admin only (admin is set at line 142). When a round ends, a share of the pot goes to the operator (lines 1225 and 1243), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 18 (0x97a2cb22138fa65e2a22c1ec67fe57bae5c8dfb3), which has no code and has sent 9 transactions, it succeeds. Its vaults: 0.2384 ETH. Player 10 (0x961a78c7ba9bbade8e37dc7248d935e1477ad7b4) holds an EIP-7702 delegation and is refused today with 0.2505 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
