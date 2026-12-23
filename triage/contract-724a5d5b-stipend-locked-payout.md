---
id: contract-724a5d5b-stipend-locked-payout
format: 2
title: 'A splitter skips a member whose code refuses its share'
status: candidate
severity: INFORMATIONAL
justification: 'Any member can trigger the split; a coded member''s send fails unnoticed, and the next split shares its part out.'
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
impact: funds-locked
action: 'Pay out what is held before a member''s account takes code that refuses 2,300 gas; no function pays a skipped share later.'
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
reviews: []
related: []
---

## What happens

This contract splits its ETH equally among three stored members when one of them asks for it, with send. If a member's account has code that can't take the 2,300-gas stipend, its send fails without stopping the split. Its share stays, and the next split divides it among all three.

## Evidence

- [divvyUp](https://etherscan.io/address/0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6#code) is open to every member; it pays each stored member with a send whose failure doesn't stop the call.
- [The contract](https://etherscan.io/address/0x724a5d5bbefae99e5f4c4b78d6844db91f2108f6#code) holds 0.3001 ETH, which a member can split now: 0.1000 ETH for each of the three.

## Reviewer notes

### Mechanism

divvyUp() (0x6961e1dc), only for members, divides the balance by the member count and pays each stored member with a CALL that carries the 2,300-gas stipend. A failed payment is skipped and nothing records it. Members are added by the creator, 0x06877466, with 0xb7ed697f; the decompiled code shows no function that removes or replaces one.

At the block: balance 0.3001 ETH, 3 members. The last split was in block 5,043,908 (February 2018); the balance arrived in block 5,339,695. The simulated payee is 0x53f3f8cf (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a later claim of the skipped share: none in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
