---
id: f3dplus-be910a46-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  name: "F3DPLUS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbe910a4667bd4706de535c91ad2825f821b38245#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 55
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  source: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  file: "F3DPLUS.sol"
  line: 218
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  file: "F3DPLUS.sol"
  line: 219
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  file: "F3DPLUS.sol"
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
  source: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  file: "F3DPLUS.sol"
  line: 537
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  file: "F3DPLUS.sol"
  line: 566
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  has: "a165627a7a72305820c9260242029218db2b0895b8f4e6da6c4183ba798bb6a7d0290bd8f5e96231840029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xbe910a4667bd4706de535c91ad2825f821b38245"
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
  call: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  data: "0x3ccfd60b"
  from: "0x15e8e159832ee240a6753cdf03c83196817c9c3f"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x15e8e159832ee240a6753cdf03c83196817c9c3f"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x15e8e159832ee240a6753cdf03c83196817c9c3f"
  is: 16
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x15e8e159832ee240a6753cdf03c83196817c9c3f"
  is: 2
  says: "the address is player 2 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xbe910a4667bd4706de535c91ad2825f821b38245"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 2
  is:
  - 0
  - 28276633842480174
  - 0
  says: "player 2 has 0.0283 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

F3DPLUS is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xbe910a4667bd4706de535c91ad2825f821b38245#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 2](https://etherscan.io/address/0x15e8e159832ee240a6753cdf03c83196817c9c3f), holding 0.0283 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 505-507) carries isHuman, which reads extcodesize of the caller (lines 218-219) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 537 and 566). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 2 (0x15e8e159832ee240a6753cdf03c83196817c9c3f), which has no code and has sent 16 transactions, it succeeds. Its vaults: 0.0283 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 6 players, 2 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
