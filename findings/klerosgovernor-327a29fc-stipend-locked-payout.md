---
id: klerosgovernor-327a29fc-stipend-locked-payout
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
  address: "0x327a29fce0a6490e4236240be176daa282eccfdf"
  name: "KlerosGovernor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x327a29fce0a6490e4236240be176daa282eccfdf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 69699
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Return deposits with call, or keep a failed amount claimable, in a new governor; a coded submitter loses its deposit.'
evidence_level: source
checks:
- id: record
  source: '0x327a29fce0a6490e4236240be176daa282eccfdf'
  file: KlerosGovernor.sol
  line: 489
  has: 'submission.submitter = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x327a29fce0a6490e4236240be176daa282eccfdf'
  file: KlerosGovernor.sol
  line: 738
  has: 'submission.submitter.send(session.sumDeposit);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x89205a90999a73be79b56e8d3527fc79c019e3cf8f6ac0a690c13e4a78a9083b'
  to: '0x82458d1c812d7c930bb3229c9e159cbabd9aa8cb'
  ok: true
  says: 'the real payout, in block 25,770,128'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x4d2f8c3b4052aca0360a50ae9b47cfc084cd1e28'
  data: '0x00000000'
  from: '0x4d2f8c3b4052aca0360a50ae9b47cfc084cd1e28'
  at: 25770127
  override:
    '0x4d2f8c3b4052aca0360a50ae9b47cfc084cd1e28':
      code: '0x36600557005b73456def23207f22f284083466cba79cc43b23d74d31611fe0527fa8f0802e00000000000000000000000000000000000000000000000000000000610000527f0000006000000000000000000000000000000000000000000000000000000000610020527f000000a000000000000000000000000000000000000000000000000000000000610040527f000000e000000000000000000000000000000000000000000000000000000000610060527f00000001000000000000000000000000988b3a538b618c7a603e1c11ab82cd16610080527fdbe28069000000000000000000000000000000000000000000000000000000006100a0527f00000001000000000000000000000000000000000000000000000000000000006100c0527f00000000000000000000000000000000000000000000000000000000000000006100e0527f0000000100000000000000000000000000000000000000000000000000000000610100527f0000002000000000000000000000000000000000000000000000000000000000610120527f000000248bb04875000000000000000000000000000000000000000000000000610140527f000000000000068c000000000000000000000000000000000000000000000000610160527f0000000000000000000000000000000000000000000000000000000000000000610180526000600061018460007f00000000000000000000000000000000000000000000000000000000000000007382458d1c812d7c930bb3229c9e159cbabd9aa8cb5af161200052611fe05173456def23207f22f284083466cba79cc43b23d74d3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000739a1adda3010000'
  says: 'a third party''s call to the arbitrator pays the winning submitter 8.33 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x4d2f8c3b4052aca0360a50ae9b47cfc084cd1e28'
  data: '0x00000000'
  from: '0x4d2f8c3b4052aca0360a50ae9b47cfc084cd1e28'
  at: 25770127
  override:
    '0x4d2f8c3b4052aca0360a50ae9b47cfc084cd1e28':
      code: '0x36600557005b73456def23207f22f284083466cba79cc43b23d74d31611fe0527fa8f0802e00000000000000000000000000000000000000000000000000000000610000527f0000006000000000000000000000000000000000000000000000000000000000610020527f000000a000000000000000000000000000000000000000000000000000000000610040527f000000e000000000000000000000000000000000000000000000000000000000610060527f00000001000000000000000000000000988b3a538b618c7a603e1c11ab82cd16610080527fdbe28069000000000000000000000000000000000000000000000000000000006100a0527f00000001000000000000000000000000000000000000000000000000000000006100c0527f00000000000000000000000000000000000000000000000000000000000000006100e0527f0000000100000000000000000000000000000000000000000000000000000000610100527f0000002000000000000000000000000000000000000000000000000000000000610120527f000000248bb04875000000000000000000000000000000000000000000000000610140527f000000000000068c000000000000000000000000000000000000000000000000610160527f0000000000000000000000000000000000000000000000000000000000000000610180526000600061018460007f00000000000000000000000000000000000000000000000000000000000000007382458d1c812d7c930bb3229c9e159cbabd9aa8cb5af161200052611fe05173456def23207f22f284083466cba79cc43b23d74d3103612020526040612000f3'
    '0x456def23207f22f284083466cba79cc43b23d74d':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: reserved
  call: '0x327a29fce0a6490e4236240be176daa282eccfdf'
  fn: reservedETH()(uint256)
  is: 0
  says: 'no deposit or contribution is held at the block'
  for: [evidence-2, whose, notes]
- id: base
  call: '0x327a29fce0a6490e4236240be176daa282eccfdf'
  fn: submissionBaseDeposit()(uint256)
  is: 4100000000000000000
  says: 'each submitted list needs a base deposit of 4.1 ETH'
  for: [what, notes]
- id: session
  call: '0x327a29fce0a6490e4236240be176daa282eccfdf'
  fn: getCurrentSessionNumber()(uint256)
  is: 26
  says: 'the governor is in session 26'
  for: [notes]
- id: payee-code
  code: '0x456def23207f22f284083466cba79cc43b23d74d'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x327a29fce0a6490e4236240be176daa282eccfdf']
  is: 0
  says: 'the contract holds 0 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: executeSubmissions and executeRuling pay the submitter by unchecked send (570, 738) in anyone's call; unchecked sentence on another governor dropped"
  claims: "8b94cf5afd296cb567ddb529b76301dc2d1f9d0cd1b0f76fda04b16cf36f10d9"
related: []
---

## What happens

This Kleros governor takes a deposit of over 4 ETH with each list of transactions, and pays deposits and rewards back with send in calls anyone can make. If the payee's account has code that can't take the 2,300-gas stipend, the claim is cleared and the ETH becomes the governor's.

## Evidence

- [executeRuling and executeSubmissions](https://etherscan.io/address/0x327a29fce0a6490e4236240be176daa282eccfdf#code) pay the winning submitter with an unchecked send, in the arbitrator's or any other account's transaction.
- [The governor](https://etherscan.io/address/0x327a29fce0a6490e4236240be176daa282eccfdf#code) is in use: a ruling in block 25,770,128 paid a submitter 8.33 ETH. At the block it holds 0 ETH and no deposit is open.

## Reviewer notes

### Mechanism

submitList stores msg.sender with its deposit (line 489). executeSubmissions pays the only submitter of a session and executeRuling the winner of a dispute (line 738); withdrawFeesAndRewards pays appeal rewards to any beneficiary. Each clears the record first and does not check the send, so a refused amount becomes ETH the governor can spend. A payee can send some of these calls itself, but anyone may send them first.

At the block: balance 0 ETH, session 26, no deposit reserved, base deposit 4.1 ETH. The next submitted list brings a new deposit.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 25,770,128), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the submitter's own exit once the session closes: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts below 0.1 ETH that were called in the 90 days to the block and made 2,300-gas pushes earlier.
- 2026-12-22: #4529: reworded: dropped an unchecked sentence about the governor at 0xe5bcea6f.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
