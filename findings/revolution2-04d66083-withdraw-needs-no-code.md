---
id: revolution2-04d66083-withdraw-needs-no-code
format: 2
title: 'Investors whose account has code can no longer take their dividends'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless an investor moves its account to code; then the only payout of its dividends refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x04d660832910ff492e940daff9ec7b3497e886ac"
  name: "Revolution2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x04d660832910ff492e940daff9ec7b3497e886ac#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 28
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
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 339
  has: require(msg.sender.isNotContract(), "only externally accounts");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 114
  has: length := extcodesize(addr)
  says: isNotContract reads the account's code size
  for:
  - what
  - evidence-1
- id: exit
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 403
  has: function getMyDividends() public notFromContract
  says: getMyDividends carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 414
  has: msg.sender.transfer(dividends);
  says: dividends are sent to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  data: '0xd50030ad'
  from: '0x623ca132350a4ec23fae718ad8735a9ada9639a6'
  is: 0x
  says: an investor without code can take its dividends
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  data: '0xd50030ad'
  from: '0x623ca132350a4ec23fae718ad8735a9ada9639a6'
  override:
    '0x623ca132350a4ec23fae718ad8735a9ada9639a6':
      code: '0x00'
  reverts_with: only externally accounts
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x04d660832910ff492e940daff9ec7b3497e886ac'
  is: 18712500000000000
  says: the contract holds 0.0187125 ETH
  for:
  - evidence-2
  - whose
  - notes
- id: holder-1
  code: '0x3c14569f9409fc7f79877225e3fc33837123b8e5'
  is: empty
  says: one of the three accounts that used the contract has no code
  for:
  - notes
- id: holder-2
  code: '0x623ca132350a4ec23fae718ad8735a9ada9639a6'
  is: empty
  says: one of the three accounts that used the contract has no code
  for:
  - notes
- id: holder-3
  code: '0xa3e3b80cb0c617a823be61fc545dc8866f85a511'
  is: empty
  says: one of the three accounts that used the contract has no code
  for:
  - notes
- id: div-zero-1
  call: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  fn: investorDividendsAtNow(address)(uint256)
  args:
  - '0x3c14569f9409fc7f79877225e3fc33837123b8e5'
  is: 0
  says: that account without code has no dividends
  for:
  - notes
- id: div-revert-2
  call: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  fn: investorDividendsAtNow(address)(uint256)
  args:
  - '0xa3e3b80cb0c617a823be61fc545dc8866f85a511'
  reverts: true
  says: that account's dividend calculation reverts, so it cannot take dividends
  for:
  - notes
- id: doinvest
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 418
  has: function doInvest(address referrerAddr) public payable notFromContract balanceChanged {
  says: doInvest carries the check too
  for:
  - notes
- id: fallback
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 351
  has: getMyDividends();
  says: a plain ETH transfer to the contract reaches getMyDividends
  for:
  - notes
- id: wave
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 409
  has: if (address(this).balance <= dividends) {
  says: when the dividends exceed the balance, the contract starts a new round
  for:
  - notes
- id: wave-new
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 491
  has: m_investors = new InvestorsStorage();
  says: a new round replaces the investor store
  for:
  - notes
- id: owner-sweep
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 366
  has: function testWithdraw(address addr) public onlyOwner {
  says: the owner can send the balance to an address of its choice
  for:
  - notes
- id: owner-sweep-send
  source: '0x04d660832910ff492e940daff9ec7b3497e886ac'
  file: Revolution2.sol
  line: 367
  has: addr.transfer(address(this).balance);
  says: testWithdraw sends the whole balance
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on getMyDividends and doInvest, the balance and dividends of all three accounts, and the owner's sweep re-run at the block."
  claims: "2f9b14d502b3ee14f55b43e7ea1727444b5f7c1123c5ed7778bad39d2b36878a"
related: []
---

## What happens

Revolution2 pays its investors daily dividends out of the ETH it holds, only when the investor itself calls for them. That call refuses an account that has code. An investor whose account moves to code can no longer take what the contract owes it, and nobody else can take it out for it.

## Evidence

- [getMyDividends](https://etherscan.io/address/0x04d660832910ff492e940daff9ec7b3497e886ac#code) refuses a caller that has code. It is the only way to the dividends.
- [The contract](https://etherscan.io/address/0x04d660832910ff492e940daff9ec7b3497e886ac#code) holds 0.0187125 ETH. 0x623ca132 can take its dividends now, but not once its account has code.

## Reviewer notes

### Mechanism

getMyDividends requires that the caller has no code, works out its dividends since its last payout and sends them; a plain ETH transfer to the contract reaches the same function. doInvest carries the check too. When the dividends are larger than the balance, the contract sends what it has and starts a new round, which forgets all earlier investments.

At the block: balance 0.0187125 ETH; 0x623ca132 can take 0.00013125 ETH now. Of 3 accounts that ever used the contract, none has code; 0x3c14569f has no dividends and 0xa3e3b80c's dividend calculation reverts. The owner can also send the balance to an address of its choice (testWithdraw); nothing obliges it to pay an investor.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block from 0x623ca132: the payout succeeds, and is refused once the account has one byte of code.
- Every account that ever sent the contract a transaction was tried.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
