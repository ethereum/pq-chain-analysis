---
id: fomo3dlightning-9134c89c-withdraw-needs-no-code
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
  address: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  name: "FoMo3DLightning"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9134c89c2132b80f361c5797bee6fc96c8d15cd1#code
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
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 215
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 216
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  lines:
  - 531
  - 533
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 563
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 592
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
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
  call: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  data: "0x3ccfd60b"
  from: "0x8e533528d359c8c469eb14365811b428df2cfc29"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x8e533528d359c8c469eb14365811b428df2cfc29"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x8e533528d359c8c469eb14365811b428df2cfc29"
  is: 19
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x8e533528d359c8c469eb14365811b428df2cfc29"
  is: 12
  says: "the address is player 12 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 12
  is:
  - 2530848015492175
  - 6940338012264569
  - 0
  says: "player 12 has 0.0095 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 260
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 264
  has: "plyr_[pID_].addr = _addr"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1153
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 1153
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1155
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 1155
  has: "admin.transfer(_p3d.sub(_p3d / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1260
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 1260
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1292
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 1292
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 134
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0x9134c89c2132b80f361c5797bee6fc96c8d15cd1"
  file: "FoMo3DLightning.sol"
  line: 1134
  has: "uint256 _com = (_pot / 50); //2%"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3DLightning.sol lines 215-216) gates withdraw (531-533), the only player payout (lines 563 and 592); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "1e25bef5c8b2238601c47331dffe1d6b2268360da73611c4f6819a1e411b7667"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x9134c89c2132b80f361c5797bee6fc96c8d15cd1#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 12](https://etherscan.io/address/0x8e533528d359c8c469eb14365811b428df2cfc29), holding 0.0095 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3DLightning.sol lines 531 and 533) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 215-216). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 563 and 592). The game itself writes an id only when it creates it for a caller new to the game (lines 260 and 264); no other line writes a player's address. The other sends of ETH, in distributeExternal and endRound (lines 1153, 1155, 1260 and 1292), pay admin only (admin is set at line 134). When a round ends, a share of the pot goes to the operator (lines 1134 and 1153), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 12 (0x8e533528d359c8c469eb14365811b428df2cfc29), which has no code and has sent 19 transactions, it succeeds. Its vaults: 0.0095 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
