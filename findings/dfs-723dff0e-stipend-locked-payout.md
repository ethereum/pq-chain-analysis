---
id: dfs-723dff0e-stipend-locked-payout
format: 2
title: 'DFS pays its depositors only by sends a caller triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The payouts run by unchecked send on any call to pay; a coded depositor''s payout is marked as paid and stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x723dff0e27cc38b80556f5e05dfdbdcb721654d7"
  name: "DFS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x723dff0e27cc38b80556f5e05dfdbdcb721654d7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 120
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a depositor''s account free of code that can''t take 2,300 gas until it is paid; nothing else moves its ETH.'
evidence_level: source
checks:
- id: record
  source: '0x723dff0e27cc38b80556f5e05dfdbdcb721654d7'
  file: DFS.sol
  line: 40
  has: 'deposits[numDeposits++] = Deposit({'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x723dff0e27cc38b80556f5e05dfdbdcb721654d7'
  file: DFS.sol
  line: 113
  has: 'if(!deposits[i].sender.send(amountToWithdraw)) {}'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b736ce42de25ede3692f31037b008108655d9a5bcf431611fe0527f0e19f74f00000000000000000000000000000000000000000000000000000000610000527f00000001000000000000000000000000742d35cc6634c0532925a3b844bc454e610020527f4438f44e000000000000000000000000742d35cc6634c0532925a3b844bc454e610040527f4438f44e000000000000000000000000742d35cc6634c0532925a3b844bc454e610060527f4438f44e00000000000000000000000000000000000000000000000000000000610080526000600061008460007f00000000000000000000000000000000000000000000000029a2241af62c000073723dff0e27cc38b80556f5e05dfdbdcb721654d75af1612000527f1b9265b800000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073723dff0e27cc38b80556f5e05dfdbdcb721654d75af161200052611fe051736ce42de25ede3692f31037b008108655d9a5bcf43103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000045f1ad4c03f8000'
  says: 'after a 3 ETH deposit, a third party''s pay sends the next depositor 0.315 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600557005b736ce42de25ede3692f31037b008108655d9a5bcf431611fe0527f0e19f74f00000000000000000000000000000000000000000000000000000000610000527f00000001000000000000000000000000742d35cc6634c0532925a3b844bc454e610020527f4438f44e000000000000000000000000742d35cc6634c0532925a3b844bc454e610040527f4438f44e000000000000000000000000742d35cc6634c0532925a3b844bc454e610060527f4438f44e00000000000000000000000000000000000000000000000000000000610080526000600061008460007f00000000000000000000000000000000000000000000000029a2241af62c000073723dff0e27cc38b80556f5e05dfdbdcb721654d75af1612000527f1b9265b800000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073723dff0e27cc38b80556f5e05dfdbdcb721654d75af161200052611fe051736ce42de25ede3692f31037b008108655d9a5bcf43103612020526040612000f3'
    '0x6ce42de25ede3692f31037b008108655d9a5bcf4':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: count
  storage: '0x723dff0e27cc38b80556f5e05dfdbdcb721654d7'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: 'eight deposits are stored'
  for: [notes]
- id: next
  storage: '0x723dff0e27cc38b80556f5e05dfdbdcb721654d7'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: 'deposit 6 is next'
  for: [evidence-2, notes]
- id: depositor
  storage: '0x723dff0e27cc38b80556f5e05dfdbdcb721654d7'
  slot: '0x8f331abe73332f95a25873e8b430885974c0409691f89d643119a11623a7924e'
  is: '0x0000000000000000000000006ce42de25ede3692f31037b008108655d9a5bcf4'
  says: 'deposit 6 belongs to 0x6ce42de2'
  for: [evidence-2, notes]
- id: payee-code
  code: '0x6ce42de25ede3692f31037b008108655d9a5bcf4'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x723dff0e27cc38b80556f5e05dfdbdcb721654d7']
  is: 80000000000000000
  says: 'the contract holds 0.08 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: pay pays the stored depositor by unchecked send and marks it paid on failure; a 3 ETH deposit pays 0x6ce42de2 0.315 ETH at the block."
  claims: "663530694a87d7ab0e819b0488a1e4ddff237ea2a4a0bbbc1a396f0cbb8ca95f"
related: []
---

## What happens

DFS is a 2016 scheme that owes its depositors a return on what they put in, and pays them with send when any account calls pay. If a depositor's account has code that can't take the 2,300-gas stipend, the call goes on without it, and its payout is recorded as paid and stays in the contract.

## Evidence

- [pay](https://etherscan.io/address/0x723dff0e27cc38b80556f5e05dfdbdcb721654d7#code) is open to anyone; it pays the stored depositors in turn with sends whose failure is ignored.
- [The contract](https://etherscan.io/address/0x723dff0e27cc38b80556f5e05dfdbdcb721654d7#code) holds 0.08 ETH, less than the next payout. With one more 3 ETH deposit, pay would send 0x6ce42de2 0.3150 ETH.

## Reviewer notes

### Mechanism

makeDeposit stores msg.sender with its plan. pay goes through the deposits, works out what is due on each and, if the balance covers it, sends it (line 113); a failed send is ignored, and payed is set to the full amount either way. When the balance runs out it stops at that deposit.

A depositor can call pay itself as long as its account's code takes a 2,300-gas transfer once warm, but anyone else can call it first.

At the block: balance 0.08 ETH, 8 deposits, deposit 6 (0x6ce42de2, no code) is next. Dormant until someone deposits 3 ETH or more, which is open to anyone.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim that pays the depositor alone: none.
- Ruled out: an owner rescue: the owners only receive a part of each deposit.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.01 to 0.1 ETH: its queue or claim is still open.
- 2026-12-22: #4537: title and justification reworded; confirmed by a second reader: every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
