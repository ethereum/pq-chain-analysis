---
id: letou8-24c40e59-withdraw-needs-no-code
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
  address: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  name: "Letou8"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2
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
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 214
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 215
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  lines:
  - 501
  - 503
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 533
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 562
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  has: "a165627a7a72305820e76f0dd8690f2802d532d0bf52332c9430f1183d87b3d1f408915cb4d189782a0029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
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
  call: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  data: "0x3ccfd60b"
  from: "0x16b0e870302e68a07b5e09728f8ef588fe6d755b"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x16b0e870302e68a07b5e09728f8ef588fe6d755b"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x16b0e870302e68a07b5e09728f8ef588fe6d755b"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x16b0e870302e68a07b5e09728f8ef588fe6d755b"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 7
  is:
  - 0
  - 11548997144694
  - 0
  says: "player 7 has 0.000011549 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 129
  has: "0xfA795c9072a786AE5a2f909Ef53f7C6276AA6A52"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 1119
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xfa795c9072a786ae5a2f909ef53f7c6276aa6a52"
  file: "PlayerBook.sol"
  line: 393
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xfa795c9072a786ae5a2f909ef53f7c6276aa6a52"
  file: "PlayerBook.sol"
  line: 397
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 1155
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 1164
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1256
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 1256
  has: "community_addr.transfer(_com);"
  says: "endRound sends ETH to community_addr"
  for:
  - whose
  - notes
- id: send-1370
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 1370
  has: "community_addr.transfer(_com);"
  says: "distributeExternal sends ETH to community_addr"
  for:
  - notes
- id: decl-community-addr
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 128
  has: "address community_addr = 0x8B55bc87097356cC22aABae8Dc85cDC2f6526672"
  says: "community_addr is set here"
  for:
  - notes
- id: com-pot
  source: "0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2"
  file: "Letou8.sol"
  line: 1239
  has: "uint256 _com = (_pot.mul(6) / 50)"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (Letou8.sol lines 214-215) gates withdraw (501-503), the only player payout (lines 533 and 562); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "0d3e17c8c34f1064c56de390a6eb8c5b8796ab2a78dd21581f831f7707983ebc"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x24c40e598a5e40dd8e908a3ffc3cf4bcd88d62d2#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 7](https://etherscan.io/address/0x16b0e870302e68a07b5e09728f8ef588fe6d755b), holding 0.000011549 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (Letou8.sol lines 501 and 503) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 214-215). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 533 and 562). A player's address comes from PlayerBook at 0xfa795c9072a786ae5a2f909ef53f7c6276aa6a52, a constant of the code (line 129). The game writes it itself only for a caller new to the game (lines 1155 and 1164); otherwise only PlayerBook may set it (line 1119). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 393 and 397), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1256 and 1370), pay community_addr only (community_addr is set at line 128). When a round ends, a share of the pot goes to the operator (lines 1239 and 1256), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 7 (0x16b0e870302e68a07b5e09728f8ef588fe6d755b), which has no code and has sent 6 transactions, it succeeds. Its vaults: 0.000011549 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
