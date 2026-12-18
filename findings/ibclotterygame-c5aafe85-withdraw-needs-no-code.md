---
id: ibclotterygame-c5aafe85-withdraw-needs-no-code
format: 2
title: Players whose account takes code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then withdraw, the only payout of its ETH, refuses it.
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
  copies: 2
  family: '0xfcad13faf0c0dcb3f61bca7da88b4d4e4b8b5065c1ab0e4409a82308c9b375dc'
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
action: Tell players to withdraw their vaults before their accounts take code.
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
- id: vaults
  source: '0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5'
  file: IBCLotteryGame.sol
  lines:
  - 1425
  - 1428
  has: .add(plyr_[_pID].tokenShare);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - whose
  - notes
- id: fee-1
  source: '0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5'
  file: IBCLotteryGame.sol
  line: 1289
  has: devATeamWallet_.transfer(_aff);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-2
  source: '0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5'
  file: IBCLotteryGame.sol
  line: 1295
  has: devBTeamWallet_.transfer(_aff);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: fee-3
  source: '0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5'
  file: IBCLotteryGame.sol
  line: 1465
  has: devATeamWallet_.transfer(((_eth.mul(12)) / 100));
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
  - notes
- id: addr-new
  source: '0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5'
  file: IBCLotteryGame.sol
  line: 1113
  has: plyr_[_pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: refund
  source: '0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5'
  file: IBCLotteryGame.sol
  line: 1348
  has: ibcToken_.transfer(_playerAddress, _refund);
  says: refundTicket sends a player tokens, not ETH
  for:
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (466-467) gates withdraw (605-607), the only ETH payout of player vaults (634, 654); other sends pay constructor-set dev wallets; refundTicket pays only tokens"
  claims: "f6854511c024a54c08f6442d48df1366cbf06adb7b30fa70a5f526215eadc475"
related: []
---

## What happens

IBCLotteryGame keeps each player's winnings, dividends, referral rewards and token share and pays the ETH only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5#code) pays players' ETH only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 16](https://etherscan.io/address/0xa92fbe25a9e276f6b845d62faa88dbf0999f8007#code), holding 4.0382 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 605-607) carries isHuman, which reads the caller's code size (lines 466-467) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at lines 1425 and 1428 (lines 634 and 654). The game's other ETH sends pay fixed fee addresses (lines 1289, 1295 and 1465). refundTicket, open to anyone, sends a player a quarter of its ticket tokens (line 1348); it pays no ETH. The game writes a player's address when a new caller first plays (line 1113), and nothing else writes it.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 16 (0xa92fbe25a9e276f6b845d62faa88dbf0999f8007), which has no code and has sent 23 transactions, it succeeds. The player's vaults: 4.0382 ETH.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: confirmed by a second reader.
