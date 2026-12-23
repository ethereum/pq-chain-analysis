---
id: companyshare-03347abb-withdraw-needs-no-code
format: 2
title: 'Team members whose account has code cannot withdraw their share'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a team member moves its account to code; then withdraw, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x03347abb58cc3071fdbba7f7bd7cca03c8e04229"
  name: "CompanyShare"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03347abb58cc3071fdbba7f7bd7cca03c8e04229#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 52
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x03347abb58cc3071fdbba7f7bd7cca03c8e04229'
  file: CompanyShare.sol
  line: 17
  has: require(_codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x03347abb58cc3071fdbba7f7bd7cca03c8e04229'
  file: CompanyShare.sol
  line: 16
  has: _codeLength := extcodesize(_addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0x03347abb58cc3071fdbba7f7bd7cca03c8e04229'
  file: CompanyShare.sol
  line: 93
  has: team_[_pID].addr.transfer(_eth);
  says: the exit pays the team member
  for:
  - what
  - notes
- id: plain-stake
  call: '0x03347abb58cc3071fdbba7f7bd7cca03c8e04229'
  data: '0xa5ae65ba'
  from: '0x7ce07aa2fc356fa52f622c1f4df1e8eaad7febf0'
  is: '0x000000000000000000000000000000000000000000000000003d8d63cb8bfdf5'
  says: 0x7ce07aa2 is owed 0.0173254 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x03347abb58cc3071fdbba7f7bd7cca03c8e04229'
  data: '0x3ccfd60b'
  from: '0x7ce07aa2fc356fa52f622c1f4df1e8eaad7febf0'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x03347abb58cc3071fdbba7f7bd7cca03c8e04229'
  data: '0x3ccfd60b'
  from: '0x7ce07aa2fc356fa52f622c1f4df1e8eaad7febf0'
  override:
    '0x7ce07aa2fc356fa52f622c1f4df1e8eaad7febf0':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x03347abb58cc3071fdbba7f7bd7cca03c8e04229'
  is: 34650866671156206
  says: the contract holds 0.0346509 ETH
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract splits the ETH it receives among a team, and each member takes its share only in withdraw, which refuses a caller that has code. A member whose account moves to code can no longer take its share.

## Evidence

- [withdraw](https://etherscan.io/address/0x03347abb58cc3071fdbba7f7bd7cca03c8e04229#code) refuses any caller that has code, with "sorry humans only".
- [A team member](https://etherscan.io/address/0x7ce07aa2fc356fa52f622c1f4df1e8eaad7febf0) that is owed 0.0173254 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries isHuman, which reads the caller's code size, and pays the member id of the caller. One address, itself a member, can also end the contract with destroy and receive all of its ETH; nothing obliges it to pass a share on.

At the block, 4 team members are owed 0.0346511 ETH in all; none of them has code. The contract holds 0.0346509 ETH. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x7ce07aa2, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and whether withdraw pays it, and how much and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
