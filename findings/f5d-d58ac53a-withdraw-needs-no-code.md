---
id: f5d-d58ac53a-withdraw-needs-no-code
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
  address: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  name: "F5D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84#code
  proxy_of:
  copies: 2
  family: '0x76f6e3bb635c1e03d1e37bba257be28c10ae2e09d017a1a3839865a49b66da41'
  upgradeable: "no"
  admin:
value:
  usd: 282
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
  source: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  file: "F5D.sol"
  line: 216
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  file: "F5D.sol"
  line: 217
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  file: "F5D.sol"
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
  source: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  file: "F5D.sol"
  line: 535
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  file: "F5D.sol"
  line: 564
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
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
  call: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  data: "0x3ccfd60b"
  from: "0xabcd3976464519c648758233f6fd19fecdf70eb6"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xabcd3976464519c648758233f6fd19fecdf70eb6"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xabcd3976464519c648758233f6fd19fecdf70eb6"
  is: 42
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xabcd3976464519c648758233f6fd19fecdf70eb6"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 12750000000000
  says: "player 1 has 0.00001275 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  file: "F5D.sol"
  line: 128
  has: "0x4e369A53c989CE99475814aa0ad81Ad8eBE346E8"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84"
  file: "F5D.sol"
  line: 1130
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked, player 1 (no code) succeeds, 2 copies of the code, PlayerBook constant, no owner"
  claims: "497621550bd6f2c278d1e04665fbb1dcfc2030757f3dbb2cc496899687092737"
related: []
---

## What happens

F5D is a FoMo3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xabcd3976464519c648758233f6fd19fecdf70eb6), holding 0.00001275 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 503-505) carries isHuman, which reads extcodesize of the caller (lines 216-217) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 535 and 564). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 1 (0xabcd3976464519c648758233f6fd19fecdf70eb6), which has no code and has sent 42 transactions, it succeeds. Its vaults: 0.00001275 ETH. The same code runs at 2 addresses at the block: 0xd58ac53abd1e9a67b8096f5bd3653ebc49bf9f84, 0x9aace38e75a49d248865551a9599cff3495b6d5b.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 20 players, 2 with a balance.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3741: PlayerBook is a constant of the code with no setter and the game has no owner, so no function can move a player's vault to a new address.
- 2026-12-24: copies list published (#3670).
