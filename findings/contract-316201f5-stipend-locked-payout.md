---
id: contract-316201f5-stipend-locked-payout
format: 2
title: 'FountainOfWealth pays investors only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Later entries pay earlier investors by unchecked send; a coded one is passed over and its payout stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x316201f586706aaa2795bc2a3f0bad2379c363e4"
  name: FountainOfWealth
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x316201f586706aaa2795bc2a3f0bad2379c363e4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdfef27be32f8ed8b7b483191306f3c3649e8e5e3"
value:
  usd: 1286
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a listed investor''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0x316201f586706aaa2795bc2a3f0bad2379c363e4'
  fn: enter()
  says: 'the code has enter(), the function that stores and pays'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7306046ea78a22369223573f2ddbd692351d062b9131611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000004e1003b28d928000073316201f586706aaa2795bc2a3f0bad2379c363e45af161200052611fe0517306046ea78a22369223573f2ddbd692351d062b913103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000001158e460913d00000'
  says: 'a third party''s 90 ETH entry pays the sixth investor 20 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x7306046ea78a22369223573f2ddbd692351d062b9131611fe0527fe97dcb6200000000000000000000000000000000000000000000000000000000610000525f5f6100045f7f000000000000000000000000000000000000000000000004e1003b28d928000073316201f586706aaa2795bc2a3f0bad2379c363e45af161200052611fe0517306046ea78a22369223573f2ddbd692351d062b913103612020526040612000f3'
    '0x06046ea78a22369223573f2ddbd692351d062b91':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: sixth
  call: '0x316201f586706aaa2795bc2a3f0bad2379c363e4'
  fn: investors(uint256)(address,uint256)
  args: [5]
  is: ['0x06046ea78a22369223573f2ddbd692351d062b91', 50000000000000000000]
  says: 'the sixth investor put in 50 ETH'
  for: [evidence-2, notes]
- id: players
  call: '0x316201f586706aaa2795bc2a3f0bad2379c363e4'
  fn: totalplayers()(uint256)
  is: 12
  says: '12 entries have been made'
  for: [evidence-2, notes]
- id: payee-code
  code: '0x06046ea78a22369223573f2ddbd692351d062b91'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x316201f586706aaa2795bc2a3f0bad2379c363e4']
  is: 857900000000000001
  says: 'the contract holds 0.8579 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: enter() pays earlier investors by unchecked send in the later entrant's transaction, lowering the pot either way; checks pass at block 26,660,000."
  claims: "a2d42fc98a1af3ff2c75f43133596331c001687d06ba5456bc3ca245868fdb49"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "b20b80542280186da401c3caed3b178f8a46bc7b046d066e6c8d8412370616ff"
related: []
---

## What happens

FountainOfWealth keeps a list of investors, and each new entry sends earlier ones 40% or 70% of what they put in, starting from the top of the list. An investor whose account has code that can't take the 2,300-gas stipend is passed over and its share stays in the contract.

## Evidence

- [enter](https://etherscan.io/address/0x316201f586706aaa2795bc2a3f0bad2379c363e4#code) adds the entrant to the list and pays earlier investors with an unchecked send in the later entrant's transaction, lowering the pot either way.
- [The contract](https://etherscan.io/address/0x316201f586706aaa2795bc2a3f0bad2379c363e4#code) holds 0.8579 ETH for 12 entries. The sixth one, 50 ETH, is due 20 ETH once large enough entries come in.

## Reviewer notes

### Mechanism

Etherscan's verified source: enter() (also the fallback) takes 0.1 ETH or more, stores msg.sender (line 37), sends the owner a fee that has grown with every entry, and then walks the list from the first investor while the pot covers the next share, paying each by send (line 47). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, and the payout stays in the contract.

At the block: 12 entries; four of the first five are the owner's own, the second is a contract that takes the stipend; the sixth is 0x06046ea7 (no code) with 50 ETH. Its share is 20 ETH, and a 90 ETH entry pays it; smaller entries stop before it. Entry is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: the participant's own path: there is no withdraw or refund; it can only enter again with new money.
- Ruled out: an owner rescue: the owner can only take collected fees and change the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
