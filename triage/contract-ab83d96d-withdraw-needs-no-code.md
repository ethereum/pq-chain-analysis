---
id: contract-ab83d96d-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw their balance
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xab83d96de35bad6f234178fbb6507203488e9626"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xab83d96de35bad6f234178fbb6507203488e9626#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 728790
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: name
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  fn: "name()(string)"
  is: "Gold Apple"
  says: "the contract answers the name Gold Apple"
  for:
  - notes
- id: gate-reason
  bytecode: "0xab83d96de35bad6f234178fbb6507203488e9626"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  bytecode: "0xab83d96de35bad6f234178fbb6507203488e9626"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - what
  - evidence-1
- id: code-size
  bytecode: "0xab83d96de35bad6f234178fbb6507203488e9626"
  has: "5b33600032821461162457600080fd5b50803b801561166b57"
  says: "the withdraw path requires the caller to be the transaction origin, reads the caller's code size and tests whether it is zero"
  for:
  - what
  - evidence-1
  - justification
- id: caller-with-code
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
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
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  data: "0x3ccfd60b"
  from: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  is: "0x"
  says: "withdraw called from player 153, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  is: 139
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  is: 153
  says: "the address is player 153 of this game"
  for:
  - evidence-2
  - notes
- id: player-vaults
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - 153
  is:
  - 1188174533583414253
  - 0
  - 0
  - 1652024869149851
  - 165698816120715710
  - 21479404929826059066
  - 0
  says: "player 153 has 22.83 ETH in its vaults"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0xab83d96de35bad6f234178fbb6507203488e9626"
  data: "0x3ccfd60b"
  from: "0x912e07d3454869b2b52e554f1d0ec9012daa5606"
  override:
    "0x912e07d3454869b2b52e554f1d0ec9012daa5606":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
---

## What happens

Gold Apple is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw.

## Evidence

- The [runtime code](https://etherscan.io/address/0xab83d96de35bad6f234178fbb6507203488e9626#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 153](https://etherscan.io/address/0x912e07d3454869b2b52e554f1d0ec9012daa5606), owed 22.83 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero (the gate bytes are 5b33600032821461162457600080fd5b50803b801561166b57). It then reads the caller's player id and pays that player's own address its vaults, zeroing them. The other ETH sends in the code pay the PlayerBook and game contracts, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 153 (0x912e07d3454869b2b52e554f1d0ec9012daa5606), which has no code and has sent 139 transactions, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. getPlayerVaults(153) gives 22.83 ETH across its vaults; the contract holds 466.116 ETH and 295 of its 311 players have a vault balance.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
