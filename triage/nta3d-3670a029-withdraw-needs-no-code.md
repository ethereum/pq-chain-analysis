---
id: nta3d-3670a029-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x3670a029a6ce9be3bd62c76853e747e65ddf6431"
  name: "NTA3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3670a029a6ce9be3bd62c76853e747e65ddf6431#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 47
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their earnings before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  source: "0x3670a029a6ce9be3bd62c76853e747e65ddf6431"
  file: "NTA3D.sol"
  line: 170
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x3670a029a6ce9be3bd62c76853e747e65ddf6431"
  file: "NTA3D.sol"
  line: 171
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x3670a029a6ce9be3bd62c76853e747e65ddf6431"
  file: "NTA3D.sol"
  lines:
  - 376
  - 378
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x3670a029a6ce9be3bd62c76853e747e65ddf6431"
  file: "NTA3D.sol"
  line: 395
  has: "pIDPlayer[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0x3670a029a6ce9be3bd62c76853e747e65ddf6431"
  data: "0x3ccfd60b"
  from: "0xe27aa5e7d8906779586cfb9dba2935bddd7c8210"
  override:
    "0xe27aa5e7d8906779586cfb9dba2935bddd7c8210":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x3670a029a6ce9be3bd62c76853e747e65ddf6431"
  data: "0x3ccfd60b"
  from: "0xe27aa5e7d8906779586cfb9dba2935bddd7c8210"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xe27aa5e7d8906779586cfb9dba2935bddd7c8210"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xe27aa5e7d8906779586cfb9dba2935bddd7c8210"
  is: 366
  says: "the player's key has sent transactions"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

NTA3D is a FoMo3D-style game that keeps players' earnings and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x3670a029a6ce9be3bd62c76853e747e65ddf6431#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- [This player](https://etherscan.io/address/0xe27aa5e7d8906779586cfb9dba2935bddd7c8210) can withdraw today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

withdraw (lines 376-378) carries isHuman, which reads extcodesize of the caller (lines 170-171) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (line 395). An account that adopts code under EIP-8298 keeps it for good, so its earnings stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by a player (0xe27aa5e7d8906779586cfb9dba2935bddd7c8210), which has no code and has sent 366 transactions, succeeds, and a run on a local fork paid it 0.0175 ETH; with code on that account the same call reverts with "sorry humans only". getPlayerVaults(), called from that account, shows the same total.
- Players: the accounts that called the game before, each tried on a local fork.
- The player shown is also the first of the game's partner addresses. teamWithdraw pays partners their fees, not a player's earnings, and refuses a caller with code too.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
