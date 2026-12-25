---
id: revolution2-baab9453-withdraw-needs-no-code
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
- id: code-1
  code: '0x16535dae342c3cc2daa881f220d580ba8e7aa459'
  is: delegation
  says: one of the accounts that used the contract has code, a delegation
  for:
  - notes
- id: code-2
  code: '0x69bd7f72b98aeecf78ac87823e9ad45ffa85b0c1'
  is: delegation
  says: one of the accounts that used the contract has code, a delegation
  for:
  - notes
- id: code-3
  code: '0x6d1d5389e906374afbe175913282fde0eb6124a6'
  is: delegation
  says: one of the accounts that used the contract has code, a delegation
  for:
  - notes
- id: code-4
  code: '0x9ec7043efb31e7ac8d2982204042ec4904780771'
  is: delegation
  says: one of the accounts that used the contract has code, a delegation
  for:
  - notes
- id: code-5
  code: '0xe95c9c331f208e5a1d4ad9f6351a4504b202cd82'
  is: delegation
  says: one of the accounts that used the contract has code, a delegation
  for:
  - notes
- id: div-zero-1
  call: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  fn: investorDividendsAtNow(address)(uint256)
  args:
  - '0x16535dae342c3cc2daa881f220d580ba8e7aa459'
  is: 0
  says: that account with code has no dividends
  for:
  - notes
- id: div-zero-2
  call: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  fn: investorDividendsAtNow(address)(uint256)
  args:
  - '0x69bd7f72b98aeecf78ac87823e9ad45ffa85b0c1'
  is: 0
  says: that account with code has no dividends
  for:
  - notes
- id: div-zero-3
  call: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  fn: investorDividendsAtNow(address)(uint256)
  args:
  - '0x6d1d5389e906374afbe175913282fde0eb6124a6'
  is: 0
  says: that account with code has no dividends
  for:
  - notes
- id: div-zero-4
  call: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  fn: investorDividendsAtNow(address)(uint256)
  args:
  - '0x9ec7043efb31e7ac8d2982204042ec4904780771'
  is: 0
  says: that account with code has no dividends
  for:
  - notes
- id: div-zero-5
  call: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  fn: investorDividendsAtNow(address)(uint256)
  args:
  - '0xe95c9c331f208e5a1d4ad9f6351a4504b202cd82'
  is: 0
  says: that account with code has no dividends
  for:
  - notes
- id: doinvest
  source: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  file: Revolution2.sol
  line: 549
  has: function doInvest(address referrerAddr) public payable notFromContract balanceChanged {
  says: doInvest carries the check too
  for:
  - notes
- id: fallback
  source: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  file: Revolution2.sol
  line: 434
  has: getMyDividends();
  says: a plain ETH transfer to the contract reaches getMyDividends
  for:
  - notes
- id: wave
  source: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  file: Revolution2.sol
  line: 539
  has: if (address(this).balance <= dividends) {
  says: when the dividends exceed the balance, the contract starts a new round
  for:
  - notes
- id: wave-new
  source: '0xbaab94537089021859fe7ab4819c5ab495b5e8ab'
  file: Revolution2.sol
  line: 663
  has: m_investors = new InvestorsStorage();
  says: a new round replaces the investor store
  for:
  - notes
- id: head-code
  code: '0x16535dae342c3cc2daa881f220d580ba8e7aa459'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on getMyDividends and doInvest, the five coded accounts' zero dividends and the balance re-run at the block."
  claims: "927538cd079bdfa2f6f1579e448c82f745491d596b51630a95674b942d9a5bcb"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "796994b14c76f7c39c7e367021dd1dac1d6c1018bbfb37cd0d575142e57d436f"
related: []
---

## What happens

Revolution2 pays its investors daily dividends out of the ETH it holds, only when the investor itself calls for them. That call refuses an account that has code. An investor whose account moves to code can no longer take what the contract owes it, and nobody else can take it out for it.

## Evidence

- [getMyDividends](https://etherscan.io/address/0xbaab94537089021859fe7ab4819c5ab495b5e8ab#code) refuses a caller that has code. It is the only way to the dividends.
- [The contract](https://etherscan.io/address/0xbaab94537089021859fe7ab4819c5ab495b5e8ab#code) holds 7.77727e-06 ETH. 0x003e3655 can take its dividends now, but not once its account has code.

## Reviewer notes

### Mechanism

getMyDividends requires that the caller has no code, works out its dividends since its last payout and sends them; a plain ETH transfer to the contract reaches the same function. doInvest carries the check too. When the dividends are larger than the balance, the contract sends what it has and starts a new round, which forgets all earlier investments.

At the block: balance 7.77727e-06 ETH, far less than the dividends recorded, so the first to ask takes it. Of 134 accounts that ever sent the contract a transaction, 22 without code can take dividends now, and none with code is owed any. At the head (block 26,691,755), the accounts with code still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block from 0x003e3655: the payout succeeds, and is refused once the account has one byte of code.
- Every account that ever sent the contract a transaction was tried.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 134 accounts; at 26,699,774, 5 have EIP-7702 delegations: 0x16535dae342c3cc2daa881f220d580ba8e7aa459, 0x69bd7f72b98aeecf78ac87823e9ad45ffa85b0c1, 0x6d1d5389e906374afbe175913282fde0eb6124a6, 0x9ec7043efb31e7ac8d2982204042ec4904780771, 0xe95c9c331f208e5a1d4ad9f6351a4504b202cd82.
