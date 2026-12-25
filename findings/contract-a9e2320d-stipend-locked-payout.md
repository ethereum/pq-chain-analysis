---
id: contract-a9e2320d-stipend-locked-payout
format: 2
title: 'Mining fund pays its contributors only by a send its owner makes'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner pays contributors, by unchecked send; a coded one''s share is marked paid and stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa9e2320d9e6c17eb45a921cb2698b42256f5e142"
  name: EthDig
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9e2320d9e6c17eb45a921cb2698b42256f5e142#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 922
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a contributor''s account free of code that can''t take 2,300 gas until it is paid; no function lets it claim.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0xa9e2320d9e6c17eb45a921cb2698b42256f5e142'
  fn: Triger()
  says: 'the code has Triger(), the function that stores and pays'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x5149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  data: '0x00000000'
  from: '0x5149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  override:
    '0x5149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1':
      code: '0x3415600657005b73685aff51df1ed74a9dcf7b235cfe1219e94ae1ad31611fe0527f8fe58eb900000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073a9e2320d9e6c17eb45a921cb2698b42256f5e1425af161200052611fe05173685aff51df1ed74a9dcf7b235cfe1219e94ae1ad3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000356fefeb3a54000'
  says: 'the owner''s Triger pays a stored contributor 0.2407 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x5149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  data: '0x00000000'
  from: '0x5149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  override:
    '0x5149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1':
      code: '0x3415600657005b73685aff51df1ed74a9dcf7b235cfe1219e94ae1ad31611fe0527f8fe58eb900000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073a9e2320d9e6c17eb45a921cb2698b42256f5e1425af161200052611fe05173685aff51df1ed74a9dcf7b235cfe1219e94ae1ad3103612020526040612000f3'
    '0x685aff51df1ed74a9dcf7b235cfe1219e94ae1ad':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0xa9e2320d9e6c17eb45a921cb2698b42256f5e142'
  slot: '0x0'
  is: '0x0000000000000000000000005149ebf29b2fc0206dd5a2b4bf8f429abf66f0f1'
  says: 'the owner is 0x5149ebf2'
  for: [justification, evidence-1, notes]
- id: contributed
  call: '0xa9e2320d9e6c17eb45a921cb2698b42256f5e142'
  fn: ContributedAmount()(uint256)
  is: 4100000000000000000
  says: 'contributions of 4.1 ETH are on record'
  for: [evidence-2, whose, notes]
- id: users
  storage: '0xa9e2320d9e6c17eb45a921cb2698b42256f5e142'
  slot: '0x7'
  is: '0x000000000000000000000000000000000000000000000000000000000000000b'
  says: '11 contributors are stored'
  for: [notes]
- id: payee-code
  code: '0x685aff51df1ed74a9dcf7b235cfe1219e94ae1ad'
  is: contract
  says: 'that account has contract code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa9e2320d9e6c17eb45a921cb2698b42256f5e142']
  is: 614599999999999840
  says: 'the contract holds 0.6146 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the owner's Triger pays, by unchecked send, marking the share paid; push runs pay the payee as it is and nothing once storage-writing code"
  claims: "b939ae82c2f30dee76f7b1a6a7425e0416cfa6f0591c1c13dca512cb8c4ec0c7"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only contract.name and contract.code changed to the tool's Etherscan reading; the card's claims and checks are unchanged."
  claims: "f04124ec685ccd578ebd6e64bc6e2bc9eaa234e5ebecb5d5bf6463d60739ebf0"
- who: "skylenet:T-01a2a77b-063f-74d0-8d1a-a3ae00e6c4c0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Name capitalization restored to the Etherscan reading; only contract.name changed."
  claims: "4967d9c6248296b6dfc4257672a87ec72aca31f08e109cb62f5f0d90136a52de"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "d6dc6204d0878ce8d050fabf1d89f1387594e7c08638a22c107f205cbe369454"
related: []
---

## What happens

This 2016 fund took contributions to a mining venture, and only its owner's Triger call pays them back, day by day, with send. If a contributor's account has code that can't take the 2,300-gas stipend, its share is recorded as paid and stays in the contract.

## Evidence

- [Triger](https://etherscan.io/address/0xa9e2320d9e6c17eb45a921cb2698b42256f5e142#code) is for the owner alone; it pays each stored contributor with an unchecked send and records the share as paid either way.
- [The contract](https://etherscan.io/address/0xa9e2320d9e6c17eb45a921cb2698b42256f5e142#code) holds 0.6146 ETH and owes more: Triger would pay 0x685aff51 0.2407 ETH now.

## Reviewer notes

### Mechanism

Etherscan's verified source: ContributeWithSender stores the contributor (line 69). Triger, only for the owner, walks all contributors, sends each its due part (line 121) and raises AlreadyPaid without looking at the result; at the end of the term it returns the principal the same way.

At the block: 11 contributors, ContributedAmount 4.1 ETH, CashForHardwareReturn 10.5 ETH, more than the balance of 0.6146 ETH, so the first calls to Triger empty the contract. Its owner is 0x5149ebf2. The simulated payee 0x685aff51 (6546 bytes of code) contributed in 2016.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account as it is (its 6,546 bytes of code take the stipend), and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the contributor can make: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 11 accounts are owed or hold value; at 26,699,774, 1 has code or an EIP-7702 delegation: 0x685aff51df1ed74a9dcf7b235cfe1219e94ae1ad (contract).
