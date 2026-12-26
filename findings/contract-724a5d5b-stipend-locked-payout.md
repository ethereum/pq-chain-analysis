---
id: contract-724a5d5b-stipend-locked-payout
format: 2
title: 'A splitter pays a refused member''s share to another member'
status: confirmed
severity: INFORMATIONAL
justification: 'Any member can trigger the split; a coded member''s send fails, and the same call pays its share to another member.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 450
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Split what is held before a member''s account takes code that refuses 2,300 gas; a refused share goes to another member.'
evidence_level: bytecode
checks:
- id: fn-6961e1dc
  bytecode: '0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6'
  has: '0x636961e1dc'
  says: 'the split function divvyUp()'
  for: [what, evidence-1, justification]
- id: fn-b7ed697f
  bytecode: '0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6'
  has: '0x63b7ed697f'
  says: 'the function that adds a member'
  for: [notes]
- id: push-plain
  call: '0x06877466e86c0f4af006da9254416b4ab2e94e95'
  data: '0x00000000'
  from: '0x06877466e86c0f4af006da9254416b4ab2e94e95'
  override:
    '0x06877466e86c0f4af006da9254416b4ab2e94e95':
      code: '0x36600557005b7353f3f8cf2cf937e1d955cafdd3d0c4266c83825831611fe0527f6961e1dc00000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073724a5d5bbefae99e5f4c4b78d6844db91f2108f65af161200052611fe0517353f3f8cf2cf937e1d955cafdd3d0c4266c8382583103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016357dbf99c8e15'
  says: 'a member''s divvyUp pays another member 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x06877466e86c0f4af006da9254416b4ab2e94e95'
  data: '0x00000000'
  from: '0x06877466e86c0f4af006da9254416b4ab2e94e95'
  override:
    '0x06877466e86c0f4af006da9254416b4ab2e94e95':
      code: '0x36600557005b7353f3f8cf2cf937e1d955cafdd3d0c4266c83825831611fe0527f6961e1dc00000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073724a5d5bbefae99e5f4c4b78d6844db91f2108f65af161200052611fe0517353f3f8cf2cf937e1d955cafdd3d0c4266c8382583103612020526040612000f3'
    '0x53f3f8cf2cf937e1d955cafdd3d0c4266c838258':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: swept
  call: '0x06877466e86c0f4af006da9254416b4ab2e94e95'
  data: '0x00000000'
  from: '0x06877466e86c0f4af006da9254416b4ab2e94e95'
  override:
    '0x06877466e86c0f4af006da9254416b4ab2e94e95':
      code: '0x36600557005b7f6961e1dc000000000000000000000000000000000000000000000000000000006101005260006000610004610100600073724a5d5bbefae99e5f4c4b78d6844db91f2108f65af16120005273724a5d5bbefae99e5f4c4b78d6844db91f2108f631612020527353f3f8cf2cf937e1d955cafdd3d0c4266c8382583161204052610060612000f3'
    '0x53f3f8cf2cf937e1d955cafdd3d0c4266c838258':
      code: '0x60005460005560006000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'with that member coded, the split still empties the contract and nothing reaches that member: its share left in the same call'
  for: [what, justification, action, evidence-1, notes]
- id: count
  storage: '0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 'three members are stored'
  for: [what, evidence-2, notes]
- id: payee-code
  code: '0x53f3f8cf2cf937e1d955cafdd3d0c4266c838258'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6']
  is: 300060657088571968
  says: 'the contract holds 0.3001 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a631-5b89-72d1-9867-e512c78ced02, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swept and push-coded: with a member coded the split empties the contract and pays it nothing; the runtime code sends the rest to a member picked by keccak(timestamp) mod count"
  claims: "97f9fc4531dfc5a04a5671d7548e62a9e2235452c942542f0537c3260b553198"
related: []
---

## What happens

This contract splits its ETH equally among three stored members when one of them asks for it, with send. If a member's account has code that can't take the 2,300-gas stipend, its send fails without stopping the split, and the same call pays what is left, its share included, to another member.

## Evidence

- [divvyUp](https://etherscan.io/address/0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6#code) is open to every member; it pays each stored member with a send whose failure doesn't stop the call, then sends the rest on.
- [The contract](https://etherscan.io/address/0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6#code) holds 0.3001 ETH, which a member can split now: 0.1000 ETH for each of the three.

## Reviewer notes

### Mechanism

divvyUp() (0x6961e1dc), only for members, divides the balance by the member count and pays each stored member with a CALL that carries the 2,300-gas stipend, ignoring the result. If anything is left, it sends the whole rest, with the stipend again, to the member at index keccak(block timestamp) mod the count. A refused share thus goes to another member, unless that index picks the refusing one, when it stays. Members are added by the creator, 0x06877466, with 0xb7ed697f; the decompiled code shows no function that removes or replaces one.

At the block: balance 0.3001 ETH, 3 members. The last split was in block 5,043,908 (February 2018); the balance arrived in block 5,339,695. The simulated payee is 0x53f3f8cf (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a later claim of the skipped share: none in the decompiled code.
- Read from the runtime code: the final send of the rest, and its index from the block's timestamp. Run at the block with the second member coded, the split empties the contract and that member gets nothing.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5021: re-rated funds-loss on the #4578 ruling: the same call pays a refused share to another member (the split ends with nothing held); confirmed by a second reader.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
