---
id: simpledice-84f026a0-stipend-locked-payout
format: 2
title: 'SimpleDice pays winners only by sends that anyone can trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may end a round and loses nothing if a send fails; a coded winner''s prize becomes the team''s fund.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x84f026a0b2826b4d0b0c146c95c6762058691933"
  name: "SimpleDice"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x84f026a0b2826b4d0b0c146c95c6762058691933#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2348
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed prize owed, in a new contract; until then bet only from an account that takes 2,300 gas.'
evidence_level: source
checks:
- id: send
  source: '0x84f026a0b2826b4d0b0c146c95c6762058691933'
  file: SimpleDice.sol
  line: 293
  has: 'bool success = _buyer.send(_winAmount);'
  says: 'a winner is paid by a send; a failure is only logged'
  for: [what, evidence-1, justification, action]
- id: store
  source: '0x84f026a0b2826b4d0b0c146c95c6762058691933'
  file: SimpleDice.sol
  line: 355
  has: 'Bet memory _bet = Bet(_sender, _betAmount);'
  says: 'the bettor is stored'
  for: [what, evidence-1]
- id: fund
  source: '0x84f026a0b2826b4d0b0c146c95c6762058691933'
  file: SimpleDice.sol
  line: 284
  has: 'fund = address(this).balance - rounds[curRoundId].betSum[_winTeam] - rounds[curRoundId].betSum[!_winTeam];'
  says: 'what is not in the current round becomes the team''s fund'
  for: [evidence-2, notes]
- id: real
  tx: '0x24e705180f9fbe8fd219a683238b1104b2deb7d582d3d77f6e8f065a4db89430'
  to: '0x84f026a0b2826b4d0b0c146c95c6762058691933'
  ok: true
  says: 'the real payout, in block 7,513,400'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x16d29b636fa9d6471e58ddd504f6ebaf7b58b729'
  data: '0x00000000'
  from: '0x16d29b636fa9d6471e58ddd504f6ebaf7b58b729'
  at: 7513399
  override:
    '0x16d29b636fa9d6471e58ddd504f6ebaf7b58b729':
      code: '0x73e0d1644fa757978a1b0287ba23a3a0f2a8af336231611fe0527f749aa2d900000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007384f026a0b2826b4d0b0c146c95c67620586919335af161200052611fe05173e0d1644fa757978a1b0287ba23a3a0f2a8af33623103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000033e44e967409940'
  says: 'a third party''s endRound pays the stored winner 0.2337 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x16d29b636fa9d6471e58ddd504f6ebaf7b58b729'
  data: '0x00000000'
  from: '0x16d29b636fa9d6471e58ddd504f6ebaf7b58b729'
  at: 7513399
  override:
    '0x16d29b636fa9d6471e58ddd504f6ebaf7b58b729':
      code: '0x73e0d1644fa757978a1b0287ba23a3a0f2a8af336231611fe0527f749aa2d900000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007384f026a0b2826b4d0b0c146c95c67620586919335af161200052611fe05173e0d1644fa757978a1b0287ba23a3a0f2a8af33623103612020526040612000f3'
    '0xe0d1644fa757978a1b0287ba23a3a0f2a8af3362':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: open
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7384f026a0b2826b4d0b0c146c95c676205869193331611fe0527f523afb0d00000000000000000000000000000000000000000000000000000000610000527f0000000100000000000000000000000000000000000000000000000000000000610020525f5f6100245f7f000000000000000000000000000000000000000000000000016345785d8a00007384f026a0b2826b4d0b0c146c95c67620586919335af161200052611fe0517384f026a0b2826b4d0b0c146c95c67620586919333103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000015fca2a55a8c000'
  says: 'a 0.1 ETH bet by a third party is accepted at the block'
  for: [evidence-2, notes]
- id: round
  call: '0x84f026a0b2826b4d0b0c146c95c6762058691933'
  fn: curRoundId()(uint256)
  is: 169
  says: 'round 169 is current'
  for: [evidence-2, notes]
- id: team
  call: '0x84f026a0b2826b4d0b0c146c95c6762058691933'
  fn: fund()(uint256)
  is: 1565680001208400000
  says: 'the team''s fund is 1.5657 ETH'
  for: [evidence-2, whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x84f026a0b2826b4d0b0c146c95c6762058691933']
  is: 1565680001288200000
  says: 'the contract holds 1.5657 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: endRound is open; payment sends each winner with only a logged failure (SimpleDice.sol:293); runs: paid without code, nothing with code; a new bet is accepted at the block"
  claims: "4d40fceed5134c60430fb3a9ef3c44167283fcdf2eecbf15c4c6a76d05cbef00"
related: []
---

## What happens

SimpleDice is a 2019 game of two sides. When a round ends, anyone can call endRound, which pays every winner with send. A winner whose account has code that can't take the 2,300-gas stipend gets nothing: the failure is only logged and the prize later counts as the team's fund.

## Evidence

- [payment](https://etherscan.io/address/0x84f026a0b2826b4d0b0c146c95c6762058691933#code) sends a stored winner its prize inside endRound, which has no caller check, and goes on when the send fails.
- [The contract](https://etherscan.io/address/0x84f026a0b2826b4d0b0c146c95c6762058691933#code) holds 1.5657 ETH, all the team's fund, and round 169 has no bets. A new bet is still accepted, so prizes can come due again.

## Reviewer notes

### Mechanism

bet(bool) stores the bettor and its amount in the current round. After the round's key block anyone can call endRound(), which picks the winning side and pays its bets in order through payment(): _buyer.send(_winAmount), result only logged. cashoutFrom advances either way, so the prize is never tried again; finalize() of a later round counts everything outside that round as the team's fund, which devTeamWithdraw pays to the team.

What brings the next payout: bets on both sides of round 169 and its end; anyone can place them.

At the block: round 169, no open bets, fund 1.5657 ETH, which is the whole balance. The last round ended in block 7,513,400 (April 2019).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout, with a stand-in for its sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a winner's own claim: a winner can call endRound itself, but anyone may call it first, and there is no claim after a failure.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed; endRound is open to anyone and a failed send is only logged; bets are open.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
