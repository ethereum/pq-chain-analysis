---
id: fomogame-86d179c2-withdraw-needs-no-code
format: 2
title: Players who move their account to code can never withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x86d179c28cceb120cd3f64930cf1820a88b77d60"
  name: "FoMoGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86d179c28cceb120cd3f64930cf1820a88b77d60#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 19499
  whose: users
  basis: held
activity:
  txs_90d: 6
  last: 2026-11-27
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change.
evidence_level: onchain
checks:
- id: gate
  source: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  file: FoMoGame.sol
  line: 221
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  file: FoMoGame.sol
  line: 222
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman reverts unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  file: FoMoGame.sol
  lines:
  - 509
  - 511
  has: isHuman()
  says: withdraw carries the isHuman check
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  file: FoMoGame.sol
  line: 541
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address, when it also ends a round
  for:
  - evidence-1
  - notes
- id: payout-2
  source: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  file: FoMoGame.sol
  line: 570
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - evidence-1
  - notes
- id: activated
  call: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  fn: activated_()(bool)
  is: true
  says: the game is active, so withdraw passes its first check
  for:
  - what
  - notes
- id: caller-with-code
  call: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from an address with code reverts at the code-size check
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the calling address of the previous check has code
  for:
  - evidence-2
- id: caller-without-code
  call: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  data: '0x3ccfd60b'
  from: '0x3844019e9db31a3a94d961c3759fc1ff43fd1d46'
  is: 0x
  says: withdraw called from the player's address, which has no code, succeeds
  for:
  - evidence-2
  - justification
- id: player-code
  code: '0x3844019e9db31a3a94d961c3759fc1ff43fd1d46'
  is: empty
  says: the player's account has no code today
  for:
  - evidence-2
- id: player-nonce
  nonce: '0x3844019e9db31a3a94d961c3759fc1ff43fd1d46'
  is: 53
  says: the player's key has sent transactions
  for:
  - notes
- id: player-id
  call: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  fn: pIDxAddr_(address)(uint256)
  args:
  - '0x3844019e9db31a3a94d961c3759fc1ff43fd1d46'
  is: 14
  says: the address is player 14 of this game
  for:
  - evidence-2
- id: player-vaults
  call: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  fn: getPlayerVaults(uint256)(uint256,uint256,uint256)
  args:
  - 14
  is:
  - 0
  - 657024096646039486
  - 0
  says: player 14 has 0.66 ETH of winnings, dividends and referral rewards to withdraw
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  has: e97fad5ccb766cbd515067e4bdc3cb1a2a112195
  says: the game's code holds the PlayerBook address as a constant
  for:
  - notes
- id: playerbook-only
  source: '0x86d179c28cceb120cd3f64930cf1820a88b77d60'
  file: FoMoGame.sol
  line: 1136
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook can set a player's address in the game
  for:
  - notes
  - justification
- id: address-once
  source: '0xe97fad5ccb766cbd515067e4bdc3cb1a2a112195'
  file: PlayerBook.sol
  lines:
  - 396
  - 400
  has: plyr_[pID_].addr = _addr;
  says: the PlayerBook sets a player's address once, when that address first registers
  for:
  - notes
  - justification
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257ad, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (FoMoGame.sol:509) carries isHuman (extcodesize==0, l.221-222) and is the only payout to players (l.541, 570); node: caller with code reverts, player 14 holds 0.66 ETH"
  claims: "ed6680ac8b7a8f535a972603d6d1eb54926f407c214780f8b8ec17d6b102823f"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "dcd7f488d694f502ff89f543b621be4037a5a56343b57a7f519112ed68d972ce"
related: []
---

## What happens

This game pays a player's winnings, dividends and referral rewards only through withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game has no other way to pay it. No signature is checked, so neither amendment helps.

## Evidence

- The [verified source](https://etherscan.io/address/0x86d179c28cceb120cd3f64930cf1820a88b77d60#code) pays players only in `withdraw`, whose `isHuman` check
  requires the caller's code size to be zero.
- Called from a contract, `withdraw` reverts with "sorry humans only"; [player 14](https://etherscan.io/address/0x3844019e9db31a3a94d961c3759fc1ff43fd1d46),
  with no code, can still withdraw 0.66 ETH.

## Reviewer notes

### Mechanism

`withdraw()` (FoMoGame.sol line 509) carries `isActivated` and `isHuman`. `isHuman` reads `extcodesize(msg.sender)` and
reverts with "sorry humans only" unless it is zero (lines 221-222). `withdraw` then pays the caller's
player id its win, gen and aff vaults with `plyr_[_pID].addr.transfer` (lines 541 and 570); no other
function sends a player's vaults out, and `reLoad*` spends them on keys behind the same check. A player's address comes from the PlayerBook at 0xe97fad5ccb766cbd515067e4bdc3cb1a2a112195, a constant in the code, which sets it once, when the address first registers (PlayerBook.sol lines 396-400); no function gives a player id a new address.
An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads
as 23 bytes of code and is refused too, but its holder can clear it with the key and withdraw. Payment by `transfer`
forwards 2,300 gas, which wallet code may also refuse; that is not needed for this finding.

### Checks

- Block 26,588,000: `activated_` is true; `withdraw` from WETH's address (a contract) reverts with
  "sorry humans only", from player 14's address (no code, 53 transactions sent) it succeeds.
- Player 14's vaults by `getPlayerVaults`: win 0.00, gen 0.66, aff 0.00 ETH.
- Every send of ETH in the source read: besides `withdraw`'s two, the others are in `endRound` and `distributeExternal` and pay the team's shares while keys are bought or a round ends.
- Scaffold: eth_getCode at block 26,588,000: 21,852 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector; owner() and admin() at block 26,588,000: no answer; Sourcify/Blockscout for 0x86d179c28cceb120cd3f64930cf1820a88b77d60: verified, name FoMoGame; value at block 26,588,000: 13.58 ETH + 1 priced token = $19,499; activity (txs_90d=6, last=2026-11-27) given by the caller.
- Activity counts calls in XATU's traces of the 90 days to the block.

### History

- 2026-12-08: filed from issue #204 (code-size gates) by parithosh:01a257ba-645f.
- 2026-12-09: read in full against main's patterns.md and confirmed by CPerezz:01a257ad (task #674).
- 2026-12-18: rewritten for the amended EIP-8151.
