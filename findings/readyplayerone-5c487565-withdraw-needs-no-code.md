---
id: readyplayerone-5c487565-withdraw-needs-no-code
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
  address: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  name: "ReadyPlayerONE"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5c487565174d88a10bfd5fc2e3da27eea562ed57#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 72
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
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 218
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 219
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  lines:
  - 505
  - 507
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 537
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 566
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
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
  call: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  data: "0x3ccfd60b"
  from: "0xf38ce89f0e7c0057fce8dc1e8dcbb36a2366e8c5"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xf38ce89f0e7c0057fce8dc1e8dcbb36a2366e8c5"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xf38ce89f0e7c0057fce8dc1e8dcbb36a2366e8c5"
  is: 21
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xf38ce89f0e7c0057fce8dc1e8dcbb36a2366e8c5"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 1276000000000015
  - 46927500008203102
  - 0
  says: "player 3 has 0.0482 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 138
  has: "0xB598a3b241d889b486281967805165B3CFf4e43d"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 1132
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xb598a3b241d889b486281967805165b3cff4e43d"
  file: "PlayerBook.sol"
  line: 376
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xb598a3b241d889b486281967805165b3cff4e43d"
  file: "PlayerBook.sol"
  line: 380
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 1168
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 1177
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1270
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 1270
  has: "community_addr.transfer(_com);"
  says: "endRound sends ETH to community_addr"
  for:
  - whose
  - notes
- id: send-1378
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 1378
  has: "community_addr.transfer(_com);"
  says: "distributeExternal sends ETH to community_addr"
  for:
  - notes
- id: send-1383
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 1383
  has: "marketing_addr.transfer(_long);"
  says: "distributeExternal sends ETH to marketing_addr"
  for:
  - notes
- id: decl-community-addr
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 135
  has: "address community_addr = 0xa4E39A9e503Ce2a4f7d416096CF5E2d2922F092e"
  says: "community_addr is set here"
  for:
  - notes
- id: decl-marketing-addr
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 136
  has: "address marketing_addr = 0x2bcF32E60c1Bc6D0574c803253Fd09e46FBf00C9"
  says: "marketing_addr is set here"
  for:
  - notes
- id: com-pot
  source: "0x5c487565174d88a10bfd5fc2e3da27eea562ed57"
  file: "ReadyPlayerONE.sol"
  line: 1252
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (ReadyPlayerONE.sol lines 218-219) gates withdraw (505-507), the only player payout (lines 537 and 566); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "a71e95f3c7a2c657a87b9883514ee6f5e08e4aa7309a9b1233dce6dfea0f3a4f"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x5c487565174d88a10bfd5fc2e3da27eea562ed57#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0xf38ce89f0e7c0057fce8dc1e8dcbb36a2366e8c5), holding 0.0482 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (ReadyPlayerONE.sol lines 505 and 507) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 218-219). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 537 and 566). A player's address comes from PlayerBook at 0xb598a3b241d889b486281967805165b3cff4e43d, a constant of the code (line 138). The game writes it itself only for a caller new to the game (lines 1168 and 1177); otherwise only PlayerBook may set it (line 1132). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 376 and 380), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1270, 1378 and 1383), pay community_addr and marketing_addr only (community_addr is set at line 135; marketing_addr is set at line 136). When a round ends, a share of the pot goes to the operator (lines 1252 and 1270), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 3 (0xf38ce89f0e7c0057fce8dc1e8dcbb36a2366e8c5), which has no code and has sent 21 transactions, it succeeds. Its vaults: 0.0482 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
