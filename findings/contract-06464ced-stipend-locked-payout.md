---
id: contract-06464ced-stipend-locked-payout
format: 2
title: 'A second offers contract refunds bidders by a send that anyone triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may clear an expired offer; a coded bidder''s refund goes to the operator''s lost-and-found, not to the bidder.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x06464cedb90a405905e6ad79d6df42ae72ef07f5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x06464cedb90a405905e6ad79d6df42ae72ef07f5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 30
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Bidders: clear an expired offer before the account takes code. Team: keep a failed refund claimable by its bidder.'
evidence_level: bytecode
checks:
- id: fn-1c091a5f
  bytecode: '0x06464cedb90a405905e6ad79d6df42ae72ef07f5'
  has: '0x631c091a5f'
  says: 'batchRemoveExpired(uint256[])'
  for: [what, evidence-1, justification]
- id: fn-a269993d
  bytecode: '0x06464cedb90a405905e6ad79d6df42ae72ef07f5'
  has: '0x63a269993d'
  says: 'createOffer(uint256)'
  for: [what, notes]
- id: fn-45394dad
  bytecode: '0x06464cedb90a405905e6ad79d6df42ae72ef07f5'
  has: '0x6345394dad'
  says: 'the lost-and-found account''s withdrawal'
  for: [what, justification, notes]
- id: push-plain
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73930e996d9e6c9e13fcaaee794d8a1e9cd82ca3d431611fe0527f1c091a5f00000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f0000000100000000000000000000000000000000000000000000000000000000610040527f0000023d00000000000000000000000000000000000000000000000000000000610060526000600061006460007f00000000000000000000000000000000000000000000000000000000000000007306464cedb90a405905e6ad79d6df42ae72ef07f55af161200052611fe05173930e996d9e6c9e13fcaaee794d8a1e9cd82ca3d43103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000db8082fe4a000'
  says: 'a third party''s clean-up refunds the stored bidder 0.0039 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7777777777777777777777777777777777777777'
  data: '0x00000000'
  from: '0x7777777777777777777777777777777777777777'
  override:
    '0x7777777777777777777777777777777777777777':
      code: '0x36600557005b73930e996d9e6c9e13fcaaee794d8a1e9cd82ca3d431611fe0527f1c091a5f00000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f0000000100000000000000000000000000000000000000000000000000000000610040527f0000023d00000000000000000000000000000000000000000000000000000000610060526000600061006460007f00000000000000000000000000000000000000000000000000000000000000007306464cedb90a405905e6ad79d6df42ae72ef07f55af161200052611fe05173930e996d9e6c9e13fcaaee794d8a1e9cd82ca3d43103612020526040612000f3'
    '0x930e996d9e6c9e13fcaaee794d8a1e9cd82ca3d4':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x930e996d9e6c9e13fcaaee794d8a1e9cd82ca3d4'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x06464cedb90a405905e6ad79d6df42ae72ef07f5']
  is: 20036079999999997
  says: 'the contract holds 0.02 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: push-coded: a third party's batchRemoveExpired succeeds and the coded bidder gets nothing; same reading as the confirmed offers-57831a0c card"
  claims: "6ddf9e7a3d80fca9cad740a0e7e36fa3f86112a0714d37b3358b8911c38484cf"
related:
- offers-57831a0c-stipend-locked-payout
---

## What happens

This contract holds ETH offers for tokens. A higher offer, or anyone clearing expired ones, refunds the earlier bidder with send. If the bidder's account has code that can't take the 2,300-gas stipend, the refund is booked to the operator's lost-and-found and the bidder can no longer claim it.

## Evidence

- [batchRemoveExpired](https://etherscan.io/address/0x06464cedb90a405905e6ad79d6df42ae72ef07f5#code) is open to anyone: it deletes each expired offer and sends its refund to the stored bidder, going on when the send fails.
- [The contract](https://etherscan.io/address/0x06464cedb90a405905e6ad79d6df42ae72ef07f5#code) holds 0.02 ETH: four expired offers of 0.005 ETH each. Clearing one now would refund 0x930e996d 0.0039 ETH.

## Reviewer notes

### Mechanism

The code has the functions of the CryptoKitties offers contract at 0x57831a0c, which has a card (listed in related). batchRemoveExpired(uint256[]) (0x1c091a5f) deletes offers whose time is over and pays each bidder, less a fee, with a CALL that carries the 2,300-gas stipend. createOffer (0xa269993d) refunds the earlier bidder of the same token the same way. A failed payment is added to a lost-and-found total, which one account named by the CEO withdraws to itself.

A bidder may take back its own offer with cancelOffer only before it expires. Afterwards it can call batchRemoveExpired itself, which pays if its account's code takes a 2,300-gas transfer once warm; anyone else can call it first.

At the block: balance 0.02 ETH, offers open for tokens 573, 1480, 2211 and 3880, all expired since July 2021, by 0x930e996d and 0x3c650b6b (no code). No lost-and-found account is set.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim of a lost-and-found amount by the bidder: none in the decompiled code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: anyone can clear its four expired offers.
- 2026-12-24: #5021: confirmed by a second reader: the payout path, its sender and what a refusal leaves read again; every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
