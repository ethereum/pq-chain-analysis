---
id: companyshare-03347abb-withdraw-needs-no-code
format: 2
title: 'Team members whose account has code cannot withdraw their share'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a team member moves its account to code; then withdraw refuses it; the admin can still destroy.'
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
  from: '0x6b5d2ba1691e30376a394c13e38f48e25634724f'
  is: '0x000000000000000000000000000000000000000000000000001ec6b1e5c5fef8'
  says: 0x6b5d2ba1 is owed 0.0086627 ETH
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x03347abb58cc3071fdbba7f7bd7cca03c8e04229'
  data: '0x3ccfd60b'
  from: '0x6b5d2ba1691e30376a394c13e38f48e25634724f'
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
  from: '0x6b5d2ba1691e30376a394c13e38f48e25634724f'
  override:
    '0x6b5d2ba1691e30376a394c13e38f48e25634724f':
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: destroy
  source: '0x03347abb58cc3071fdbba7f7bd7cca03c8e04229'
  file: CompanyShare.sol
  lines: [127, 129]
  has: suicide(0x7ce07aa2fc356fa52f622c1f4df1e8eaad7febf0);
  says: the admin member can destroy the contract without the code check and take all its ETH
  for:
  - what
  - justification
  - notes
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
reviews:
- who: "skylenet:T-01a2a09b-c6b9-71da-8c34-48cb3c5895c7, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a coded caller; a non-admin member is paid; the admin destroy path is noted; no other path reaches the share."
  claims: "5f5b07ddae0f2a2da262fc03e51533d8aca0d3d14d034be8e6bf54e14a61727c"
related: []
---

## What happens

This contract splits the ETH it receives among a team; withdraw pays each member its share but refuses a caller that has code. A member whose account moves to code can no longer withdraw its share; the admin member can still destroy the contract and take all its ETH.

## Evidence

- [withdraw](https://etherscan.io/address/0x03347abb58cc3071fdbba7f7bd7cca03c8e04229#code) refuses any caller that has code, with "sorry humans only".
- [A team member](https://etherscan.io/address/0x6b5d2ba1691e30376a394c13e38f48e25634724f) that is owed 0.0086627 ETH can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries isHuman, which reads the caller's code size, and pays the member id of the caller. One address, itself a member, can also end the contract with destroy, which has no code check and sends all of its ETH to it; nothing obliges it to pass a share on.

At the block, 4 team members are owed 0.0346511 ETH in all; none of them has code. The contract holds 0.0346509 ETH. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x6b5d2ba1, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and whether withdraw pays it, and how much and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 4 accounts; none has code at 26,699,774.
