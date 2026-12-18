---
id: ibclotterygame-c5aafe85-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  name: "IBCLotteryGame"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 18392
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
  source: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  file: "IBCLotteryGame.sol"
  line: 466
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  file: "IBCLotteryGame.sol"
  line: 467
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  file: "IBCLotteryGame.sol"
  lines:
  - 605
  - 607
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  file: "IBCLotteryGame.sol"
  line: 634
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address when it also ends a round"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  file: "IBCLotteryGame.sol"
  line: 654
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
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
  call: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  data: "0x3ccfd60b"
  from: "0xa92fbe25a9e276f6b845d62faa88dbf0999f8007"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xa92fbe25a9e276f6b845d62faa88dbf0999f8007"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xa92fbe25a9e276f6b845d62faa88dbf0999f8007"
  is: 23
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa92fbe25a9e276f6b845d62faa88dbf0999f8007"
  is: 16
  says: "the address is player 16 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256,uint256)"
  args:
  - 16
  is:
  - 4421648928499045
  - 5001436801544
  - 208920292913405
  - 4033531056222894390
  says: "player 16 has 4.0382 ETH of winnings, dividends, referral rewards and token share to withdraw"
  for:
  - evidence-2
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

IBCLotteryGame is a FoMo3D-style game that keeps players' winnings, dividends, referral rewards and token share and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 16](https://etherscan.io/address/0xa92fbe25a9e276f6b845d62faa88dbf0999f8007#code), holding 4.0382 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 605-607) carries isHuman, which reads extcodesize of the caller (lines 466-467) and reverts with "sorry humans only" unless it is zero. withdraw is the only function that sends a player's vaults out: it pays the player's own address (lines 634, 654). A player's address is set once when it first registers in the game. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too. refundTicket (public, not gated) sends an ERC-20 ticket refund to the player's address; the ETH vaults are paid only by withdraw. refundTicket (public, not gated) sends an ERC-20 ticket refund to the player's address; the ETH vaults are paid only by withdraw.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 16 (0xa92fbe25a9e276f6b845d62faa88dbf0999f8007), which has no code and has sent 23 transactions, it succeeds. The player's vaults: 4.0382 ETH. Value read: $18,392.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
