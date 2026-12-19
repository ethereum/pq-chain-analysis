---
id: suoha-460a5098-withdraw-needs-no-code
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
  address: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  name: "Suoha"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x460a5098248f4aa1a46eec6aac78b7819ea01c42#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2573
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
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 214
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 215
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  lines:
  - 501
  - 503
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 533
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 562
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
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
  call: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  data: "0x3ccfd60b"
  from: "0xe2768806620471d87771da5195a6494800dc700e"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xe2768806620471d87771da5195a6494800dc700e"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xe2768806620471d87771da5195a6494800dc700e"
  is: 912
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe2768806620471d87771da5195a6494800dc700e"
  is: 117
  says: "the address is player 117 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 117
  is:
  - 0
  - 193852195391518639
  - 0
  says: "player 117 has 0.1939 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  data: "0x3ccfd60b"
  from: "0x604503f7c3674e7939160ff14347ee748cba7808"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 25, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x604503f7c3674e7939160ff14347ee748cba7808"
  is: "delegation"
  says: "player 25's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x604503f7c3674e7939160ff14347ee748cba7808"
  is: 25
  says: "the delegated address is player 25"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 25
  is:
  - 0
  - 60697920615066
  - 0
  says: "player 25 has 0.0000606979 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 1155
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 1164
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 1119
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 129
  has: "0xE7198204B2286fDCcc2da2676EaA3af4FD4903BC"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xe7198204b2286fdccc2da2676eaa3af4fd4903bc"
  file: "PlayerBook.sol"
  line: 393
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xe7198204b2286fdccc2da2676eaa3af4fd4903bc"
  file: "PlayerBook.sol"
  line: 397
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1256
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 1256
  has: "community_addr.transfer(_com);"
  says: "endRound sends ETH to community_addr"
  for:
  - whose
  - notes
- id: send-1370
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 1370
  has: "community_addr.transfer(_com);"
  says: "distributeExternal sends ETH to community_addr"
  for:
  - notes
- id: decl-community-addr
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 128
  has: "address community_addr = 0x5707D1322237300fc0a0Be9b3159B0BA41eEfEEF"
  says: "community_addr is set here"
  for:
  - notes
- id: com-pot
  source: "0x460a5098248f4aa1a46eec6aac78b7819ea01c42"
  file: "Suoha.sol"
  line: 1239
  has: "uint256 _com = (_pot.mul(6) / 50)"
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (Suoha.sol 214-215) gates withdraw (501), the only payout to a player (533, 562); other sends go to operator addresses; ids keep their address (1155, 1119); node calls agree"
  claims: "717243e994cd2292804c9292040e15361cec5f3be9802e3b5ba073451550a615"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x460a5098248f4aa1a46eec6aac78b7819ea01c42#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 117](https://etherscan.io/address/0xe2768806620471d87771da5195a6494800dc700e), holding 0.1939 ETH, succeeds.
- [Player 25](https://etherscan.io/address/0x604503f7c3674e7939160ff14347ee748cba7808), whose account already holds an EIP-7702 delegation, is refused today with 0.0000606979 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (Suoha.sol lines 501-503) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 214-215). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 533 and 562). A player's address comes from the PlayerBook at 0xe7198204b2286fdccc2da2676eaa3af4fd4903bc, a constant of the code (line 129). The game writes it itself only for a caller new to the game (lines 1155 and 1164); otherwise only the PlayerBook may set it (line 1119). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 393 and 397), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1256 and 1370), pay community_addr only (community_addr is set at line 128). When a round ends, a share of the pot goes to the operator (lines 1239 and 1256), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 117 (0xe2768806620471d87771da5195a6494800dc700e), which has no code and has sent 912 transactions, it succeeds. Its vaults: 0.1939 ETH. Player 25 (0x604503f7c3674e7939160ff14347ee748cba7808) holds an EIP-7702 delegation and is refused today with 0.0000606979 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
