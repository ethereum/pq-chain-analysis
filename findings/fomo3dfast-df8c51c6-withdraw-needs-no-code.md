---
id: fomo3dfast-df8c51c6-withdraw-needs-no-code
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
  address: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  name: "FoMo3DFast"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf8c51c6bfff6870e62337dcf033056a3197ee18#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 81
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
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 534
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 535
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  lines:
  - 821
  - 823
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 853
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 882
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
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
  call: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  data: "0x3ccfd60b"
  from: "0x838939a62daf9594fe955a9a2ccd735a35e153a1"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x838939a62daf9594fe955a9a2ccd735a35e153a1"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x838939a62daf9594fe955a9a2ccd735a35e153a1"
  is: 281
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x838939a62daf9594fe955a9a2ccd735a35e153a1"
  is: 9
  says: "the address is player 9 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 9
  is:
  - 0
  - 15402425416437177
  - 0
  says: "player 9 has 0.0154 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 458
  has: "0x8c8c0CE93311e5E5FF5b609c693D1b83d523f00E"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 1449
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x8c8c0ce93311e5e5ff5b609c693d1b83d523f00e"
  file: "PlayerBook.sol"
  line: 393
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x8c8c0ce93311e5e5ff5b609c693d1b83d523f00e"
  file: "PlayerBook.sol"
  line: 397
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 1485
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 1494
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1588
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 1588
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1590
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 1590
  has: "admin.transfer(_p3d.sub(_p3d / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1695
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 1695
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1727
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 1727
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 460
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0xdf8c51c6bfff6870e62337dcf033056a3197ee18"
  file: "FoMo3DFast.sol"
  line: 1569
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3DFast.sol lines 534-535) gates withdraw (821-823), the only player payout (lines 853 and 882); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "197cbce5eb99a49159c3ca086ff3a38423a28556be46da4fd495ef5a02e77be4"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xdf8c51c6bfff6870e62337dcf033056a3197ee18#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 9](https://etherscan.io/address/0x838939a62daf9594fe955a9a2ccd735a35e153a1), holding 0.0154 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3DFast.sol lines 821 and 823) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 534-535). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 853 and 882). A player's address comes from PlayerBook at 0x8c8c0ce93311e5e5ff5b609c693d1b83d523f00e, a constant of the code (line 458). The game writes it itself only for a caller new to the game (lines 1485 and 1494); otherwise only PlayerBook may set it (line 1449). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 393 and 397), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1588, 1590, 1695 and 1727), pay admin only (admin is set at line 460). When a round ends, a share of the pot goes to the operator (lines 1569 and 1588), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 9 (0x838939a62daf9594fe955a9a2ccd735a35e153a1), which has no code and has sent 281 transactions, it succeeds. Its vaults: 0.0154 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
