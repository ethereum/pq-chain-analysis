---
id: fomo3dlong-3e84f955-withdraw-needs-no-code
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
  address: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 76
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
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 280
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 281
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  lines:
  - 567
  - 569
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 599
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 628
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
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
  call: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  data: "0x3ccfd60b"
  from: "0x8ba912954aedfeaf2978a1864e486ffbe4d5940f"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x8ba912954aedfeaf2978a1864e486ffbe4d5940f"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x8ba912954aedfeaf2978a1864e486ffbe4d5940f"
  is: 475
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x8ba912954aedfeaf2978a1864e486ffbe4d5940f"
  is: 4
  says: "the address is player 4 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 4
  is:
  - 0
  - 29315189420889056
  - 0
  says: "player 4 has 0.0293 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 192
  has: "0x4c9382454cb0553aee069d302c3ef2e48b0d7852"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 1198
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x4c9382454cb0553aee069d302c3ef2e48b0d7852"
  file: "PlayerBook.sol"
  line: 448
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x4c9382454cb0553aee069d302c3ef2e48b0d7852"
  file: "PlayerBook.sol"
  line: 452
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 1234
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 1243
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1356
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 1356
  has: "reward.send(_p3d);"
  says: "endRound sends ETH to reward"
  for:
  - whose
  - notes
- id: send-1468
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 1468
  has: "otherF3D_.send(_long);"
  says: "distributeExternal sends ETH to otherF3D_"
  for:
  - notes
- id: send-1499
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 1499
  has: "reward.send(_p3d);"
  says: "distributeExternal sends ETH to reward"
  for:
  - notes
- id: decl-reward
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 206
  has: "address constant private reward = 0x0e4AF6199f2b92d6677c44d7722CB60cD46FCef6"
  says: "reward is set here"
  for:
  - notes
- id: decl-otherf3d
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 1685
  has: "otherF3D_ = _otherF3D"
  says: "otherF3D_ is set here (in setOtherFomo)"
  for:
  - notes
- id: com-pot
  source: "0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b"
  file: "FoMo3Dlong.sol"
  line: 1318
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3Dlong.sol lines 280-281) gates withdraw (567-569), the only player payout (lines 599 and 628); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "941a31fd4c0898f0204a21130e6c93b2ffff149cb7f475fc4015a6899d1db149"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x3e84f9554d16b630cc4bb95131b8f0b97dfddb1b#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 4](https://etherscan.io/address/0x8ba912954aedfeaf2978a1864e486ffbe4d5940f), holding 0.0293 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 567 and 569) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 280-281). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 599 and 628). A player's address comes from PlayerBook at 0x4c9382454cb0553aee069d302c3ef2e48b0d7852, a constant of the code (line 192). The game writes it itself only for a caller new to the game (lines 1234 and 1243); otherwise only PlayerBook may set it (line 1198). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 448 and 452), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1356, 1468 and 1499), pay otherF3D_ and reward only (reward is set at line 206; otherF3D_ is set at line 1685, in setOtherFomo). When a round ends, a share of the pot goes to the operator (lines 1318 and 1356), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 4 (0x8ba912954aedfeaf2978a1864e486ffbe4d5940f), which has no code and has sent 475 transactions, it succeeds. Its vaults: 0.0293 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
