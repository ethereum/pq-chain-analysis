---
id: mc2long-cc8aabf5-withdraw-needs-no-code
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
  address: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  name: "MC2long"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcc8aabf5199a93c6cff2495761cbb70e056b41a5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 7746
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
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 208
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 209
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  lines:
  - 491
  - 493
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 523
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 552
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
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
  call: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  data: "0x3ccfd60b"
  from: "0xdfc50483a49049d45542b1b21cbab9cd0a08c390"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xdfc50483a49049d45542b1b21cbab9cd0a08c390"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xdfc50483a49049d45542b1b21cbab9cd0a08c390"
  is: 10
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xdfc50483a49049d45542b1b21cbab9cd0a08c390"
  is: 60
  says: "the address is player 60 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 60
  is:
  - 17074577387052642
  - 1895986423822285711
  - 0
  says: "player 60 has 1.9131 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  data: "0x3ccfd60b"
  from: "0xd77494d1326448ed1140913893e5ab1d381e1290"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 203, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xd77494d1326448ed1140913893e5ab1d381e1290"
  is: "delegation"
  says: "player 203's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xd77494d1326448ed1140913893e5ab1d381e1290"
  is: 203
  says: "the delegated address is player 203"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 203
  is:
  - 0
  - 77500000000000
  - 0
  says: "player 203 has 0.0000775 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1142
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1151
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1106
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 134
  has: "0xfEc91702792A45070AD7F4Bb07Ed678B863Bc722"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xfec91702792a45070ad7f4bb07ed678b863bc722"
  file: "PlayerBook.sol"
  line: 446
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xfec91702792a45070ad7f4bb07ed678b863bc722"
  file: "PlayerBook.sol"
  line: 450
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1244
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1244
  has: "address(Jekyll_Island_Inc).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "endRound sends ETH to Jekyll_Island_Inc"
  for:
  - whose
  - notes
- id: send-1261
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1261
  has: "Divies.deposit.value(_up)();"
  says: "endRound sends ETH to Divies"
  for:
  - notes
- id: send-1358
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1358
  has: "address(Jekyll_Island_Inc).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "distributeExternal sends ETH to Jekyll_Island_Inc"
  for:
  - notes
- id: send-1372
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1372
  has: "otherMC2_.potSwap.value(_long)();"
  says: "distributeExternal sends ETH to otherMC2_"
  for:
  - notes
- id: send-1391
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1391
  has: "Divies.deposit.value(_up)();"
  says: "distributeExternal sends ETH to Divies"
  for:
  - notes
- id: decl-jekyll-island-inc
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 133
  has: "JIincForwarderInterface constant private Jekyll_Island_Inc = JIincForwarderInter"
  says: "Jekyll_Island_Inc is set here"
  for:
  - notes
- id: decl-divies
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 132
  has: "DiviesInterface constant private Divies = DiviesInterface(0x33F43Dd20855979f617a"
  says: "Divies is set here"
  for:
  - notes
- id: decl-othermc2
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1578
  has: "otherMC2_ = otherMC2(_otherMC2)"
  says: "otherMC2_ is set here (in setOtherFomo)"
  for:
  - notes
- id: com-pot
  source: "0xcc8aabf5199a93c6cff2495761cbb70e056b41a5"
  file: "MC2long.sol"
  line: 1226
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (MC2long.sol 208-209) gates withdraw (491), the only payout to a player (523, 552); other sends go to operator addresses; ids keep their address (1142, 1106); node calls agree"
  claims: "4f67a585ea82b24bb194cae00e56f566f7043b78235955e1d8629be53dd0b909"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xcc8aabf5199a93c6cff2495761cbb70e056b41a5#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 60](https://etherscan.io/address/0xdfc50483a49049d45542b1b21cbab9cd0a08c390), holding 1.9131 ETH, succeeds.
- [Player 203](https://etherscan.io/address/0xd77494d1326448ed1140913893e5ab1d381e1290), whose account already holds an EIP-7702 delegation, is refused today with 0.0000775 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (MC2long.sol lines 491-493) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 208-209). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 523 and 552). A player's address comes from the PlayerBook at 0xfec91702792a45070ad7f4bb07ed678b863bc722, a constant of the code (line 134). The game writes it itself only for a caller new to the game (lines 1142 and 1151); otherwise only the PlayerBook may set it (line 1106). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 446 and 450), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1244, 1261, 1358, 1372 and 1391), pay Jekyll_Island_Inc and Divies and otherMC2_ only (Jekyll_Island_Inc is set at line 133; Divies is set at line 132; otherMC2_ is set at line 1578, in setOtherFomo). When a round ends, a share of the pot goes to the operator (lines 1226 and 1244), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 60 (0xdfc50483a49049d45542b1b21cbab9cd0a08c390), which has no code and has sent 10 transactions, it succeeds. Its vaults: 1.9131 ETH. Player 203 (0xd77494d1326448ed1140913893e5ab1d381e1290) holds an EIP-7702 delegation and is refused today with 0.0000775 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
