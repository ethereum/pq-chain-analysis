---
id: linguo-d8f8019c-stipend-locked-payout
format: 2
title: "Kleros translation escrow pays its parties by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0xd8f8019c025c2ba6745543d9a3c338de1b98c103"
  name: "Linguo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd8f8019c025c2ba6745543d9a3c338de1b98c103#code
  proxy_of:
  copies: 9
  family: '0x29b85536f17a6093c0f16445551ec03ba771248e723d34d01a6ceebec30c4200'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Pay with call, or keep a failed amount claimable, in a new deployment; a coded party loses its payment today."
evidence_level: source
checks:
- id: accept
  source: "0xd8f8019c025c2ba6745543d9a3c338de1b98c103"
  file: contracts/0.7.x/Linguo.sol
  line: 334
  has: "function acceptTranslation(uint256 _taskID) external {"
  says: "anyone may close an unchallenged task once its review period has passed"
  for: [what, evidence-1, justification]
- id: paytr
  source: "0xd8f8019c025c2ba6745543d9a3c338de1b98c103"
  file: contracts/0.7.x/Linguo.sol
  line: 341
  has: "task.parties[uint256(Party.Translator)].send(amount);"
  says: "the translator gets the price and its deposit by a send whose result is not checked"
  for: [what, evidence-1, justification, action]
- id: reimburse
  source: "0xd8f8019c025c2ba6745543d9a3c338de1b98c103"
  file: contracts/0.7.x/Linguo.sol
  line: 312
  has: "function reimburseRequester(uint256 _taskID) external {"
  says: "anyone may close a task whose deadline has passed"
  for: [what, evidence-1]
- id: refund
  source: "0xd8f8019c025c2ba6745543d9a3c338de1b98c103"
  file: contracts/0.7.x/Linguo.sol
  line: 323
  has: "task.requester.send(amount);"
  says: "the requester gets its deposit back the same way"
  for: [what, evidence-1]
- id: withdraw
  source: "0xd8f8019c025c2ba6745543d9a3c338de1b98c103"
  file: contracts/0.7.x/Linguo.sol
  lines: [476, 480]
  has: "function withdrawFeesAndRewards("
  says: "the withdrawal of appeal fees takes any beneficiary"
  for: [evidence-2]
- id: zero
  source: "0xd8f8019c025c2ba6745543d9a3c338de1b98c103"
  file: contracts/0.7.x/Linguo.sol
  lines: [504, 505]
  has: "round.contributions[_beneficiary][uint256(Party.Translator)] = 0;"
  says: "the user's contributions are cleared before the payment"
  for: [evidence-2]
- id: send
  source: "0xd8f8019c025c2ba6745543d9a3c338de1b98c103"
  file: contracts/0.7.x/Linguo.sol
  line: 514
  has: "_beneficiary.send(reward); // It is the user's responsibility to accept ETH."
  says: "the reward goes out by a send whose result is not checked"
  for: [evidence-2]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73da8c5db86aa21547d55625b695a0351fcd561fd231611fe0527fa8f0802e000000000000000000000000000000000000000000000000000000006000527f00000060000000000000000000000000000000000000000000000000000000006020527f000000a0000000000000000000000000000000000000000000000000000000006040527f000000e0000000000000000000000000000000000000000000000000000000006060527f00000001000000000000000000000000d8f8019c025c2ba6745543d9a3c338de6080527f1b98c1030000000000000000000000000000000000000000000000000000000060a0527f000000010000000000000000000000000000000000000000000000000000000060c0527f000000000000000000000000000000000000000000000000000000000000000060e0527f0000000100000000000000000000000000000000000000000000000000000000610100527f0000002000000000000000000000000000000000000000000000000000000000610120527f00000084339ac67c000000000000000000000000da8c5db86aa21547d55625b6610140527f95a0351fcd561fd2000000000000000000000000000000000000000000000000610160527f0000000000000002000000000000000000000000000000000000000000000000610180527f00000000000000000000000000000000000000000000000000000000000000006101a0527f00000000000000000000000000000000000000000000000000000000000000006101c0527f00000000000000000000000000000000000000000000000000000000000000006101e052600060006101e4600060007382458d1c812d7c930bb3229c9e159cbabd9aa8cb5af161200052611fe05173da8c5db86aa21547d55625b695a0351fcd561fd23103612020526040612000f3"
  is: "0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000006f93d166fa24000"
  at: 11384810
  says: "before the real payout in block 11,384,811, a third party's call pays the user 0.5025 ETH"
  for: [what, evidence-2, justification, action]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73da8c5db86aa21547d55625b695a0351fcd561fd231611fe0527fa8f0802e000000000000000000000000000000000000000000000000000000006000527f00000060000000000000000000000000000000000000000000000000000000006020527f000000a0000000000000000000000000000000000000000000000000000000006040527f000000e0000000000000000000000000000000000000000000000000000000006060527f00000001000000000000000000000000d8f8019c025c2ba6745543d9a3c338de6080527f1b98c1030000000000000000000000000000000000000000000000000000000060a0527f000000010000000000000000000000000000000000000000000000000000000060c0527f000000000000000000000000000000000000000000000000000000000000000060e0527f0000000100000000000000000000000000000000000000000000000000000000610100527f0000002000000000000000000000000000000000000000000000000000000000610120527f00000084339ac67c000000000000000000000000da8c5db86aa21547d55625b6610140527f95a0351fcd561fd2000000000000000000000000000000000000000000000000610160527f0000000000000002000000000000000000000000000000000000000000000000610180527f00000000000000000000000000000000000000000000000000000000000000006101a0527f00000000000000000000000000000000000000000000000000000000000000006101c0527f00000000000000000000000000000000000000000000000000000000000000006101e052600060006101e4600060007382458d1c812d7c930bb3229c9e159cbabd9aa8cb5af161200052611fe05173da8c5db86aa21547d55625b695a0351fcd561fd23103612020526040612000f3"
    "0xda8c5db86aa21547d55625b695a0351fcd561fd2":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  at: 11384810
  says: "the same with code at that account that needs more than 2,300 gas: the call succeeds and nothing arrives"
  for: [what, evidence-2, justification, action]
