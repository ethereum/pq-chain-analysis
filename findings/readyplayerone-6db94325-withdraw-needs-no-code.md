---
id: readyplayerone-6db94325-withdraw-needs-no-code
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
  address: "0x6db943251e4126f913e9733821031791e75df713"
  name: "ReadyPlayerONE"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6db943251e4126f913e9733821031791e75df713#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 35000
  whose: users
  basis: held
activity:
  txs_90d: 8
  last: 2026-11-26
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change.
evidence_level: onchain
checks:
- id: gate
  source: '0x6db943251e4126f913e9733821031791e75df713'
  file: ReadyPlayerONE.sol
  line: 219
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0x6db943251e4126f913e9733821031791e75df713'
  file: ReadyPlayerONE.sol
  line: 220
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman reverts unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0x6db943251e4126f913e9733821031791e75df713'
  file: ReadyPlayerONE.sol
  lines:
  - 506
  - 508
  has: isHuman()
  says: withdraw carries the isHuman check
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: '0x6db943251e4126f913e9733821031791e75df713'
  file: ReadyPlayerONE.sol
  line: 538
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address, when it also ends a round
  for:
  - evidence-1
  - notes
- id: payout-2
  source: '0x6db943251e4126f913e9733821031791e75df713'
  file: ReadyPlayerONE.sol
  line: 567
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - evidence-1
  - notes
- id: activated
  call: '0x6db943251e4126f913e9733821031791e75df713'
  fn: activated_()(bool)
  is: true
  says: the game is active, so withdraw passes its first check
  for:
  - what
  - notes
- id: caller-with-code
  call: '0x6db943251e4126f913e9733821031791e75df713'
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
  call: '0x6db943251e4126f913e9733821031791e75df713'
  data: '0x3ccfd60b'
  from: '0x6437f4c5822bab97af6a120950316e17970d4f96'
  is: 0x
  says: withdraw called from the player's address, which has no code, succeeds
  for:
  - evidence-2
  - justification
- id: player-code
  code: '0x6437f4c5822bab97af6a120950316e17970d4f96'
  is: empty
  says: the player's account has no code today
  for:
  - evidence-2
- id: player-nonce
  nonce: '0x6437f4c5822bab97af6a120950316e17970d4f96'
  is: 4
  says: the player's key has sent transactions
  for:
  - notes
- id: player-id
  call: '0x6db943251e4126f913e9733821031791e75df713'
  fn: pIDxAddr_(address)(uint256)
  args:
  - '0x6437f4c5822bab97af6a120950316e17970d4f96'
  is: 21
  says: the address is player 21 of this game
  for:
  - evidence-2
- id: player-vaults
  call: '0x6db943251e4126f913e9733821031791e75df713'
  fn: getPlayerVaults(uint256)(uint256,uint256,uint256)
  args:
  - 21
  is:
  - 0
  - 1513043970091296786
  - 0
  says: player 21 has 1.51 ETH of winnings, dividends and referral rewards to withdraw
  for:
  - evidence-2
  - notes
- id: playerbook
  bytecode: '0x6db943251e4126f913e9733821031791e75df713'
  has: 15247cf99b5870f54ea17e85e1af8667a58a6644
  says: the game's code holds the PlayerBook address as a constant
  for:
  - notes
- id: playerbook-only
  source: '0x6db943251e4126f913e9733821031791e75df713'
  file: ReadyPlayerONE.sol
  line: 1133
  has: require (msg.sender == address(PlayerBook)
  says: only the PlayerBook can set a player's address in the game
  for:
  - notes
  - justification
- id: address-once
  source: '0x15247cf99b5870f54ea17e85e1af8667a58a6644'
  file: PlayerBook.sol
  lines:
  - 377
  - 381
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw (ReadyPlayerONE.sol:506) carries isHuman (extcodesize==0, lines 219-220) and is the only payout to players (lines 538, 567); node reverts a caller with code"
  claims: "4f09f07d57de9d4f4cb3cf9a49a9b3bbb000c40ca34e258ed0778eb3e302b2d6"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "63ee3ae6582a750d1323a7997847f74f6cc3e7b998dcb34578705d52bc0555a4"
related: []
---

## What happens

This game pays a player's winnings, dividends and referral rewards only through withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game has no other way to pay it. No signature is checked, so neither amendment helps.

## Evidence

- The [verified source](https://etherscan.io/address/0x6db943251e4126f913e9733821031791e75df713#code) pays players only in `withdraw`, whose `isHuman` check
  requires the caller's code size to be zero.
- Called from a contract, `withdraw` reverts with "sorry humans only"; [player 21](https://etherscan.io/address/0x6437f4c5822bab97af6a120950316e17970d4f96),
  with no code, can still withdraw 1.51 ETH.

## Reviewer notes

### Mechanism

`withdraw()` (ReadyPlayerONE.sol line 506) carries `isActivated` and `isHuman`. `isHuman` reads `extcodesize(msg.sender)` and
reverts with "sorry humans only" unless it is zero (lines 219-220). `withdraw` then pays the caller's
player id its win, gen and aff vaults with `plyr_[_pID].addr.transfer` (lines 538 and 567); no other
function sends a player's vaults out, and `reLoad*` spends them on keys behind the same check. A player's address comes from the PlayerBook at 0x15247cf99b5870f54ea17e85e1af8667a58a6644, a constant in the code, which sets it once, when the address first registers (PlayerBook.sol lines 377-381); no function gives a player id a new address.
An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads
as 23 bytes of code and is refused too, but its holder can clear it with the key and withdraw. Payment by `transfer`
forwards 2,300 gas, which wallet code may also refuse; that is not needed for this finding.

### Checks

- Block 26,588,000: `activated_` is true; `withdraw` from WETH's address (a contract) reverts with
  "sorry humans only", from player 21's address (no code, 4 transactions sent) it succeeds.
- Player 21's vaults by `getPlayerVaults`: win 0.00, gen 1.51, aff 0.00 ETH.
- Every send of ETH in the source read: besides `withdraw`'s two, the others are in `endRound` and `distributeExternal` and pay the team's shares while keys are bought or a round ends.
- Scaffold: eth_getCode at block 26,588,000: 20,749 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector; owner() and admin() at block 26,588,000: no answer; Sourcify/Blockscout for 0x6db943251e4126f913e9733821031791e75df713: verified, name ReadyPlayerONE; value at block 26,588,000: 24.37 ETH + 1 priced token = $35,000; activity (txs_90d=8, last=2026-11-26) given by the caller.
- Activity counts calls in XATU's traces of the 90 days to the block.

### History

- 2026-12-08: filed from issue #204 (code-size gates) by parithosh:01a257ba-645f.
- 2026-12-09: read in full against main's patterns.md and confirmed by CPerezz:01a257ad (task #674).
- 2026-12-18: rewritten for the amended EIP-8151.
