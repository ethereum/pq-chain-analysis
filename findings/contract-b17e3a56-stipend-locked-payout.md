---
id: contract-b17e3a56-stipend-locked-payout
format: 2
title: 'One payee''s code locks the whole team''s share of an NFT sale'
status: confirmed
severity: INFORMATIONAL
justification: 'The owner pays all fixed shares in one call by transfer; one coded payee makes it revert, so nobody is paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xb17e3a56f8a46168ac263a8ddfc1197f72e39159"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb17e3a56f8a46168ac263a8ddfc1197f72e39159#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x969ad86db014f2a4d5f0334b962ce1d9e73bcbcf"
value:
  usd: 180
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before a payee''s account takes code that refuses 2,300 gas; the code shows no way to change a payee.'
evidence_level: bytecode
checks:
- id: fn-853828b6
  bytecode: '0xb17e3a56f8a46168ac263a8ddfc1197f72e39159'
  has: '0x63853828b6'
  says: 'the owner''s withdrawAll()'
  for: [what, evidence-1, justification]
- id: real
  tx: '0xf9c437aab59652e38a1046fb657713b222e1c73440dab5ddad88c00f6a65216a'
  to: '0xb17e3a56f8a46168ac263a8ddfc1197f72e39159'
  ok: true
  says: 'the real payout, in block 13,673,911'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x969ad86db014f2a4d5f0334b962ce1d9e73bcbcf'
  data: '0x00000000'
  from: '0x969ad86db014f2a4d5f0334b962ce1d9e73bcbcf'
  at: 13673910
  override:
    '0x969ad86db014f2a4d5f0334b962ce1d9e73bcbcf':
      code: '0x36600557005b737a6f021058e93d485734f263c2567883249f6ddd31611fe0527f853828b600000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073b17e3a56f8a46168ac263a8ddfc1197f72e391595af161200052611fe051737a6f021058e93d485734f263c2567883249f6ddd3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000e27c49886e60000'
  says: 'the owner''s withdrawAll pays a stored payee 1.02 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x969ad86db014f2a4d5f0334b962ce1d9e73bcbcf'
  data: '0x00000000'
  from: '0x969ad86db014f2a4d5f0334b962ce1d9e73bcbcf'
  at: 13673910
  override:
    '0x969ad86db014f2a4d5f0334b962ce1d9e73bcbcf':
      code: '0x36600557005b737a6f021058e93d485734f263c2567883249f6ddd31611fe0527f853828b600000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073b17e3a56f8a46168ac263a8ddfc1197f72e391595af161200052611fe051737a6f021058e93d485734f263c2567883249f6ddd3103612020526040612000f3'
    '0x7a6f021058e93d485734f263c2567883249f6ddd':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payees
  storage: '0xb17e3a56f8a46168ac263a8ddfc1197f72e39159'
  slot: '0x11'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: 'four payees are stored'
  for: [what, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xb17e3a56f8a46168ac263a8ddfc1197f72e39159']
  is: 120000000000000000
  says: 'the contract holds 0.12 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: push-coded at the state before the real payout reverts withdrawAll; the runtime code has two stipend transfers in it and no other value-sending path"
  claims: "e6db3e500ebe73b30584522ac280b549a0f9491356d94773db3e9395c26b48db"
related: []
---

## What happens

This NFT collection shares its sale proceeds among four stored payees and its owner, in one call only the owner can make, each with transfer. If one payee's account has code that can't take the 2,300-gas stipend, the call reverts, and neither the other payees nor the owner get anything.

## Evidence

- [withdrawAll](https://etherscan.io/address/0xb17e3a56f8a46168ac263a8ddfc1197f72e39159#code) is for the owner alone; it pays the stored payees with transfer in one loop, so one refusal reverts it.
- [The contract](https://etherscan.io/address/0xb17e3a56f8a46168ac263a8ddfc1197f72e39159#code) holds 0.12 ETH. The only withdrawal so far, in block 13,673,911, paid 4.7 ETH to five accounts.

## Reviewer notes

### Mechanism

withdrawAll() (0x853828b6), onlyOwner, walks four stored payees and pays each its share in thousandths of the balance, then the rest to the owner, each with a CALL that carries the 2,300-gas stipend; a failure reverts it. The decompiled code has no other function that sends ETH and none that changes a payee.

At the block: balance 0.12 ETH, 4 payees. The replayed withdrawal was in block 13,673,911 (November 2021). Who the payees are is not established.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 13,673,911), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by a payee: none.
- Ruled out: a setter for the payees: none in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5021: confirmed by a second reader: the payout path, its sender and what a refusal leaves read again; every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 4 accounts are owed or hold value; no refused account is established at 26,699,774.
