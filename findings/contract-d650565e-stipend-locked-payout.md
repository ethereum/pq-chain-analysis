---
id: contract-d650565e-stipend-locked-payout
format: 2
title: 'Dice game pays bettors only by a send its settler makes'
status: confirmed
severity: INFORMATIONAL
justification: 'A coded bettor''s win or refund fails and stays with the house; the owner needn''t pay it by hand.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd650565ee286f84c2cfe6369491e84abaf67a0b4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd650565ee286f84c2cfe6369491e84abaf67a0b4#code
  proxy_of:
  copies: 2
  family: '0xd7428e0ebdbf547ad21ac034f12c28eb12ffbf7621e5a6b5a50bbc2a0ea70aaa'
  upgradeable: "no"
  admin: "0x9ad8b0ca6459b44eae0f5b8bd2e1fb1b9ccd0381"
value:
  usd: 996
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed payout owed; until then the owner can withdraw the ETH and repay a bettor by hand.'
evidence_level: bytecode
checks:
- id: fn-32b19c65
  bytecode: '0xd650565ee286f84c2cfe6369491e84abaf67a0b4'
  has: '0x6332b19c65'
  says: 'the settler''s function settleBet(string)'
  for: [what, evidence-1, justification]
- id: fn-4ae701fe
  bytecode: '0xd650565ee286f84c2cfe6369491e84abaf67a0b4'
  has: '0x634ae701fe'
  says: 'the betting function 0x4ae701fe'
  for: [what, evidence-2]
- id: fn-withdrawfunds
  selector: '0xd650565ee286f84c2cfe6369491e84abaf67a0b4'
  fn: withdrawFunds(address,uint256)
  says: 'the owner''s withdrawFunds(address,uint256)'
  for: [evidence-2, notes]
- id: real
  tx: '0xcff5a7180f91acf80005fcfaf2679129500fc872e0ea0b7807832aef83de1c70'
  to: '0xd650565ee286f84c2cfe6369491e84abaf67a0b4'
  ok: true
  says: 'the real payout, in block 8,676,709'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x9ad8b0ca6459b44eae0f5b8bd2e1fb1b9ccd0381'
  data: '0x00000000'
  from: '0x9ad8b0ca6459b44eae0f5b8bd2e1fb1b9ccd0381'
  at: 8676708
  override:
    '0x9ad8b0ca6459b44eae0f5b8bd2e1fb1b9ccd0381':
      code: '0x3415600657005b734a7e1b7c9dff6c257a2bc3d93a5fbec5ce7457cf31611fe0527f32b19c6500000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f0000000971776572747939383700000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f000000000000000000000000000000000000000000000000000000000000000073d650565ee286f84c2cfe6369491e84abaf67a0b45af161200052611fe051734a7e1b7c9dff6c257a2bc3d93a5fbec5ce7457cf3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000004657febe8d8000'
  says: 'the settler''s settleBet pays the stored bettor 0.0198 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x9ad8b0ca6459b44eae0f5b8bd2e1fb1b9ccd0381'
  data: '0x00000000'
  from: '0x9ad8b0ca6459b44eae0f5b8bd2e1fb1b9ccd0381'
  at: 8676708
  override:
    '0x9ad8b0ca6459b44eae0f5b8bd2e1fb1b9ccd0381':
      code: '0x3415600657005b734a7e1b7c9dff6c257a2bc3d93a5fbec5ce7457cf31611fe0527f32b19c6500000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f0000000971776572747939383700000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f000000000000000000000000000000000000000000000000000000000000000073d650565ee286f84c2cfe6369491e84abaf67a0b45af161200052611fe051734a7e1b7c9dff6c257a2bc3d93a5fbec5ce7457cf3103612020526040612000f3'
    '0x4a7e1b7c9dff6c257a2bc3d93a5fbec5ce7457cf':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0xd650565ee286f84c2cfe6369491e84abaf67a0b4'
  slot: '0x0'
  is: '0x0000000000000000000000009ad8b0ca6459b44eae0f5b8bd2e1fb1b9ccd0381'
  says: 'the owner is 0x9ad8b0ca'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xd650565ee286f84c2cfe6369491e84abaf67a0b4']
  is: 664070000000000000
  says: 'the contract holds 0.6641 ETH'
  for: [evidence-2, whose, notes]
- id: other-copies
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73d650565ee286f84c2cfe6369491e84abaf67a0b43f73f82b842bd96282ed2c50a2e64c8de1a9d68628253f146000510160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: '1 other address has this contract''s code hash'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: settleBet is settler-only and pays the stored bettor by unchecked send; push pays 0.0198 ETH and coded bettor gets nothing; owner can withdrawFunds; 0.6641 ETH held."
  claims: "2bbd08b13ea44cae8017d666d1e8be755b82b3e5db12123eb347dbbf04c9b436"
- who: "skylenet:T-01a2a427-2964-70a4-8519-9cecd82057bf, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies 2 and 0xf82b842b have the parent's code hash at block 26,660,000 (other-copies); settleBet and the stipend send still pass."
  claims: "b0bd572fbb617498d9622af291fbfb6d540e1dd3b590e0ed61afc0e67db37a61"
related: []
---

## What happens

This dice game stores each bettor, and only its settler can reveal the seed and pay a win, with send. If the bettor's account has code that can't take the 2,300-gas stipend, the bet is marked as settled, the win stays with the house, and the bettor can't claim it.

## Evidence

- [settleBet](https://etherscan.io/address/0xd650565ee286f84c2cfe6369491e84abaf67a0b4#code) is for the settler alone; it pays the stored bettor, ignores a failure and marks the bet as settled.
- [The contract](https://etherscan.io/address/0xd650565ee286f84c2cfe6369491e84abaf67a0b4#code) holds 0.6641 ETH, and any account can place a bet. The owner, 0x9ad8b0ca, can send free ETH to any address.

## Reviewer notes

### Mechanism

0x4ae701fe (placeBet) stores msg.sender, the stake and the seed's hash. settleBet(string), only for the settler, looks the bet up by the hash of the seed, and pays a win with a CALL that carries the 2,300-gas stipend, whose result it does not check; it then lowers the locked amount and marks the bet as settled.

The owner's path: withdrawFunds(address,uint256), only the owner 0x9ad8b0ca (also the settler), for ETH not locked in bets. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.6641 ETH, almost all of it the house's. The last settled win was in block 8,676,709 (October 2019). Dormant until someone bets and the settler answers.

### Checks

- Header facts: this address alone, at block 26,660,000. One other address runs this code (`other-copies`).
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 8,676,709), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a refund the bettor can call: none in the code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-23: #4478: `copies` is 2: 0xf82b842b runs the same code, and the family has a list.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
