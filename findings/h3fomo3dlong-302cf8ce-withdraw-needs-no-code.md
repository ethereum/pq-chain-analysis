---
id: h3fomo3dlong-302cf8ce-withdraw-needs-no-code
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
  address: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  name: "H3FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x302cf8ce6326a607b52702b6c0b560f5408a96c2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 130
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
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 272
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 273
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  lines:
  - 528
  - 528
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 556
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 585
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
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
  call: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  data: "0x3ccfd60b"
  from: "0xa2396623aac1dfccfcfa0540d796dd52270f7c7c"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xa2396623aac1dfccfcfa0540d796dd52270f7c7c"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xa2396623aac1dfccfcfa0540d796dd52270f7c7c"
  is: 32
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa2396623aac1dfccfcfa0540d796dd52270f7c7c"
  is: 5
  says: "the address is player 5 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 5
  is:
  - 6720000000000227
  - 61999999999999267
  - 0
  says: "player 5 has 0.0687 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 189
  has: "0xECb3b435a3AC8163E810641426149ef03D4977dc"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 1151
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xecb3b435a3ac8163e810641426149ef03d4977dc"
  file: "PlayerBook.sol"
  line: 446
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xecb3b435a3ac8163e810641426149ef03d4977dc"
  file: "PlayerBook.sol"
  line: 450
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 1187
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 1196
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1289
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 1289
  has: "address(Jekyll_Island_Inc).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "endRound sends ETH to Jekyll_Island_Inc"
  for:
  - whose
  - notes
- id: send-1306
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 1306
  has: "Divies.deposit.value(_p3d)();"
  says: "endRound sends ETH to Divies"
  for:
  - notes
- id: send-1403
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 1403
  has: "address(Jekyll_Island_Inc).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "distributeExternal sends ETH to Jekyll_Island_Inc"
  for:
  - notes
- id: send-1436
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 1436
  has: "Divies.deposit.value(_p3d)();"
  says: "distributeExternal sends ETH to Divies"
  for:
  - notes
- id: decl-jekyll-island-inc
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 188
  has: "JIincForwarderInterface constant private Jekyll_Island_Inc = JIincForwarderInter"
  says: "Jekyll_Island_Inc is set here"
  for:
  - notes
- id: decl-divies
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 187
  has: "DiviesInterface constant private Divies = DiviesInterface(0x88ac6e1f2ffc98fda7ca"
  says: "Divies is set here"
  for:
  - notes
- id: com-pot
  source: "0x302cf8ce6326a607b52702b6c0b560f5408a96c2"
  file: "H3FoMo3Dlong.sol"
  line: 1271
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (H3FoMo3Dlong.sol lines 272-273) gates withdraw (528-528), the only player payout (lines 556 and 585); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "d6ea8a9b914c305145129c6376c7270b1655d89f90c1c779897831bf7dab4420"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x302cf8ce6326a607b52702b6c0b560f5408a96c2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 5](https://etherscan.io/address/0xa2396623aac1dfccfcfa0540d796dd52270f7c7c), holding 0.0687 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (H3FoMo3Dlong.sol line 528) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 272-273). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 556 and 585). A player's address comes from PlayerBook at 0xecb3b435a3ac8163e810641426149ef03d4977dc, a constant of the code (line 189). The game writes it itself only for a caller new to the game (lines 1187 and 1196); otherwise only PlayerBook may set it (line 1151). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 446 and 450), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1289, 1306, 1403 and 1436), pay Divies and Jekyll_Island_Inc only (Jekyll_Island_Inc is set at line 188; Divies is set at line 187). When a round ends, a share of the pot goes to the operator (lines 1271 and 1289), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 5 (0xa2396623aac1dfccfcfa0540d796dd52270f7c7c), which has no code and has sent 32 transactions, it succeeds. Its vaults: 0.0687 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
