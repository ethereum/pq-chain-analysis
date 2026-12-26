---
id: boom3lucky-b15ce496-withdraw-needs-no-code
format: 2
title: 'Players whose account has code cannot withdraw their ETH from this game'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the player moves its account to code; then withdraw and refund, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb15ce49696881d3260f871f21c63fc787e6df3ae"
  name: "Boom3Lucky"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb15ce49696881d3260f871f21c63fc787e6df3ae#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xff1d9dd4b37b879150e43fe364abbc9310c508d5"
value:
  usd: 19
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
  source: '0xb15ce49696881d3260f871f21c63fc787e6df3ae'
  file: Boom3Lucky.sol
  line: 1496
  has: require(_codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xb15ce49696881d3260f871f21c63fc787e6df3ae'
  file: Boom3Lucky.sol
  line: 1495
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0xb15ce49696881d3260f871f21c63fc787e6df3ae'
  file: Boom3Lucky.sol
  line: 1835
  has: msg.sender.transfer(_val);
  says: the exit pays the player
  for:
  - what
  - notes
- id: plain-stake
  call: '0xb15ce49696881d3260f871f21c63fc787e6df3ae'
  data: '0x987f513c000000000000000000000000c53bc2cdc8a51dd87ba8a5f0c58594628bf41c6e0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000023b052f37747a4'
  says: 0xc53bc2cd has an unpaid share of round 1
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xb15ce49696881d3260f871f21c63fc787e6df3ae'
  data: '0x3ccfd60b'
  from: '0xc53bc2cdc8a51dd87ba8a5f0c58594628bf41c6e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xb15ce49696881d3260f871f21c63fc787e6df3ae'
  data: '0x3ccfd60b'
  from: '0xc53bc2cdc8a51dd87ba8a5f0c58594628bf41c6e'
  override:
    '0xc53bc2cdc8a51dd87ba8a5f0c58594628bf41c6e':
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
  source: '0xb15ce49696881d3260f871f21c63fc787e6df3ae'
  file: Boom3Lucky.sol
  line: 1847
  has: function refund(uint256 _roundId, uint256 _index) public isHuman
  says: refund also carries the same code check
  for:
  - what
  - justification
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb15ce49696881d3260f871f21c63fc787e6df3ae'
  is: 12547138861567420
  says: the contract holds 0.0125471 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and refund refuse a coded caller and pay an uncoded player; no other player payout reaches the balance."
  claims: "dbd3c1723368476bb071d8cfbebd4a6617a4bd98d39ec059a3171236a0cae6ef"
related: []
---

## What happens

This betting game keeps what players have earned and pays it in withdraw, which refuses a caller that has code; refund carries the same check. A player whose account moves to code can no longer get its ETH out.

## Evidence

- [withdraw](https://etherscan.io/address/0xb15ce49696881d3260f871f21c63fc787e6df3ae#code) refuses any caller that has code, with "sorry humans only".
- [The only player](https://etherscan.io/address/0xc53bc2cdc8a51dd87ba8a5f0c58594628bf41c6e) that is owed about 0.0100475 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries isHuman, which reads the caller's code size, and pays the caller its share of the round and its recorded balance. refund, for a bet that was never settled, carries the same check. The owner can pause both and resume them.

At the block, 1 player is owed 0.0100475 ETH; it has no code. The contract holds 0.0125471 ETH; the rest is the pot and the operator's share. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xc53bc2cd, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and whether withdraw pays it, and how much and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
