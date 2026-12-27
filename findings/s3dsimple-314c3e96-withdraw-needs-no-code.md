---
id: s3dsimple-314c3e96-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  name: "S3DSimple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  source: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  file: "S3DSimple.sol"
  line: 107
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  file: "S3DSimple.sol"
  line: 108
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  file: "S3DSimple.sol"
  lines:
  - 151
  - 153
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  file: "S3DSimple.sol"
  line: 183
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  file: "S3DSimple.sol"
  line: 209
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  data: "0x3ccfd60b"
  from: "0xc3f465fd001f78dceef6f47fd18e3b04f95f2337"
  override:
    "0xc3f465fd001f78dceef6f47fd18e3b04f95f2337":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-without-code
  call: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  data: "0x3ccfd60b"
  from: "0xc3f465fd001f78dceef6f47fd18e3b04f95f2337"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xc3f465fd001f78dceef6f47fd18e3b04f95f2337"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xc3f465fd001f78dceef6f47fd18e3b04f95f2337"
  is: 461
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xc3f465fd001f78dceef6f47fd18e3b04f95f2337"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - notes
- id: player-vaults
  call: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  fn: "getPlayerVaults(uint256)(uint256,uint256)"
  args:
  - 3
  is:
  - 3960000000000018
  - 4545391425405224
  says: "player 3 has 0.0085 ETH of winnings and dividends to withdraw"
  for:
  - evidence-2
  - notes
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  is: 9459999999999998
  says: "the game holds 0.0095 ETH"
  for:
  - whose
- id: fee-account
  bytecode: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  has: "73c3f465fd001f78dceef6f47fd18e3b04f95f2337"
  says: "the code pushes 0xc3f465fd001f78dceef6f47fd18e3b04f95f2337, an account it pays its fee shares to"
  for:
  - whose
- id: fee-account-id
  call: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xc3f465fd001f78dceef6f47fd18e3b04f95f2337"
  is: 3
  says: "that fee account is player 3 of this game"
  for:
  - whose
- id: fee-account-vaults
  call: "0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8"
  fn: "getPlayerVaults(uint256)(uint256,uint256)"
  args:
  - 3
  is:
  - 3960000000000018
  - 4545391425405224
  says: "its vaults hold 0.0085 ETH"
  for:
  - whose
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: withdraw refuses a caller with code and pays only the player's own earnings; the bytecode's other ETH sends are the exits named; whose is mixed by the operator's own share."
  claims: "e533326842da1cf1c4c4047391df46df8cc0aff8a69670f872bd9fc0aec312e4"
related: []
---

## What happens

S3DSimple is a FoMo3D-style game that keeps players' winnings and dividends and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0x314c3e96b4c69f8b395d584ebbf981abeef0d5e8#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- [Player 3](https://etherscan.io/address/0xc3f465fd001f78dceef6f47fd18e3b04f95f2337) can withdraw its 0.0085 ETH today; with code on its account the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

withdraw (lines 151-153) carries isHuman, which reads extcodesize of the caller (lines 107-108) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 183 and 209). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,720,000: withdraw called by player 3 (0xc3f465fd001f78dceef6f47fd18e3b04f95f2337), which has no code and has sent 461 transactions, succeeds, and a run on a local fork paid it; with code on that account the same call reverts with "sorry humans only". Its vaults: 0.0085 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 4 players, 2 with a balance.
- The player shown is also the game's operator address, which has no other way to take its vaults.
- Every CALL and SELFDESTRUCT in the runtime code, traced to the functions that reach it: withdraw pays a player's own earnings, to the player's own address. The other ETH sends forward a name fee to the PlayerBook or pay the game's fee accounts their share.
- Whose: the account the game pays its fee shares to, 0xc3f465fd001f78dceef6f47fd18e3b04f95f2337, is player 3; its vaults hold 0.0085 ETH, 89.9% of the 0.0095 ETH held, so mixed.

### History

- 2026-12-27: found by a search for the revert reason in every contract up to block 9,999,999 (#5738).
- 2026-12-27: #5901: confirmed by a second reader (skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude), who traced every ETH send in the bytecode: withdraw pays only the player's own earnings, and the other exits are the ones named here. `whose` users to mixed, by the operator's own share.
