---
id: x2jp-83a954af-stipend-locked-payout
format: 2
title: 'x2jp''s jackpot goes to its owner when the winner''s account refuses it'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone''s call pays the last depositor by unchecked send, then sweeps the rest to the owner; a coded winner loses it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x83a954afa081bc306588f76bef55d4696cdd00e1"
  name: "x2jp"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x83a954afa081bc306588f76bef55d4696cdd00e1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfd7df01283f7658d721bb37706476beeb54bdaf0"
value:
  usd: 22
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'The winner can take the jackpot with its own call before its account takes code that can''t take 2,300 gas.'
evidence_level: source
checks:
- id: record
  source: '0x83a954afa081bc306588f76bef55d4696cdd00e1'
  file: x2jp.sol
  line: 181
  has: 'deposits.push(newDeposit);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x83a954afa081bc306588f76bef55d4696cdd00e1'
  file: x2jp.sol
  line: 202
  has: 'deposits[deposits.length - 1].depositor.send(val);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: sweep
  source: '0x83a954afa081bc306588f76bef55d4696cdd00e1'
  file: x2jp.sol
  line: 205
  has: 'owner.transfer(address(this).balance - msg.value);'
  says: 'the same call sends the rest of the balance to the owner'
  for: [what, evidence-1, justification, notes]
- id: push-plain
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x36600557005b73ab2cd4775dbc99f05859409ada01b1ff2cdba84431611fe0526000600061000060007f00000000000000000000000000000000000000000000000000000000000000007383a954afa081bc306588f76bef55d4696cdd00e15af161200052611fe05173ab2cd4775dbc99f05859409ada01b1ff2cdba8443103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000ffcb9e57d4000'
  says: 'a third party''s empty call pays the last depositor 0.0045 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  data: '0x00000000'
  from: '0x742d35cc6634c0532925a3b844bc454e4438f44e'
  override:
    '0x742d35cc6634c0532925a3b844bc454e4438f44e':
      code: '0x36600557005b73ab2cd4775dbc99f05859409ada01b1ff2cdba84431611fe0526000600061000060007f00000000000000000000000000000000000000000000000000000000000000007383a954afa081bc306588f76bef55d4696cdd00e15af161200052611fe05173ab2cd4775dbc99f05859409ada01b1ff2cdba8443103612020526040612000f3'
    '0xab2cd4775dbc99f05859409ada01b1ff2cdba844':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  call: '0x83a954afa081bc306588f76bef55d4696cdd00e1'
  fn: getDepositsCount()(uint256)
  is: 351
  says: '351 deposits have been made'
  for: [notes]
- id: payee-code
  code: '0xab2cd4775dbc99f05859409ada01b1ff2cdba844'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x83a954afa081bc306588f76bef55d4696cdd00e1']
  is: 14500000000000000
  says: 'the contract holds 0.0145 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: payout pays the last depositor by unchecked send and sends the rest to the owner; the empty call pays 0xab2cd477 0.0045 ETH at the block."
  claims: "3f44b5849889a5a1ee080f523e176e30e7bf92b72cba7c762357237f1a662dc9"
related: []
---

## What happens

x2jp pays its jackpot to the last depositor once nobody has followed it for a set time. Anyone's empty call triggers that with send, and then sends what is left to the owner. If the winner's account has code that can't take the 2,300-gas stipend, the jackpot goes to the owner too.

## Evidence

- [payout](https://etherscan.io/address/0x83a954afa081bc306588f76bef55d4696cdd00e1#code) runs in any account's call: it pays the last depositor with an unchecked send, then transfers the remaining balance to the owner.
- [The contract](https://etherscan.io/address/0x83a954afa081bc306588f76bef55d4696cdd00e1#code) holds 0.0145 ETH. The jackpot is won and unpaid: an empty call pays 0xab2cd477 0.0045 ETH now.

## Reviewer notes

### Mechanism

makeDeposit stores each depositor (line 181). payout checks that the last deposit is older than lastWinnerPeriod and that a jackpot is set, clears it, sends it to the last depositor without checking the result (line 202), marks the queue as done and transfers the rest of the balance to the owner. So a refused jackpot leaves with the owner's transfer.

The winner can make that call itself, and is paid if its account's code takes a 2,300-gas transfer once warm; anyone else can make it first.

At the block: balance 0.0145 ETH, 351 deposits, the last by 0xab2cd477 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim after the call: none, the jackpot is cleared first.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: sweep check added for line 205; confirmed by a second reader: every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
