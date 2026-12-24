---
id: klerosliquid-988b3a53-stipend-locked-payout
format: 2
title: 'KlerosLiquid pays jurors only by a send anyone may trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may run a dispute''s payout and loses nothing if it fails; a coded juror''s fee stays in the court.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  name: "KlerosLiquid"
  project: kleros
  label:
  code: verified
  code_url: https://etherscan.io/address/0x988b3a538b618c7a603e1c11ab82cd16dbe28069#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "config-only"
  admin: "0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4"
value:
  usd: 1259
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay jurors with call, or keep a failed fee claimable, in the next court version; the governor can repay a juror by hand.'
evidence_level: source
checks:
- id: execute
  source: '0x988b3a538b618c7a603e1c11ab82cd16dbe28069'
  file: KlerosLiquid.sol
  line: 1636
  has: 'function execute(uint _disputeID, uint _appeal, uint _iterations) external onlyDuringPeriod(_disputeID, Period.execution) {'
  says: 'any account can run a ruled dispute''s payout'
  for: [what, evidence-1, justification]
- id: push
  source: '0x988b3a538b618c7a603e1c11ab82cd16dbe28069'
  file: KlerosLiquid.sol
  line: 1667
  has: 'vote.account.send(ETHReward); // solium-disable-line security/no-send'
  says: 'the ETH reward is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: governor-path
  source: '0x988b3a538b618c7a603e1c11ab82cd16dbe28069'
  file: KlerosLiquid.sol
  line: 1288
  has: 'function executeGovernorProposal(address _destination, uint _amount, bytes _data) external onlyByGovernor {'
  says: 'the governor can send any amount to any address'
  for: [action, upgradeable, notes]
- id: team
  source: '0x988b3a538b618c7a603e1c11ab82cd16dbe28069'
  file: KlerosLiquid.sol
  line: 360
  has: '*  @author Enrique Piqueras - <enrique@kleros.io>'
  says: 'the verified source names Kleros as its author'
  for: [project]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x732ff064d951996c9fe70d6ba22d8684f37b2e24ec31611fe0527f2d29a47b00000000000000000000000000000000000000000000000000000000610000527f0000069700000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040527f0000000a00000000000000000000000000000000000000000000000000000000610060525f5f6100645f7f000000000000000000000000000000000000000000000000000000000000000073988b3a538b618c7a603e1c11ab82cd16dbe280695af161200052611fe051732ff064d951996c9fe70d6ba22d8684f37b2e24ec3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001cdda4faccd0000'
  says: 'a third party''s execute pays the juror of dispute 1687 its 0.13 ETH'
  for: [evidence-1, evidence-2, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x732ff064d951996c9fe70d6ba22d8684f37b2e24ec31611fe0527f2d29a47b00000000000000000000000000000000000000000000000000000000610000527f0000069700000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040527f0000000a00000000000000000000000000000000000000000000000000000000610060525f5f6100645f7f000000000000000000000000000000000000000000000000000000000000000073988b3a538b618c7a603e1c11ab82cd16dbe280695af161200052611fe051732ff064d951996c9fe70d6ba22d8684f37b2e24ec3103612020526040612000f3'
    '0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, evidence-2, justification, what, action]
- id: governor
  call: '0x988b3a538b618c7a603e1c11ab82cd16dbe28069'
  fn: governor()(address)
  is: '0xe5bcea6f87aaee4a81f64dfdb4d30d400e0e5cf4'
  says: 'the governor is KlerosGovernor 0xe5bcea6f'
  for: [admin, upgradeable, notes]
- id: juror-code
  code: '0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec'
  is: delegation
  says: 'that account has an EIP-7702 delegation at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x988b3a538b618c7a603e1c11ab82cd16dbe28069']
  is: 839989898989900341
  says: 'the contract holds 0.84 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute pays each coherent juror's ETH fee by an unchecked send and advances the round; a failed send leaves the fee unclaimable, and all checks pass at block 26,660,000."
  claims: "7ff2fd9ad211cd58df9ca89658019f8119aa00ee361fa048d64f05abd1efe531"
related: []
---

## What happens

KlerosLiquid is the Kleros court. Once a dispute is ruled, anyone may run its payout, which sends each coherent juror its share of the fees with send. If the juror's account has code that can't take the 2,300-gas stipend, the vote is settled without the ETH and the juror can't claim it later.

## Evidence

- [execute](https://etherscan.io/address/0x988b3a538b618c7a603e1c11ab82cd16dbe28069#code) is open to anyone; it pays each coherent juror with an unchecked send and counts the vote as settled either way.
- [The court](https://etherscan.io/address/0x988b3a538b618c7a603e1c11ab82cd16dbe28069#code) holds 0.84 ETH. Dispute 1687 was waiting for its payout: 0.13 ETH for 0x2ff064d9, who cast all five votes.

## Reviewer notes

### Mechanism

execute(disputeID, appeal, iterations) (line 1636) is open to any account while the dispute is in its execution period. In its second pass over a round's votes it transfers the PNK reward and sends the ETH reward to vote.account (line 1667); the source says the send is unchecked to avoid blocking. repartitionsInEachRound is then raised, so a vote is never paid twice, and no function lets a juror claim a failed fee. PNK is not affected. A juror can run execute itself, but another account can run it first.

The governor's path: executeGovernorProposal (line 1288), only the governor 0xe5bcea6f (KlerosGovernor), can send any amount to any address. Nothing obliges it, so it does not take the contract out (the lead on #4338, 2026-12-22). The governor can also change settings and the governor, not this code.

At the block: 1,689 disputes; in dispute 1687 (period 4, execution) all five votes are 0x2ff064d9's (an EIP-7702 delegation) and nothing has been paid; balance 0.84 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the juror's own claim after a failed send: none in the code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; at 26,699,774, 1 has an EIP-7702 delegation: 0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec.