- id: arbitrator
  call: "0xd8f8019c025c2ba6745543d9a3c338de1b98c103"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd8f8019c025c2ba6745543d9a3c338de1b98c103"]
  is: 0
  says: "the contract holds 0 ETH"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ace5-238a-7116-a7e4-46e449a59d89, Ergo"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptTranslation, reimburseRequester and withdrawFeesAndRewards are public, resolve the task or clear the contribution, then pay the stored party with an unchecked send; the push checks show a coded payee receives nothing."
  claims: "be4edad931400d07ad072c68fe775ba740940bd507b1d44af98c44b4d7a63d49"
related: []
---

## What happens

This Kleros escrow holds the price of a translation and the parties' deposits, and pays them out with send in calls someone else can make. It closes the task or clears the claim whatever happens, so if the payee's account has code that can't take the 2,300-gas stipend, the ETH stays here for good.

## Evidence

- [acceptTranslation](https://etherscan.io/address/0xd8f8019c025c2ba6745543d9a3c338de1b98c103#code) and reimburseRequester are open to anyone: they mark the task resolved and pay the translator or the requester without checking the result.
- [withdrawFeesAndRewards](https://etherscan.io/address/0xd8f8019c025c2ba6745543d9a3c338de1b98c103#code) pays appeal fees back for any beneficiary; in block 11,384,811 a third party's bot sent one, of 0.5025 ETH.

## Reviewer notes

### Mechanism

acceptTranslation (line 334) and reimburseRequester (312) need only a passed period. They set the task to Resolved, send the price and deposits (341, 323) ignoring the result, and set the amounts to 0. withdrawFeesAndRewards (476) is public for any beneficiary: it clears the contributions (490-491, 504-505 or 511) and sends the reward (514). executeRuling pays the parties the same way in the arbitrator's call (567-577). A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. The governor's functions change parameters only; no function sends ETH elsewhere. The contract holds no ETH now and still takes tasks.

### Checks

- eth_getCode at block 26,709,000: 15,089 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0xd8f8019c025c2ba6745543d9a3c338de1b98c103: verified, name Linguo
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block before a real payout, from a stand-in for the sender: the ETH arrives while the payee has no code, and does not once it has code that writes storage.
- Ruled out: a rescue by the governor: its functions set parameters.
- Quiet: the last transaction read is in block 11,429,868.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40, for Kleros's Linguo contracts (the lead's ruling on #209, 21:04: one card per code).
- 2026-12-26: confirmed (#5489): acceptTranslation, reimburseRequester and withdrawFeesAndRewards re-read in the verified source: they pay a stored party by an unchecked send that a caller other than the payee can trigger, and close the task or clear the claim first. INFORMATIONAL under R3: only the payee that takes code loses.
