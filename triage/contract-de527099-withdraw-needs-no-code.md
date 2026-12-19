---
id: contract-de527099-withdraw-needs-no-code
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
  address: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xde527099f9ecf94a67bc94c676694453f6bda781#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 22096
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change.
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
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  fn: "name()(string)"
  is: "Green World"
  says: "the contract answers the name Green World"
  for:
  - notes
- id: gate-reason
  bytecode: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  bytecode: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - what
  - evidence-1
- id: code-size
  bytecode: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  has: "5b33600032821461173257600080fd5b50803b801561177957"
  says: "the withdraw path requires the caller to be the transaction origin, reads the caller's code size and tests whether it is zero"
  for:
  - what
  - evidence-1
  - justification
- id: caller-with-code
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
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
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  data: "0x3ccfd60b"
  from: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  is: "0x"
  says: "withdraw called from player 52, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  is: 1
  says: "the player's key has sent a transaction"
  for:
  - notes
- id: player-id
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x9745e983360c503f0de958c352187aa3fdd28c31"
  is: 52
  says: "the address is player 52 of this game"
  for:
  - evidence-2
  - notes
- id: player-vaults
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256,uint256)"
  args:
  - 52
  is:
  - 0
  - 1231161115222591766
  - 0
  - 0
  says: "player 52 has 1.231 ETH in its vaults"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0xde527099f9ecf94a67bc94c676694453f6bda781"
  data: "0x3ccfd60b"
  from: "0x9745e983360c503f0de958c352187aa3fdd28c31"
  override:
    "0x9745e983360c503f0de958c352187aa3fdd28c31":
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

Green World is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [runtime code](https://etherscan.io/address/0xde527099f9ecf94a67bc94c676694453f6bda781#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 52](https://etherscan.io/address/0x9745e983360c503f0de958c352187aa3fdd28c31), owed 1.231 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero (the gate bytes are 5b33600032821461173257600080fd5b50803b801561177957). It then reads the caller's player id and pays that player's own address its vaults, zeroing them. The other ETH sends in the code pay the PlayerBook and game contracts, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 52 (0x9745e983360c503f0de958c352187aa3fdd28c31), which has no code and has sent 1 transaction, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. getPlayerVaults(52) gives 1.231 ETH; the contract holds 14.132 ETH and 77 of its 164 players have a vault balance.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
