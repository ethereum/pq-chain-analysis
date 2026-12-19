---
id: ibclotterygame-c7a8bdeb-withdraw-needs-no-code
format: 2
title: Players whose account takes code can no longer withdraw from this game
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then withdraw, the only payout of its ETH, refuses
  it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26653800
contract:
  address: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  name: IBCLotteryGame
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c#code
  proxy_of: null
  copies: 2
  family: '0xfcad13faf0c0dcb3f61bca7da88b4d4e4b8b5065c1ab0e4409a82308c9b375dc'
  upgradeable: 'no'
  admin: null
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell players to withdraw their vaults before their accounts take code.
evidence_level: onchain
checks:
- id: gate
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 466
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-require
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 467
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman reverts unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  lines:
  - 605
  - 607
  has: isHuman()
  says: withdraw carries the isHuman check
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 634
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address when it also ends a round
  for:
  - evidence-1
- id: payout-2
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 654
  has: plyr_[_pID].addr.transfer(_eth);
  says: withdraw pays the player's own address
  for:
  - evidence-1
- id: activated
  call: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  fn: activated_()(bool)
  is: 'true'
  says: the game is active, so withdraw passes its first check
  for:
  - what
- id: caller-with-code
  call: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  data: '0x3ccfd60b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: withdraw called from an address with code reverts at the code-size check
  for:
  - what
  - justification
- id: caller-without-code
  call: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  data: '0x3ccfd60b'
  from: '0xa92fbe25a9e276f6b845d62faa88dbf0999f8007'
  is: 0x
  says: withdraw called from the player's address, which has no code, succeeds
  for:
  - justification
- id: vaults
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  lines:
  - 1425
  - 1428
  has: .add(plyr_[_pID].tokenShare);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - whose
- id: fee-1
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 1289
  has: devATeamWallet_.transfer(_aff);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
- id: fee-2
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 1295
  has: devBTeamWallet_.transfer(_aff);
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
- id: fee-3
  source: '0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c'
  file: IBCLotteryGame.sol
  line: 1465
  has: devATeamWallet_.transfer(((_eth.mul(12)) / 100));
  says: this ETH send pays a fixed fee address, not a player
  for:
  - evidence-1
  - what
sources:
- who: skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related:
- ibclotterygame-c5aafe85-withdraw-needs-no-code
---

## What happens

IBCLotteryGame keeps each player's winnings, dividends, referral rewards and token share and pays the ETH only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0xc7a8bdeb5a2124805328bdbb2b93539cb49dc15c#code) pays players' ETH only in withdraw, whose isHuman check reverts unless the caller has no code.

## Reviewer notes

### Mechanism

The same code family as 0xc5aafe85775fe97bee49d16cc4f38aaf8dbf20c5 (the same code), whose reviewed card (ibclotterygame-c5aafe85-withdraw-needs-no-code) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,653,800 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check player-id and what rests on it (evidence-2), because it gives FAIL: 0.
- Left out here: check player-vaults and what rests on it (evidence-2, notes), because it gives FAIL: 0, 0, 0, 0.
- Left out with those parts: check weth-code.
- Left out with those parts: check player-code.
- Left out with those parts: check player-nonce.
- Left out with those parts: check addr-new.
- Left out with those parts: check refund.

### History

- 2026-12-19: Written by script from the reviewed card of the same code (ibclotterygame-c5aafe85-withdraw-needs-no-code), by tools/copies.py; no reader has read this address.
