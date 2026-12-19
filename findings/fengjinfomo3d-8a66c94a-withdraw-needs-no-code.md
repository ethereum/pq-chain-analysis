---
id: fengjinfomo3d-8a66c94a-withdraw-needs-no-code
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
  address: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  name: "FengJinFoMo3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a66c94ada376fb7c64cccf2f01c238b9075bda2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 11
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
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 223
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 224
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  lines:
  - 514
  - 516
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 546
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 575
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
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
  call: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  data: "0x3ccfd60b"
  from: "0xf51e57f12ed5d44761d4480633fd6c5632a5b2b1"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xf51e57f12ed5d44761d4480633fd6c5632a5b2b1"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xf51e57f12ed5d44761d4480633fd6c5632a5b2b1"
  is: 80
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xf51e57f12ed5d44761d4480633fd6c5632a5b2b1"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 1063201999724508
  - 6085012498277310
  - 0
  says: "player 3 has 0.0071 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 136
  has: "0xD60d353610D9a5Ca478769D371b53CEfAA7B6E4c"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 1071
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xd60d353610d9a5ca478769d371b53cefaa7b6e4c"
  file: "PlayerBook.sol"
  line: 445
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xd60d353610d9a5ca478769d371b53cefaa7b6e4c"
  file: "PlayerBook.sol"
  line: 449
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 1110
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 1121
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1236
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 1236
  has: "specAddr.transfer(_p3d);"
  says: "endRound sends ETH to specAddr"
  for:
  - whose
  - notes
- id: send-1348
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 1348
  has: "specAddr.transfer(_long);"
  says: "distributeExternal sends ETH to specAddr"
  for:
  - notes
- id: send-1368
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 1368
  has: "specAddr.transfer(_p3d);"
  says: "distributeExternal sends ETH to specAddr"
  for:
  - notes
- id: send-1548
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 1548
  has: "specAddr.transfer(round_[rID_].pot.sub(50 * 100000000));"
  says: "take sends ETH to specAddr"
  for:
  - notes
- id: send-1551
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 1551
  has: "specAddr.transfer(airDropPot_.sub(50 * 100000000));"
  says: "take sends ETH to specAddr"
  for:
  - notes
- id: decl-specaddr
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 134
  has: "address specAddr = 0xF51E57F12ED5d44761d4480633FD6c5632A5B2B1"
  says: "specAddr is set here"
  for:
  - notes
- id: com-pot
  source: "0x8a66c94ada376fb7c64cccf2f01c238b9075bda2"
  file: "FengJinFoMo3D.sol"
  line: 1200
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FengJinFoMo3D.sol lines 223-224) gates withdraw (514-516), the only player payout (lines 546 and 575); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "24f9b89a71d9dc8d17838e60b26fa7487e63868423715e18651e73edada3b287"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x8a66c94ada376fb7c64cccf2f01c238b9075bda2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0xf51e57f12ed5d44761d4480633fd6c5632a5b2b1), holding 0.0071 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FengJinFoMo3D.sol lines 514 and 516) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 223-224). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 546 and 575). A player's address comes from PlayerBook at 0xd60d353610d9a5ca478769d371b53cefaa7b6e4c, a constant of the code (line 136). The game writes it itself only for a caller new to the game (lines 1110 and 1121); otherwise only PlayerBook may set it (line 1071). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 445 and 449), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound and take (lines 1236, 1348, 1368, 1548 and 1551), pay specAddr only (specAddr is set at line 134). When a round ends, a share of the pot goes to the operator (lines 1200 and 1236), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 3 (0xf51e57f12ed5d44761d4480633fd6c5632a5b2b1), which has no code and has sent 80 transactions, it succeeds. Its vaults: 0.0071 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
