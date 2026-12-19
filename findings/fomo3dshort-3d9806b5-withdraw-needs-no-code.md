---
id: fomo3dshort-3d9806b5-withdraw-needs-no-code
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
  address: "0x3d9806b5f595398b27706729706c86096dfa4197"
  name: "FoMo3Dshort"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3d9806b5f595398b27706729706c86096dfa4197#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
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
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 212
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 213
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  lines:
  - 499
  - 501
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 531
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 560
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x3d9806b5f595398b27706729706c86096dfa4197"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x3d9806b5f595398b27706729706c86096dfa4197"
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
  call: "0x3d9806b5f595398b27706729706c86096dfa4197"
  data: "0x3ccfd60b"
  from: "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: 254
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x3d9806b5f595398b27706729706c86096dfa4197"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x3d9806b5f595398b27706729706c86096dfa4197"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 46800946125030
  - 61500591328186
  - 0
  says: "player 7 has 0.0001 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 128
  has: "0xF6b8836492f8332D17B1496828d2bEE71ad511DA"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 1126
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xf6b8836492f8332d17b1496828d2bee71ad511da"
  file: "PlayerBook.sol"
  line: 414
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xf6b8836492f8332d17b1496828d2bee71ad511da"
  file: "PlayerBook.sol"
  line: 418
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 1162
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 1171
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1265
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 1265
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1267
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 1267
  has: "admin.transfer(_p3d.sub(_p3d / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1371
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 1371
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1403
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 1403
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 133
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0x3d9806b5f595398b27706729706c86096dfa4197"
  file: "FoMo3Dshort.sol"
  line: 1246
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3Dshort.sol lines 212-213) gates withdraw (499-501), the only player payout (lines 531 and 560); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "82f547cbd6a2f22ed02d9548bc67909e257eddd37e7f8caeb726ae1b7cb1189c"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x3d9806b5f595398b27706729706c86096dfa4197#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6), holding 0.0001 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dshort.sol lines 499 and 501) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 212-213). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 531 and 560). A player's address comes from PlayerBook at 0xf6b8836492f8332d17b1496828d2bee71ad511da, a constant of the code (line 128). The game writes it itself only for a caller new to the game (lines 1162 and 1171); otherwise only PlayerBook may set it (line 1126). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 414 and 418), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1265, 1267, 1371 and 1403), pay admin only (admin is set at line 133). When a round ends, a share of the pot goes to the operator (lines 1246 and 1265), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 7 (0x0231f4bd16b8bdd0dec234e166d1ecfa01ba89e6), which has no code and has sent 254 transactions, it succeeds. Its vaults: 0.0001 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
