---
id: klerosgovernor-e5bcea6f-stipend-locked-payout
format: 2
title: 'Kleros governor returns deposits by a send that anyone can trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may run the payout and loses nothing if it fails; a coded submitter''s deposit stays with the governor.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4"
  name: "KlerosGovernor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3558
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Return deposits with call, or keep a failed amount claimable, in a new governor; a coded submitter loses its deposit.'
evidence_level: source
checks:
- id: execute
  source: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  file: KlerosGovernor.sol
  line: 496
  has: 'function executeSubmissions() public duringApprovalPeriod {'
  says: 'anyone may execute once the submission period is over'
  for: [what, evidence-1, justification]
- id: deposit
  source: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  file: KlerosGovernor.sol
  line: 509
  has: 'submission.submitter.send(sumDeposit);'
  says: 'the deposit goes back to the submitter by an unchecked send'
  for: [what, evidence-1, justification, action]
- id: withdraw
  source: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  file: KlerosGovernor.sol
  line: 613
  has: 'function withdrawFeesAndRewards(address _beneficiary, uint _session, uint _round, uint _submissionID) public {'
  says: 'anyone may withdraw for any beneficiary'
  for: [what, evidence-2, justification]
- id: zero
  source: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  file: KlerosGovernor.sol
  line: 632
  has: 'round.contributions[_beneficiary][_submissionID] = 0;'
  says: 'the contribution is zeroed before the payment'
  for: [what, evidence-2, justification]
- id: reward
  source: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  file: KlerosGovernor.sol
  line: 634
  has: '_beneficiary.send(reward);'
  says: 'the reward goes out by an unchecked send'
  for: [what, evidence-2, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73be5ea12f3c8f48fdc2465450a79e724ac56e67c131611fe0527f9244c70400000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000000000000000000073e5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf45af161200052611fe05173be5ea12f3c8f48fdc2465450a79e724ac56e67c13103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000003b7760cc0e8c8000'
  at: 21795869
  says: 'just before a real payout in block 21,795,870, a third party''s executeSubmissions pays the submitter 4.285 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73be5ea12f3c8f48fdc2465450a79e724ac56e67c131611fe0527f9244c70400000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000000000000000000000073e5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf45af161200052611fe05173be5ea12f3c8f48fdc2465450a79e724ac56e67c13103612020526040612000f3'
    '0xbe5ea12f3c8f48fdc2465450a79e724ac56e67c1':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  at: 21795869
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: reserved
  call: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  fn: reservedETH()(uint256)
  is: 0
  says: 'no deposit or contribution is held at the block'
  for: [whose, notes]
- id: base
  call: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  fn: submissionBaseDeposit()(uint256)
  is: 4100000000000000000
  says: 'each submitted list needs a base deposit of 4.1 ETH'
  for: [notes]
- id: session
  call: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  fn: getCurrentSessionNumber()(uint256)
  is: 92
  says: 'the governor is in session 92'
  for: [notes]
- id: approved
  call: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  fn: lastApprovalTime()(uint256)
  is: 1796966459
  says: 'the last session closed on 2026-12-11'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4']
  is: 2373100000000000000
  says: 'the contract holds 2.3731 ETH'
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSubmissions and withdrawFeesAndRewards are public and pay by unchecked send (509, 634); nothing reserved now, so dormant until the next list"
  claims: "ee330e609ca8a00114aee0adddf6c5bf9f4a9ec4337883dd317018e2fa69bb3d"
related: []
---

## What happens

The Kleros governor takes a deposit of over 4 ETH with each list of transactions and pays deposits and appeal rewards back with send, in a call anyone can make. If the payee's account has code that can't take the 2,300-gas stipend, the claim is cleared and the ETH becomes the governor's.

## Evidence

- [executeSubmissions](https://etherscan.io/address/0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4#code) is open to anyone; with one list submitted it closes the session and pays the deposit back with an unchecked send.
- [withdrawFeesAndRewards](https://etherscan.io/address/0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4#code) is public for any beneficiary; it zeroes the contribution, then sends the reward without checking the result.

## Reviewer notes

### Mechanism

executeSubmissions (lines 498-523) sets sumDeposit to 0, sends the deposit to the only submitter (line 509) and lowers reservedETH; withdrawFeesAndRewards (lines 609-636) zeroes a contributor's stake and sends the reward (line 634); executeRuling sends all deposits of a disputed session to the winning submitter (line 669) in the arbitrator's call. None checks the result. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and the amount drops out of reservedETH, so it becomes ETH that approved lists may spend. A payee can send the first two itself, but anyone may send them first.

At the block the governor holds 2.3731 ETH, reservedETH is 0 and session 92 is open, so nothing is owed to a user now; the next submitted list brings a new deposit of at least 4.1 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at block 21,795,869, with a stand-in for the sender: the push pays the submitter while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the submitter's own exit: withdrawTransactionList returns a deposit only within an hour of submitting and in the first half of the period.
- An approved list could later pay the user back, by a vote; nothing obliges it to.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
