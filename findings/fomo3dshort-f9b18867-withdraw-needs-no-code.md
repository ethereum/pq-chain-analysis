---
id: fomo3dshort-f9b18867-withdraw-needs-no-code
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
  address: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  name: "FoMo3Dshort"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf9b18867740cf0e4d8d226105409b048442e8c73#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 385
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
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  lines:
  - 503
  - 505
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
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
  call: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  data: "0x3ccfd60b"
  from: "0x63a4436d21b7ea1737b17e9b94359d50e28a1c66"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x63a4436d21b7ea1737b17e9b94359d50e28a1c66"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x63a4436d21b7ea1737b17e9b94359d50e28a1c66"
  is: 133
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x63a4436d21b7ea1737b17e9b94359d50e28a1c66"
  is: 9
  says: "the address is player 9 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 9
  is:
  - 0
  - 225234140625000000
  - 0
  says: "player 9 has 0.2252 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 1166
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 1175
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 1130
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 129
  has: "0x8e6390b6809Da9e84dDe1eE2d74274A1Bc5EDEB5"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x8e6390b6809da9e84dde1ee2d74274a1bc5edeb5"
  file: "PlayerBook.sol"
  line: 415
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x8e6390b6809da9e84dde1ee2d74274a1bc5edeb5"
  file: "PlayerBook.sol"
  line: 419
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1269
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 1269
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1271
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 1271
  has: "admin.transfer(_p3d.sub(_p3d / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1376
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 1376
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1408
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 1408
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 135
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0xf9b18867740cf0e4d8d226105409b048442e8c73"
  file: "FoMo3Dshort.sol"
  line: 1250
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMo3Dshort.sol 216-217) gates withdraw (503), the only payout to a player (535, 564); other sends go to operator addresses; ids keep their address (1166, 1130); node calls agree"
  claims: "7d1d711878dd6ec392bf5352909317be91a5aa578eb41e6cb71f46737995e318"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xf9b18867740cf0e4d8d226105409b048442e8c73#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 9](https://etherscan.io/address/0x63a4436d21b7ea1737b17e9b94359d50e28a1c66), holding 0.2252 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dshort.sol lines 503-505) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 216-217). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 535 and 564). A player's address comes from the PlayerBook at 0x8e6390b6809da9e84dde1ee2d74274a1bc5edeb5, a constant of the code (line 129). The game writes it itself only for a caller new to the game (lines 1166 and 1175); otherwise only the PlayerBook may set it (line 1130). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 415 and 419), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1269, 1271, 1376 and 1408), pay admin only (admin is set at line 135). When a round ends, a share of the pot goes to the operator (lines 1250 and 1269), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 9 (0x63a4436d21b7ea1737b17e9b94359d50e28a1c66), which has no code and has sent 133 transactions, it succeeds. Its vaults: 0.2252 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
