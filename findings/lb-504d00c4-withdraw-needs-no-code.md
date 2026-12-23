---
id: lb-504d00c4-withdraw-needs-no-code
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
  address: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  name: "LB"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x504d00c4ad9df0783ef745a19130266667ffa888#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 150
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
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 214
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 215
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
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
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 533
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 562
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x504d00c4ad9df0783ef745a19130266667ffa888"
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
  call: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  data: "0x3ccfd60b"
  from: "0x3661647405af4cf29a4843722dc103e5d81c7949"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x3661647405af4cf29a4843722dc103e5d81c7949"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x3661647405af4cf29a4843722dc103e5d81c7949"
  is: 67
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3661647405af4cf29a4843722dc103e5d81c7949"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 95382625347807491
  - 0
  says: "player 3 has 0.0954 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 129
  has: "0x392063fCb96E78Eb4b51d8faee3F5e1792959F67"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 1119
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x392063fcb96e78eb4b51d8faee3f5e1792959f67"
  file: "PlayerBook.sol"
  line: 394
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x392063fcb96e78eb4b51d8faee3f5e1792959f67"
  file: "PlayerBook.sol"
  line: 398
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 1155
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 1164
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1256
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 1256
  has: "community_addr.transfer(_com);"
  says: "endRound sends ETH to community_addr"
  for:
  - whose
  - notes
- id: send-1371
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 1371
  has: "community_addr.transfer(_com);"
  says: "distributeExternal sends ETH to community_addr"
  for:
  - notes
- id: decl-community-addr
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
  line: 128
  has: "address community_addr = 0x3661647405Af4cf29a4843722dC103e5D81C7949"
  says: "community_addr is set here"
  for:
  - notes
- id: com-pot
  source: "0x504d00c4ad9df0783ef745a19130266667ffa888"
  file: "LB.sol"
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
- who: "skylenet:T-01a28c10-396e-70e6-ad1b-3bb34f4aa12d, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (LB.sol lines 214-215) gates withdraw (501-503), the only player payout (lines 533 and 562); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "aac013cd0b65218dc06ef01da09624bc38dfa1f7c8da3b69096a43973326e6a5"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x504d00c4ad9df0783ef745a19130266667ffa888#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0x3661647405af4cf29a4843722dc103e5d81c7949), holding 0.0954 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (LB.sol lines 501 and 503) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 214-215). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 533 and 562). A player's address comes from PlayerBook at 0x392063fcb96e78eb4b51d8faee3f5e1792959f67, a constant of the code (line 129). The game writes it itself only for a caller new to the game (lines 1155 and 1164); otherwise only PlayerBook may set it (line 1119). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 394 and 398), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1256 and 1371), pay community_addr only (community_addr is set at line 128). When a round ends, a share of the pot goes to the operator (lines 1239 and 1256), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 3 (0x3661647405af4cf29a4843722dc103e5d81c7949), which has no code and has sent 67 transactions, it succeeds. Its vaults: 0.0954 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
