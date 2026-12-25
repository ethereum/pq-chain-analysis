---
id: contract-683c5308-stipend-locked-payout
format: 2
title: 'MicroDAO returns expired funds only by a send any account can trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may return expired funds and loses nothing if it fails; a coded funder''s shares are cleared unpaid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x683c53084d997e6056c555f85f031f8317e26c2b"
  name: MicroDAO
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x683c53084d997e6056c555f85f031f8317e26c2b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 450
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a funder''s account free of code that can''t take 2,300 gas until its funds are back; no function repeats a failed return.'
evidence_level: bytecode
checks:
- id: entry
  selector: '0x683c53084d997e6056c555f85f031f8317e26c2b'
  fn: checkExpiredfunds()
  says: 'the code has checkExpiredfunds(), the function that stores and pays'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x4a843d0e431f9eef83eeb4e0e26b21a63ddf30d3360775e4c7b725f3b027aee6'
  to: '0x683c53084d997e6056c555f85f031f8317e26c2b'
  says: 'the real payout, in block 1,932,151'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x9707f3c9ca3c554a6e6d31b71a3c03d7017063f4'
  data: '0x00000000'
  from: '0x9707f3c9ca3c554a6e6d31b71a3c03d7017063f4'
  at: 1932150
  override:
    '0x9707f3c9ca3c554a6e6d31b71a3c03d7017063f4':
      code: '0x3415600657005b739a61853319ee69491bff33aa6226fc453e98abea31611fe0527f51fdaf9200000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073683c53084d997e6056c555f85f031f8317e26c2b622dc6c0f161200052611fe051739a61853319ee69491bff33aa6226fc453e98abea3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001b16e5a86990000'
  says: 'a third party''s checkExpiredfunds returns the funder''s 0.122 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x9707f3c9ca3c554a6e6d31b71a3c03d7017063f4'
  data: '0x00000000'
  from: '0x9707f3c9ca3c554a6e6d31b71a3c03d7017063f4'
  at: 1932150
  override:
    '0x9707f3c9ca3c554a6e6d31b71a3c03d7017063f4':
      code: '0x3415600657005b739a61853319ee69491bff33aa6226fc453e98abea31611fe0527f51fdaf9200000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073683c53084d997e6056c555f85f031f8317e26c2b622dc6c0f161200052611fe051739a61853319ee69491bff33aa6226fc453e98abea3103612020526040612000f3'
    '0x9a61853319ee69491bff33aa6226fc453e98abea':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: funder-0
  call: '0x683c53084d997e6056c555f85f031f8317e26c2b'
  fn: balanceOf(address)(uint256)
  args: ['0x9707f3c9ca3c554a6e6d31b71a3c03d7017063f4']
  is: 0
  says: 'funder 1 of 3 holds no shares'
  for: [evidence-2, notes]
- id: funder-1
  call: '0x683c53084d997e6056c555f85f031f8317e26c2b'
  fn: balanceOf(address)(uint256)
  args: ['0xfa21fb716322ee4ebbec6aefb9208a428e0b56f4']
  is: 0
  says: 'funder 2 of 3 holds no shares'
  for: [evidence-2, notes]
- id: funder-2
  call: '0x683c53084d997e6056c555f85f031f8317e26c2b'
  fn: balanceOf(address)(uint256)
  args: ['0x9a61853319ee69491bff33aa6226fc453e98abea']
  is: 0
  says: 'funder 3 of 3 holds no shares'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x683c53084d997e6056c555f85f031f8317e26c2b']
  is: 300269549998495400
  says: 'the contract holds 0.3003 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: checkExpiredfunds clears the funder's shares and pays by unchecked send; push returns 0.122 ETH, coded funder gets nothing; three funders hold no shares; 0.3003 ETH held."
  claims: "777f284fa73d0c026a2fa6f39d315dcb434e0469bc9273a47123adc6bf4430d2"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only contract.code, contract.name changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "794fc485a79593359fe21f8fae208a76672dfaf7e11cd0b1be7830be75c52fa4"
related: []
---

## What happens

MicroDAO takes ETH from funders, who can set a date on which their funds expire. After it, any account can call checkExpiredfunds, which clears the funder's shares and returns the ETH with send. If its account has code that can't take the 2,300-gas stipend, the shares are gone and the ETH stays.

## Evidence

- [checkExpiredfunds](https://etherscan.io/address/0x683c53084d997e6056c555f85f031f8317e26c2b#code) is open to anyone; it clears an expired funder's shares and pays with an unchecked send.
- [The contract](https://etherscan.io/address/0x683c53084d997e6056c555f85f031f8317e26c2b#code) holds 0.3003 ETH. Its three funders so far hold no shares; new funders can still join.

## Reviewer notes

### Mechanism

Etherscan's verified source: The fallback stores msg.sender as a funder (line 276). Once fundsExpire has passed, checkExpiredfunds sets the funder's balance to 0 and sends it the ETH (line 253) without checking the result; nothing records the debt. The director can also have approved spending requests paid, to whom the request names.

At the block: the three listed funders have a balance of 0, balance 0.3003 ETH, so nobody is owed anything. Dormant until someone funds it again. The last return was in block 1,932,151 (July 2016).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Etherscan shows verified source; Sourcify has none, so the card rests on the node's reads and the line numbers refer to Etherscan's text.
- Executed as a read-only call on the state before a real payout (block 1,932,151), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the funder can make: it can call checkExpiredfunds itself, but anyone else can call it first, and a failed send isn't repeated.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
