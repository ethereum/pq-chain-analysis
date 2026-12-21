---
id: jankenpon-6cdd4f8e-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  name: "JanKenPon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6cdd4f8e44395c598c90947223211ab62b04a7d2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 370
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
  source: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  file: "JanKenPon.sol"
  line: 277
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  file: "JanKenPon.sol"
  line: 278
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  file: "JanKenPon.sol"
  lines:
  - 576
  - 578
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  file: "JanKenPon.sol"
  line: 608
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  file: "JanKenPon.sol"
  line: 637
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  has: "a165627a7a72305820d75004f9f4cab7c38925b6fa2ab647581287e65992920588a3347887a04c78b90029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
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
  call: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  data: "0x3ccfd60b"
  from: "0x189a9e570dafbceb2417f177be8448b6aa3126f7"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x189a9e570dafbceb2417f177be8448b6aa3126f7"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x189a9e570dafbceb2417f177be8448b6aa3126f7"
  is: 35
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x189a9e570dafbceb2417f177be8448b6aa3126f7"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 1250000000000000
  - 252885271808085728
  - 11250000000000
  says: "player 1 has 0.2541 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-decl
  source: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  file: "JanKenPon.sol"
  line: 180
  has: "PlayerBookInterface private PlayerBook = PlayerBookInterface(0x0183f4E77F21b232F60fAf6898D6a8FE899489CB);"
  says: "PlayerBook is set once, at declaration"
  for:
  - notes
- id: book-no-reassign
  source: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  file: "JanKenPon.sol"
  line: 233
  has: "PlayerBook = PlayerBookInterface(playerbookaddr);"
  says: "the constructor's only reassignment of PlayerBook is commented out; the game has no owner and no other function assigns it"
  for:
  - notes
- id: book-only
  source: "0x6cdd4f8e44395c598c90947223211ab62b04a7d2"
  file: "JanKenPon.sol"
  line: 1221
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS4, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked in source, caller-with-code reverts, player 1 (no code) succeeds, PlayerBook set once at declaration, no owner"
  claims: "370ebf862ae6bf633b68548501cd377af0ede8a28a8817f59ed392560fa1c5d6"
related: []
---

## What happens

JanKenPon is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x6cdd4f8e44395c598c90947223211ab62b04a7d2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0x189a9e570dafbceb2417f177be8448b6aa3126f7), holding 0.2541 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 576-578) carries isHuman, which reads extcodesize of the caller (lines 277-278) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 608 and 637). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0x189a9e570dafbceb2417f177be8448b6aa3126f7), which has no code and has sent 35 transactions, it succeeds. Its vaults: 0.2541 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 5 players, 2 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3742: PlayerBook is set once at declaration (its only reassignment, in the constructor, is commented out) and the game has no owner, so no function can move a player's vault to a new address.
