---
id: contract-fdf4b022-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw their balance"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xfdf4b0221d272c442541225b1a3aa0ce76c8d243"
  name: "F5DGame"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfdf4b0221d272c442541225b1a3aa0ce76c8d243#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1166
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: "name"
  call: "0xfdf4b0221d272c442541225b1a3aa0ce76c8d243"
  fn: "name()(string)"
  is: "F5DGame"
  says: "the contract answers the name F5DGame"
  for:
  - "name"
  - "notes"
- id: "gate-reason"
  bytecode: "0xfdf4b0221d272c442541225b1a3aa0ce76c8d243"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - "what"
  - "evidence-1"
- id: "withdraw-selector"
  bytecode: "0xfdf4b0221d272c442541225b1a3aa0ce76c8d243"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - "what"
  - "evidence-1"
- id: "player-vaults"
  call: "0xfdf4b0221d272c442541225b1a3aa0ce76c8d243"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 16
  is:
  - 261627147515691684
  - 23720135034612825
  - 1264192803774401
  says: "player 16 has 0.2866 ETH in its vaults"
  for:
  - "evidence-2"
  - "notes"
- id: "caller-without-code"
  call: "0xfdf4b0221d272c442541225b1a3aa0ce76c8d243"
  data: "0x3ccfd60b"
  from: "0xcfea989b6694a8faef0924f560a38873846996f7"
  is: "0x"
  says: "withdraw called from player 16, which has no code, succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player-code"
  code: "0xcfea989b6694a8faef0924f560a38873846996f7"
  is: "empty"
  says: "player 16 has no code today"
  for:
  - "evidence-2"
- id: "player-nonce"
  nonce: "0xcfea989b6694a8faef0924f560a38873846996f7"
  is: 13
  says: "player 16's key has sent transactions"
  for:
  - "notes"
- id: "caller-with-code"
  call: "0xfdf4b0221d272c442541225b1a3aa0ce76c8d243"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "weth-code"
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - "evidence-2"
- id: "caller-code-override"
  call: "0xfdf4b0221d272c442541225b1a3aa0ce76c8d243"
  data: "0x3ccfd60b"
  from: "0xcfea989b6694a8faef0924f560a38873846996f7"
  override:
    "0xcfea989b6694a8faef0924f560a38873846996f7":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
---


## What happens

F5DGame is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [runtime code](https://etherscan.io/address/0xfdf4b0221d272c442541225b1a3aa0ce76c8d243#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 16](https://etherscan.io/address/0xcfea989b6694a8faef0924f560a38873846996f7) succeeds with 0.2866 ETH in its vault; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero. It then pays the caller's stored player vaults and zeroes them. The other ETH sends pay the game's helper contracts, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 16 (no code, 13 transactions) it succeeds; with a state override that gives player 16 one byte of code it reverts with the same reason. getPlayerVaults(16) gives 0.2866 ETH. A scan of plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance, found 7 players with a balance; no player with code has a balance.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 7 players owed 0.74335422 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
