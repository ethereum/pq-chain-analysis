---
id: revolution2-baab9453-withdraw-needs-no-code
format: 2
title: 'Investors whose account has code can no longer take their dividends'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless an investor moves its account to code; then the only payout of its dividends refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xbaab94537089021859fe7ab4819c5ab495b5e8ab"
  name: "Revolution2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbaab94537089021859fe7ab4819c5ab495b5e8ab#code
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
action: 'Take the dividends before the account moves to code; the check can''t be changed.'
evidence_level: onchain
checks:
- id: gate
  source: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  file: Revolution2.sol
  line: 421
  has: require(msg.sender.isNotContract(), "only externally accounts");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  file: Revolution2.sol
  line: 113
  has: length := extcodesize(addr)
  says: isNotContract reads the account's code size
  for:
  - what
  - evidence-1
- id: exit
  source: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  file: Revolution2.sol
  line: 526
  has: function getMyDividends() public notFromContract
  says: getMyDividends carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  file: Revolution2.sol
  line: 545
  has: msg.sender.transfer(dividends);
  says: dividends are sent to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  data: '0xd50030ad'
  from: '0x003e36550908907c2a2da960fd19a419b9a774b7'
  is: 0x
  says: an investor without code can take its dividends
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  data: '0xd50030ad'
  from: '0x003e36550908907c2a2da960fd19a419b9a774b7'
  override:
    '0x003e36550908907c2a2da960fd19a419b9a774b7':
      code: '0x00'
  reverts_with: only externally accounts
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  is: 7777269041154
  says: the contract holds 7.77727e-06 ETH
  for:
  - evidence-2
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Revolution2 pays its investors daily dividends out of the ETH it holds, only when the investor itself calls for them. That call refuses an account that has code. An investor whose account moves to code can no longer take what the contract owes it, and nobody else can take it out for it.

## Evidence

- [getMyDividends](https://etherscan.io/address/0xbaab94537089021859fe7ab4819c5ab495b5e8ab#code) refuses any caller that has code. It is the only way to the dividends.
- [The contract](https://etherscan.io/address/0xbaab94537089021859fe7ab4819c5ab495b5e8ab#code) holds 7.77727e-06 ETH. 0x003e3655 can take its dividends now, but not once its account has code.

## Reviewer notes

### Mechanism

getMyDividends requires that the caller has no code, works out its dividends since its last payout and sends them; a plain ETH transfer to the contract reaches the same function. doInvest carries the check too. When the dividends are larger than the balance, the contract sends what it has and starts a new round, which forgets all earlier investments.

At the block: balance 7.77727e-06 ETH, far less than the dividends recorded, so the first to ask takes it. Of 122 accounts that ever used the contract, 19 without code can take dividends now, and none with code is owed any. The owner can also send the balance to an address of its choice (testWithdraw); nothing obliges it to pay an investor.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block from 0x003e3655: the payout succeeds, and is refused once the account has one byte of code.
- Every account that ever sent the contract a transaction was tried.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
