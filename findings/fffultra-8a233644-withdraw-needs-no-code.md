---
id: fffultra-8a233644-withdraw-needs-no-code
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
  address: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  name: "FFFultra"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a233644e464b382a48a3ff4b00752bef73be465#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 233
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
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 226
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 227
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  lines:
  - 513
  - 515
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 545
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 574
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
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
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  data: "0x3ccfd60b"
  from: "0x4057f863e6d10086c0b35eb17c2f918bb23ec602"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x4057f863e6d10086c0b35eb17c2f918bb23ec602"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x4057f863e6d10086c0b35eb17c2f918bb23ec602"
  is: 39
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x4057f863e6d10086c0b35eb17c2f918bb23ec602"
  is: 9
  says: "the address is player 9 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 9
  is:
  - 23427012099326833
  - 53540921452368776
  - 0
  says: "player 9 has 0.0770 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 202
  has: "PlayerBook = _PlayerBook"
  says: "the constructor sets the PlayerBook"
  for:
  - notes
- id: book-read
  storage: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  slot: "0x0"
  is: "0xac205677160a31d6db2c6b55c709c86e8138469b"
  says: "the PlayerBook the game holds at the block"
  for:
  - notes
- id: book-only
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 1140
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xac205677160a31d6db2c6b55c709c86e8138469b"
  file: "PlayerBook.sol"
  line: 424
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xac205677160a31d6db2c6b55c709c86e8138469b"
  file: "PlayerBook.sol"
  line: 428
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 1176
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 1185
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1279
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 1279
  has: "yyyy.transfer((_com.mul(80)/100));"
  says: "endRound sends ETH to yyyy"
  for:
  - whose
  - notes
- id: send-1280
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 1280
  has: "gggg.transfer((_com.sub((_com.mul(80)/100))));"
  says: "endRound sends ETH to gggg"
  for:
  - notes
- id: send-1412
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 1412
  has: "yyyy.transfer((_com.mul(80)/100));"
  says: "distributeExternal sends ETH to yyyy"
  for:
  - notes
- id: send-1413
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 1413
  has: "gggg.transfer((_com.sub((_com.mul(80)/100))));"
  says: "distributeExternal sends ETH to gggg"
  for:
  - notes
- id: decl-yyyy
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 203
  has: "yyyy = _yyyy"
  says: "yyyy is set here (in constructor)"
  for:
  - notes
- id: decl-gggg
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 204
  has: "gggg = _gggg"
  says: "gggg is set here (in constructor)"
  for:
  - notes
- id: com-pot
  source: "0x8a233644e464b382a48a3ff4b00752bef73be465"
  file: "FFFultra.sol"
  line: 1260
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FFFultra.sol lines 226-227) gates withdraw (513-515), the only player payout (lines 545 and 574); every other send pays the operator's addresses only. The PlayerBook is read from the game at the block (slot 0x0). The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "c65ddde5ea5fb5d5cbfa74deb1116140a0d97ca467f8bdb3ea34d3162539f3b7"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x8a233644e464b382a48a3ff4b00752bef73be465#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 9](https://etherscan.io/address/0x4057f863e6d10086c0b35eb17c2f918bb23ec602), holding 0.0770 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FFFultra.sol lines 513 and 515) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 226-227). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 545 and 574). A player's address comes from PlayerBook at 0xac205677160a31d6db2c6b55c709c86e8138469b, read from the game at the block. The game writes it itself only for a caller new to the game (lines 1176 and 1185); otherwise only PlayerBook may set it (line 1140). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 424 and 428), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1279, 1280, 1412 and 1413), pay gggg and yyyy only (yyyy is set at line 203, in constructor; gggg is set at line 204, in constructor). When a round ends, a share of the pot goes to the operator (lines 1260 and 1279), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 9 (0x4057f863e6d10086c0b35eb17c2f918bb23ec602), which has no code and has sent 39 transactions, it succeeds. Its vaults: 0.0770 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
