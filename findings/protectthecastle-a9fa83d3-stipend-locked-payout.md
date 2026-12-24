---
id: protectthecastle-a9fa83d3-stipend-locked-payout
format: 2
title: 'ProtectTheCastle pays its last players by sends a later player triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The next payment ends the round and pays the last three by unchecked send; a coded one''s share stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb"
  name: "ProtectTheCastle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 21
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb'
  file: ProtectTheCastle.sol
  line: 93
  has: 'citizensAddresses.push(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb'
  file: ProtectTheCastle.sol
  lines: [82, 84]
  has: 'citizensAddresses[citizensAddresses.length - 1].send(piggyBank * 55 / 100);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: citizens
  call: '0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb'
  fn: totalCitizens()(uint32)
  is: 15
  says: '15 citizens have joined, so the pot is split three ways'
  for: [what, notes]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b738a30c5a45650801bd570c6322b947f1d12e3f2d031611fe0527f7e32a59200000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000002386f26fc1000073a9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb5af161200052611fe051738a30c5a45650801bd570c6322b947f1d12e3f2d03103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  says: 'a third party''s 0.01 ETH payment sends the last player 0.01 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b738a30c5a45650801bd570c6322b947f1d12e3f2d031611fe0527f7e32a59200000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000002386f26fc1000073a9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb5af161200052611fe051738a30c5a45650801bd570c6322b947f1d12e3f2d03103612020526040612000f3'
    '0x8a30c5a45650801bd570c6322b947f1d12e3f2d0':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: pot
  call: '0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb'
  fn: piggyBank()(uint256)
  is: 10000000000000000
  says: 'the open pot is 0.01 ETH'
  for: [evidence-2, whose, notes]
- id: last
  call: '0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb'
  fn: lastReparation()(uint256)
  is: 1489952003
  says: 'the last payment was on 19 March 2017'
  for: [notes]
- id: payee-code
  code: '0x8a30c5a45650801bd570c6322b947f1d12e3f2d0'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb']
  is: 14100000000000000
  says: 'the contract holds 0.0141 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29d7f-8f16-773c-95ea-6350136da2ff, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: repairTheCastle pays the last three 0.01 ETH by unchecked send after six hours; 15 citizens and a 0.01 ETH pot at the block."
  claims: "05b4b6b1c152f8da3fd1ec2160279fa57a4b96db2714635d9742c88dba079b84"
related: []
---

## What happens

In ProtectTheCastle a round ends when nobody has paid for six hours, and the last three players share the pot. The next player's payment sends it to them with send. If a player's account has code that can't take the 2,300-gas stipend, its share isn't paid and stays in the contract.

## Evidence

- [repairTheCastle](https://etherscan.io/address/0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb#code) runs in the next player's payment and pays the last three stored players with unchecked sends.
- [The contract](https://etherscan.io/address/0xa9fa83d31ff1cfd14b7f9d17f02e48dcfd9cb0cb#code) holds 0.0141 ETH. A round has ended unpaid: the next payment sends its 0.01 ETH pot to 0x8a30c5a4, which holds the last three places.

## Reviewer notes

### Mechanism

repairTheCastle stores msg.sender in citizensAddresses (line 93). When the last payment is more than six hours old it first sends piggyBank to the last players of the round (line 75), sets it to 0 and opens a new round with the caller. None of the sends is checked, so a refused share is no longer owed. The same function also pays earlier players back from new money, by unchecked send, as in a queue.

At the block: balance 0.0141 ETH, 15 places taken so far, the last three by 0x8a30c5a4, piggyBank 0.01 ETH, last payment in March 2017. The simulated payee is 0x8a30c5a4 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only a player can make: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: push check pointed at the three-way split (lines 82-84); totalCitizens check added; confirmed by a second reader: every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
