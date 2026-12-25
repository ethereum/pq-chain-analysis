---
id: contagion-ebbe139a-stipend-locked-payout
format: 2
title: 'Contagion pays its participants only by a send its owner makes'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner pays the participants, by unchecked send; a coded one is passed over and its share stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xebbe139afc4f0706cc928311b6748701b6549a31"
  name: "Contagion"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xebbe139afc4f0706cc928311b6748701b6549a31#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 577
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a participant''s account free of code that can''t take 2,300 gas; no function lets it claim a share it missed.'
evidence_level: source
checks:
- id: record
  source: '0xebbe139afc4f0706cc928311b6748701b6549a31'
  file: Contagion.sol
  line: 46
  has: 'Tx[txcounter].txuser=msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xebbe139afc4f0706cc928311b6748701b6549a31'
  file: Contagion.sol
  line: 52
  has: 'Tx[counter].txuser.send((Tx[counter].txvalue/1000)*33);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x96a5e38d1145c4a1391456655f88f7b40d01e305'
  data: '0x00000000'
  from: '0x96a5e38d1145c4a1391456655f88f7b40d01e305'
  override:
    '0x96a5e38d1145c4a1391456655f88f7b40d01e305':
      code: '0x3415600657005b738f615f0074b2c61111d318c1cc8cfcc9c676013431611fe0527f93a8333e00000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073ebbe139afc4f0706cc928311b6748701b6549a315af161200052611fe051738f615f0074b2c61111d318c1cc8cfcc9c67601343103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000003fa1cb6861200'
  says: 'the owner''s Count pays a stored participant 0.0011 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x96a5e38d1145c4a1391456655f88f7b40d01e305'
  data: '0x00000000'
  from: '0x96a5e38d1145c4a1391456655f88f7b40d01e305'
  override:
    '0x96a5e38d1145c4a1391456655f88f7b40d01e305':
      code: '0x3415600657005b738f615f0074b2c61111d318c1cc8cfcc9c676013431611fe0527f93a8333e00000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073ebbe139afc4f0706cc928311b6748701b6549a315af161200052611fe051738f615f0074b2c61111d318c1cc8cfcc9c67601343103612020526040612000f3'
    '0x8f615f0074b2c61111d318c1cc8cfcc9c6760134':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0xebbe139afc4f0706cc928311b6748701b6549a31'
  slot: '0x2'
  is: '0x00000000000000000000000096a5e38d1145c4a1391456655f88f7b40d01e305'
  says: 'the owner is 0x96a5e38d'
  for: [justification, evidence-1, notes]
- id: counter
  call: '0xebbe139afc4f0706cc928311b6748701b6549a31'
  fn: counter()(uint256)
  is: 19
  says: 'Count would pay payments 19 to 1'
  for: [evidence-2, notes]
- id: last
  call: '0xebbe139afc4f0706cc928311b6748701b6549a31'
  fn: Tx(uint256)(address,uint256)
  args: [19]
  is: ['0x8f615f0074b2c61111d318c1cc8cfcc9c6760134', 10000000000000000]
  says: 'payment 19 is 0x8f615f00''s 0.01 ETH'
  for: [evidence-2, notes]
- id: payer-code
  code: '0x8f615f0074b2c61111d318c1cc8cfcc9c6760134'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xebbe139afc4f0706cc928311b6748701b6549a31']
  is: 384505855672100000
  says: 'the contract holds 0.3845 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Count is owner-only and pays each stored participant 3.3% by unchecked send; push pays 0.0011 ETH and a coded payee gets nothing; counter 19, 19 payments pending, 0.3845 ETH held."
  claims: "a8f4f9c3bfc8d1630d4c2e4148b1c2459d14b31d315018bc43ef67d1a4aa03c8"
related: []
---

## What happens

Contagion takes payments of 0.01 ETH or more and pays each earlier participant 3.3% of its payment when its owner runs Count, with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over, and its share stays in the contract.

## Evidence

- [Count](https://etherscan.io/address/0xebbe139afc4f0706cc928311b6748701b6549a31#code) is for the owner alone; it pays every stored participant with an unchecked send and moves on either way.
- [The contract](https://etherscan.io/address/0xebbe139afc4f0706cc928311b6748701b6549a31#code) holds 0.3845 ETH, and Count would pay 19 stored payments now; one of them is 0x8f615f00's 0.01 ETH.

## Reviewer notes

### Mechanism

The fallback stores msg.sender and the amount (line 46), sends the owner a fifth, and sets counter to the new payment's index. Count, only for the owner, walks from there down and sends each participant 3.3% of its payment (line 52) without checking the result. The first payment, index 0, is never paid.

At the block: counter 19, so the owner 0x96a5e38d can pay now; payment 19 is 0x8f615f00's (no code); balance 0.3845 ETH. Paying in is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the participant can make: none.
- Ruled out: an owner rescue: no function withdraws the ETH.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
