---
id: fomo3dquick-8fc3f097-withdraw-needs-no-code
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
  address: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  name: "FoMo3Dquick"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8fc3f0970c82f2741730bb0d8e33b83fc646014d#code
  proxy_of:
  copies: 2
  family: "0xf2596230305ad80a6be07d0f8e1c1f901147139378f707a4a0dce91faa9f1e75"
  upgradeable: "no"
  admin:
value:
  usd: 6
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
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 218
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 219
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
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
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 537
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 566
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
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
  call: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  data: "0x3ccfd60b"
  from: "0x54e06ab7dcbb06ace157369a0eeec179de2631b4"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x54e06ab7dcbb06ace157369a0eeec179de2631b4"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x54e06ab7dcbb06ace157369a0eeec179de2631b4"
  is: 9
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x54e06ab7dcbb06ace157369a0eeec179de2631b4"
  is: 6
  says: "the address is player 6 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 6
  is:
  - 0
  - 1581598717391616
  - 101800000000010
  says: "player 6 has 0.0017 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 129
  has: "0x68f6199D97bbA1F18777FE69D1F354292C3d498C"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 1132
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x68f6199d97bba1f18777fe69d1f354292c3d498c"
  file: "PlayerBook.sol"
  line: 414
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x68f6199d97bba1f18777fe69d1f354292c3d498c"
  file: "PlayerBook.sol"
  line: 418
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 1168
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 1177
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1271
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 1271
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1278
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 1278
  has: "Divies.deposit.value(_p3d)();"
  says: "endRound sends ETH to Divies"
  for:
  - notes
- id: send-1376
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 1376
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1407
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 1407
  has: "Divies.deposit.value(_p3d)();"
  says: "distributeExternal sends ETH to Divies"
  for:
  - notes
- id: decl-admin
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 136
  has: "address private admin = msg.sender; // todo: added an admin"
  says: "admin is set here"
  for:
  - notes
- id: decl-divies
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
  line: 130
  has: "DiviesInterface constant private Divies = DiviesInterface(0xc7029Ed9EBa97A096e72"
  says: "Divies is set here"
  for:
  - notes
- id: com-pot
  source: "0x8fc3f0970c82f2741730bb0d8e33b83fc646014d"
  file: "FoMo3Dquick.sol"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3Dquick.sol lines 218-219) gates withdraw (505-507), the only player payout (lines 537 and 566); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "65b61782aa9d1cc82afcd5f055c870e9f4f2264c9f70374c32ac0908be2eb284"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x8fc3f0970c82f2741730bb0d8e33b83fc646014d#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 6](https://etherscan.io/address/0x54e06ab7dcbb06ace157369a0eeec179de2631b4), holding 0.0017 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dquick.sol lines 505 and 507) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 218-219). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 537 and 566). A player's address comes from PlayerBook at 0x68f6199d97bba1f18777fe69d1f354292c3d498c, a constant of the code (line 129). The game writes it itself only for a caller new to the game (lines 1168 and 1177); otherwise only PlayerBook may set it (line 1132). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 414 and 418), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1271, 1278, 1376 and 1407), pay Divies and admin only (admin is set at line 136; Divies is set at line 130). When a round ends, a share of the pot goes to the operator (lines 1252 and 1271), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 6 (0x54e06ab7dcbb06ace157369a0eeec179de2631b4), which has no code and has sent 9 transactions, it succeeds. Its vaults: 0.0017 ETH. The same code runs at 2 addresses at the block: 0x8fc3f0970c82f2741730bb0d8e33b83fc646014d, 0x9a0516cfb85c42a3f62cacb3c310784c0fcb0da2.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
