---
id: west-623dbcb1-withdraw-needs-no-code
format: 2
title: Players whose account takes code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then withdraw, its only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  name: "West"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x623dbcb14e4f6f9d74fe987a6c0718467722062c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before their accounts take code.
evidence_level: onchain
checks:
- id: gate
  source: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  file: "West.sol"
  line: 215
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  file: "West.sol"
  line: 216
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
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
  source: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  file: "West.sol"
  line: 534
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  file: "West.sol"
  line: 563
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  has: "a165627a7a72305820fb250a34ee2dccd62ac25cf44f3d41a6c0aaeeb3655db834e32bc544b18987c50029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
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
  call: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  data: "0x3ccfd60b"
  from: "0xdb845a997186ee76bfa7dbaf8e5789cfe48a6195"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xdb845a997186ee76bfa7dbaf8e5789cfe48a6195"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xdb845a997186ee76bfa7dbaf8e5789cfe48a6195"
  is: 18
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xdb845a997186ee76bfa7dbaf8e5789cfe48a6195"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x623dbcb14e4f6f9d74fe987a6c0718467722062c"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 245331232910177
  - 219991943359378
  - 0
  says: "player 7 has 0.0005 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: vaults
  source: '0x623dbcb14e4f6f9d74fe987a6c0718467722062c'
  file: West.sol
  line: 1457
  has: uint256 _earnings = (plyr_[_pID].win).add(plyr_[_pID].gen).add(plyr_[_pID].aff);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - notes
  - whose
- id: fee-1
  source: '0x623dbcb14e4f6f9d74fe987a6c0718467722062c'
  file: West.sol
  line: 1257
  has: community_addr.transfer(_com);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0x623dbcb14e4f6f9d74fe987a6c0718467722062c'
  file: West.sol
  line: 1371
  has: community_addr.transfer(_com);
  says: this ETH send pays a fee address the game fixes, not a player
  for:
  - evidence-1
  - what
  - notes
- id: pb-only
  source: '0x623dbcb14e4f6f9d74fe987a6c0718467722062c'
  file: West.sol
  line: 1120
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook may send the game a player's address
  for:
  - notes
- id: addr-new
  source: '0x623dbcb14e4f6f9d74fe987a6c0718467722062c'
  file: West.sol
  line: 1165
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: pb-new
  source: '0xe9d1153e644edab768ed27602a963d01405570d3'
  file: PlayerBook.sol
  lines:
  - 394
  - 398
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook gives an address only to a player id it has just created
  for:
  - notes
- id: book-constant
  source: '0x623dbcb14e4f6f9d74fe987a6c0718467722062c'
  file: West.sol
  line: 130
  has: PlayerBookInterface constant private PlayerBook
  says: the PlayerBook address is a constant of the code
  for:
  - notes
- id: fee-to-1
  source: '0x623dbcb14e4f6f9d74fe987a6c0718467722062c'
  file: West.sol
  line: 128
  has: address community_addr = 0x
  says: the game sets this fee address when it is deployed, and no function changes it
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman gates withdraw, the only payout of the vaults; every other ETH send and admin path the card names pays no player; node checks all pass"
  claims: "58ab92d37b46975703dd93d731baca303f997bdce8c3f0b92904083c954647c3"
- who: "skylenet:T-01a2958f-2a2f-73ef-91bf-8dc76d73d29b, Z.ai GLM"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim settled by the re-run checks: withdraw is the only payout (gate, payout-1/2, fee-1/2), not a proxy, and the book is a fixed constant (book-constant, pb-only, pb-new)"
  claims: "efa4256b86191c698192022322b15cea68e1c96c6c2d13418d5bc441399dfad4"
related: []
---

## What happens

West keeps each player's winnings, dividends and referral rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0x623dbcb14e4f6f9d74fe987a6c0718467722062c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0xdb845a997186ee76bfa7dbaf8e5789cfe48a6195), holding 0.0005 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 502-504) carries isHuman, which reads the caller's code size (lines 215-216) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1457 (lines 534 and 563). The game's other ETH sends pay fee addresses set when it was deployed (line 128; lines 1257 and 1371). The game writes a player's address when a new caller first plays (line 1165); only the PlayerBook at 0xe9d1153e644edab768ed27602a963d01405570d3 may also send one (line 1120), and it gives an address only to a player id it has just created (PlayerBook lines 394-398). The book's address is a constant of the game's code (line 130), so no function can replace the registry.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 7 (0xdb845a997186ee76bfa7dbaf8e5789cfe48a6195), which has no code and has sent 18 transactions, it succeeds. Its vaults: 0.0005 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.

- The book's address is a constant of the game's code (line 130): no function can replace the registry.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-18: #3558: confirmed by a second reader.
- 2026-12-20: #4091: read whether the game's PlayerBook could be swapped: its address is a constant of the code, so no function can replace it.
