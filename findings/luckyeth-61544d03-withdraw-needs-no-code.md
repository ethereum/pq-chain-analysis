---
id: luckyeth-61544d03-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a player moves its account to code; then withdraw refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x61544d03fec3db9b8d55b084bee1f9d062f7510b"
  name: "LuckyETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x61544d03fec3db9b8d55b084bee1f9d062f7510b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf200eebb98fb9cfcaeb5dd4be3adff2fb91a825d"
value:
  usd: 15
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x61544d03fec3db9b8d55b084bee1f9d062f7510b'
  file: LuckyETH.sol
  line: 136
  has: require(_codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x61544d03fec3db9b8d55b084bee1f9d062f7510b'
  file: LuckyETH.sol
  line: 135
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0x61544d03fec3db9b8d55b084bee1f9d062f7510b'
  file: LuckyETH.sol
  line: 363
  has: _pAddr.transfer(_percent);
  says: the exit pays the player
  for:
  - what
  - notes
- id: plain-stake
  call: '0x61544d03fec3db9b8d55b084bee1f9d062f7510b'
  data: '0x10f01eba000000000000000000000000f200eebb98fb9cfcaeb5dd4be3adff2fb91a825d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xf200eebb is on the list of players that can withdraw
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x61544d03fec3db9b8d55b084bee1f9d062f7510b'
  data: '0x3ccfd60b'
  from: '0xf200eebb98fb9cfcaeb5dd4be3adff2fb91a825d'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x61544d03fec3db9b8d55b084bee1f9d062f7510b'
  data: '0x3ccfd60b'
  from: '0xf200eebb98fb9cfcaeb5dd4be3adff2fb91a825d'
  override:
    '0xf200eebb98fb9cfcaeb5dd4be3adff2fb91a825d':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: also-1
  source: '0x61544d03fec3db9b8d55b084bee1f9d062f7510b'
  file: LuckyETH.sol
  lines: [172, 176]
  has: isHuman()
  says: buy also carries the same code check
  for:
  - what
  - notes
- id: also-2
  source: '0x61544d03fec3db9b8d55b084bee1f9d062f7510b'
  file: LuckyETH.sol
  lines: [200, 209]
  has: playerWithdraw(teamV);
  says: the owner's updateTeamV pays the previous team address's share without the check
  for:
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x61544d03fec3db9b8d55b084bee1f9d062f7510b'
  is: 10000001800000000
  says: the contract holds 0.01 ETH
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a09b-c6b9-71da-8c34-48cb3c5895c7, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller; buy and the owner's updateTeamV guards are noted; no other path pays a player's share."
  claims: "53468b7bd0f7de38de169a55f3cdf44d9fcaf7768c76a0b662588d7ffe2d25eb"
related: []
---

## What happens

This game shares a pot among its players, and pays a player's share in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer take its share.

## Evidence

- [withdraw](https://etherscan.io/address/0x61544d03fec3db9b8d55b084bee1f9d062f7510b#code) refuses any caller that has code, with "sorry humans only".
- [A player](https://etherscan.io/address/0xf200eebb98fb9cfcaeb5dd4be3adff2fb91a825d) that is owed about 0.00090004 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries isHuman, which compares the caller with tx.origin and reads its code size. It pays the caller a share of the pot that depends on when the player joined, and removes the player. buy carries the same check and pays airdrop prizes and affiliate shares. The owner's updateTeamV pays the previous team address's share without the check.

At the block, 2 players are owed 0.00120005 ETH in all; none of them has code. The contract holds 0.01 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xf200eebb, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and whether withdraw pays it, and how much and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
