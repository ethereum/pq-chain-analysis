---
id: hedgefund-f5a366a7-withdraw-needs-no-code
format: 2
title: 'Investors whose account has code cannot claim from this investment contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless an investor moves its account to code; then getMyDividends, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034"
  name: "HedgeFund"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Claim before the account moves to code; a delegated account can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: gate
  source: '0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034'
  file: HedgeFund.sol
  line: 423
  has: require(msg.sender.isNotContract(), "only externally accounts");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034'
  file: HedgeFund.sol
  line: 115
  has: length := extcodesize(addr)
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034'
  file: HedgeFund.sol
  line: 547
  has: msg.sender.transfer(dividends);
  says: the exit pays the investor
  for:
  - what
  - notes
- id: plain-stake
  call: '0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034'
  data: '0x900334b10000000000000000000000000fb1e863a473eb1af105df0183274c8c4623dcb3'
  is: '0x0000000000000000000000000000000000000000000003a63d56246e12f7fd76'
  says: 0x0fb1e863 has 17,233.68 ETH of dividends on record
  for:
  - notes
  - evidence-2
- id: plain
  call: '0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034'
  data: '0xd50030ad'
  from: '0x0fb1e863a473eb1af105df0183274c8c4623dcb3'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034'
  data: '0xd50030ad'
  from: '0x0fb1e863a473eb1af105df0183274c8c4623dcb3'
  override:
    '0x0fb1e863a473eb1af105df0183274c8c4623dcb3':
      code: '0x00'
  reverts_with: only externally accounts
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
  - '0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034'
  is: 80529421239000
  says: the contract holds 0.000081 ETH
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0c2-f48c-72d9-89c8-36634b6820e3, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: notFromContract refuses a caller with code, getMyDividends pays an uncoded investor, dividends and held balance match."
  claims: "28966e29a7e830b0ccd0c98112b312d85c9640bd91b4a8a9908e5f3d02078c78"
related: []
---

## What happens

This contract paid daily dividends on ETH that users put in, and pays them only in getMyDividends, which refuses a caller that has code. An investor whose account moves to code can no longer claim what is left.

## Evidence

- [getMyDividends](https://etherscan.io/address/0xf5a366a70ea70f5df79adad5ebce2a1ac38fd034#code) refuses every account with code, with "only externally accounts".
- [An investor](https://etherscan.io/address/0x0fb1e863a473eb1af105df0183274c8c4623dcb3) that has 17,233.68 ETH of dividends on record can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

getMyDividends carries notFromContract, which reads the caller's code size, and pays the caller its dividends, or all the contract holds when that is less. Nothing pays an investment back.

At the block, 12 accounts have an investment on record, 92.1791 ETH in all, and dividends that have grown to more than the 0.000081 ETH the contract holds. None of them has code. The next one to call takes all of the ETH, and the contract then starts over with an empty list. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x0fb1e863, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and its investment, its dividends and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4717: checked; the exit, holders and guards re-read at block 26660000.
- 2026-12-24: #5097: at 26,690,000, 12 accounts; none has code at 26,699,774.
