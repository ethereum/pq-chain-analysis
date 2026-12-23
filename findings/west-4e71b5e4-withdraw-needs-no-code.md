---
id: west-4e71b5e4-withdraw-needs-no-code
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
  address: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  name: "West"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 924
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
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 215
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 216
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  lines:
  - 502
  - 504
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 534
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 563
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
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
  call: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  data: "0x3ccfd60b"
  from: "0x808b9ad87c774351710a7413f7aad6547eaa2485"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x808b9ad87c774351710a7413f7aad6547eaa2485"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x808b9ad87c774351710a7413f7aad6547eaa2485"
  is: 136
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x808b9ad87c774351710a7413f7aad6547eaa2485"
  is: 36
  says: "the address is player 36 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 36
  is:
  - 0
  - 469445866475800040
  - 0
  says: "player 36 has 0.4694 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-constant
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 130
  has: "PlayerBookInterface constant private PlayerBook"
  says: "the PlayerBook address is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 1120
  has: "require (msg.sender == address(PlayerBook)"
  says: "only the PlayerBook can set a player's address through receivePlayerInfo"
  for:
  - notes
- id: new-caller
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  lines:
  - 1159
  - 1165
  has: "plyr_[_pID].addr = msg.sender;"
  says: "for a caller new to the game, the game writes its address under the id the PlayerBook gives it"
  for:
  - notes
- id: book-getid
  source: "0x19e6d24885d69ecd0beac5f5de5825ad61a73673"
  file: "PlayerBook.sol"
  lines:
  - 410
  - 416
  has: "return (pIDxAddr_[_addr]);"
  says: "the PlayerBook gives a game the id it holds for an address, creating it if needed"
  for:
  - notes
- id: book-pid
  source: "0x19e6d24885d69ecd0beac5f5de5825ad61a73673"
  file: "PlayerBook.sol"
  line: 295
  has: "uint256 _pID = pIDxAddr_[_addr];"
  says: "the PlayerBook sends the game the id it holds for the calling address"
  for:
  - notes
- id: book-new-id
  source: "0x19e6d24885d69ecd0beac5f5de5825ad61a73673"
  file: "PlayerBook.sol"
  lines:
  - 394
  - 398
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address to an id only when it creates that id for a new address"
  for:
  - notes
- id: com-pot
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 1240
  has: "uint256 _com = (_pot / 50);"
  says: "when a round ends, 2% of the pot is the community address's"
  for:
  - whose
  - notes
- id: com-send
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 1257
  has: "community_addr.transfer(_com);"
  says: "the round's community share goes to the community address"
  for:
  - whose
  - notes
- id: send-1371
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 1371
  has: "community_addr.transfer(_com);"
  says: "each buy sends the community address its share"
  for:
  - notes
- id: community-address
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 128
  has: "address community_addr = 0xfd76dB2AF819978d43e07737771c8D9E8bd8cbbF;"
  says: "the community address is set in the code"
  for:
  - notes
- id: activate
  source: "0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0"
  file: "West.sol"
  line: 1503
  has: "function activate()"
  says: "activate starts the game"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (West.sol 211-216) gates withdraw, the only payout to a player (534, 563); other sends go to community_addr (128, no setter); ids keep their address (1150-1165, PlayerBook 394-398)"
  claims: "2d3ba6373979726db0fa48802fbfb078a9b4bb0c60719b68cbb5c9a35a8fa5c2"
related: []
---

## What happens

This game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x4e71b5e47a7e4f8eaccff4ade0e3292f80780cf0#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 36](https://etherscan.io/address/0x808b9ad87c774351710a7413f7aad6547eaa2485), with no code, can withdraw 0.4694 ETH.

## Reviewer notes

### Mechanism

withdraw (West.sol lines 502-504) carries isActivated and isHuman. isHuman reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 215-216). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 534 and 563). A player's address comes from the PlayerBook at 0x19e6d24885d69ecd0beac5f5de5825ad61a73673, a constant of the code (line 130). The game writes it itself only for a caller new to the game, under the id the PlayerBook gives that caller (lines 1159-1165); otherwise only the PlayerBook may set it (line 1120). The PlayerBook gives and sends the id it holds for an address (PlayerBook.sol lines 295, 410-416) and writes an address to an id only when it creates that id for a new address (lines 394-398), so an id keeps the address it was created for. The other sends of ETH pay the community address set in the code (line 128): its share of each buy and 2% of the pot when a round ends (lines 1240, 1257, 1371). activate (line 1503) starts the game. That round-end share makes part of what the game holds the operator's.

### Checks

- At block 26,653,800: activated_ is true; withdraw from WETH (a contract) reverts with "sorry humans only"; from player 36 (0x808b9ad87c774351710a7413f7aad6547eaa2485), which has no code and has sent 136 transactions, it succeeds. Its vaults: 0.4694 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3557: confirmed.
