---
id: fomo3dlong-e19c616f-withdraw-needs-no-code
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
  address: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe19c616ff1efc079792df6b5583d2cf3e6e77d10#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3905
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
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 194
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 195
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  lines:
  - 480
  - 483
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 512
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 541
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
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
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  data: "0x3ccfd60b"
  from: "0x5632ca98e5788eddb2397757aa82d1ed6171e5ad"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x5632ca98e5788eddb2397757aa82d1ed6171e5ad"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x5632ca98e5788eddb2397757aa82d1ed6171e5ad"
  is: 3557
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x5632ca98e5788eddb2397757aa82d1ed6171e5ad"
  is: 34
  says: "the address is player 34 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 34
  is:
  - 0
  - 26727378280946553
  - 0
  says: "player 34 has 0.0267 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  data: "0x3ccfd60b"
  from: "0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 24, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f"
  is: "delegation"
  says: "player 24's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f"
  is: 24
  says: "the delegated address is player 24"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 24
  is:
  - 0
  - 620513082760828
  - 0
  says: "player 24 has 0.0006 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 1142
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 1151
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 1106
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 126
  has: "0xcdE4B62AADdf8c94c78acC47dC26364170e609da"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xcde4b62aaddf8c94c78acc47dc26364170e609da"
  file: "4eb174f1eb9e4a740361d8e8262d969108c6353f_PlayerBook.sol"
  line: 423
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xcde4b62aaddf8c94c78acc47dc26364170e609da"
  file: "4eb174f1eb9e4a740361d8e8262d969108c6353f_PlayerBook.sol"
  line: 427
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1327
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 1327
  has: "reward.transfer(_com);"
  says: "distributeExternal sends ETH to reward"
  for:
  - notes
- id: send-1331
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 1331
  has: "otherF3D_.transfer(_long);"
  says: "distributeExternal sends ETH to otherF3D_"
  for:
  - notes
- id: decl-reward
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 124
  has: "address constant private reward = 0x03164e242C8CBD528a1400B805d796Df02E13544; //"
  says: "reward is set here"
  for:
  - notes
- id: decl-otherf3d
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 123
  has: "address private otherF3D_ = 0x6ccAb77AC0A2a7665E84f2B84b44Ca31beB435eB; // 慈善基金"
  says: "otherF3D_ is set here"
  for:
  - notes
- id: pot-winner
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 1231
  has: "plyr_[_winPID].win = _win.add(plyr_[_winPID].win)"
  says: "when a round ends, the winner is credited its share of the pot"
  for:
  - whose
  - notes
- id: pot-next
  source: "0xe19c616ff1efc079792df6b5583d2cf3e6e77d10"
  file: "FoMo3Dlong.sol"
  line: 1248
  has: "round_[_rID].pot = _res"
  says: "the rest of the pot carries to the next round"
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMo3Dlong.sol 194-195) gates withdraw (480), the only payout to a player (512, 541); other sends go to operator addresses; ids keep their address (1142, 1106); node calls agree"
  claims: "0149db7f3ac25f08f8d0b6e4fc850b4c60e6d8f14aedeac5e30f7072ca15b383"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xe19c616ff1efc079792df6b5583d2cf3e6e77d10#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 34](https://etherscan.io/address/0x5632ca98e5788eddb2397757aa82d1ed6171e5ad), holding 0.0267 ETH, succeeds.
- [Player 24](https://etherscan.io/address/0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f), whose account already holds an EIP-7702 delegation, is refused today with 0.0006 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 480-483) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 194-195). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 512 and 541). A player's address comes from the PlayerBook at 0xcde4b62aaddf8c94c78acc47dc26364170e609da, a constant of the code (line 126). The game writes it itself only for a caller new to the game (lines 1142 and 1151); otherwise only the PlayerBook may set it (line 1106). The PlayerBook writes an address to an id only when it creates that id for a new address (4eb174f1eb9e4a740361d8e8262d969108c6353f_PlayerBook.sol lines 423 and 427), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal (lines 1327 and 1331), pay reward and otherF3D_ only (reward is set at line 124; otherF3D_ is set at line 123). When a round ends, the pot goes to its winner and to the next round (lines 1231 and 1248); the operator takes its fees from each buy as it comes in, so what the game holds is the players'. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 34 (0x5632ca98e5788eddb2397757aa82d1ed6171e5ad), which has no code and has sent 3557 transactions, it succeeds. Its vaults: 0.0267 ETH. Player 24 (0x3c84c7285623e7f7539ff60d6f3cf1c3cccd868f) holds an EIP-7702 delegation and is refused today with 0.0006 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
