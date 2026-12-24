---
id: contract-2656fbcc-stipend-locked-payout
format: 2
title: 'Referral payments go by unchecked send and stay here when they fail'
status: candidate
severity: INFORMATIONAL
justification: 'New entries pay the member they name by unchecked send; a coded member gets nothing and its ETH stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x2656fbccc4412287c0dbe6db539124ed29656c0f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2656fbccc4412287c0dbe6db539124ed29656c0f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 303
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep a member''s account free of code that can''t take 2,300 gas; the contract has no way to pay it again.'
evidence_level: bytecode
checks:
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x3415600657005b737076842cdefc55dad1f9e79f7d2bc97101f3abbb31611fe0527f7076842cdefc55dad1f9e79f7d2bc97101f3abbb000000000000000000000000610000525f5f6100145f7f000000000000000000000000000000000000000000000000016345785d8a0000732656fbccc4412287c0dbe6db539124ed29656c0f5af161200052611fe051737076842cdefc55dad1f9e79f7d2bc97101f3abbb3103612020526040612000f3'
    '0x2656fbccc4412287c0dbe6db539124ed29656c0f':
      stateDiff:
        '0x53ec537f2976e192d8f6bfc33d1e877132596ac81572cb5901932c5025d50002': '0x0000000000000000000000000000000000000000000000000000010000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'with the level of member 0x7076842c renewed in storage, a new 0.1 ETH entry that names it pays it 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x3415600657005b737076842cdefc55dad1f9e79f7d2bc97101f3abbb31611fe0527f7076842cdefc55dad1f9e79f7d2bc97101f3abbb000000000000000000000000610000525f5f6100145f7f000000000000000000000000000000000000000000000000016345785d8a0000732656fbccc4412287c0dbe6db539124ed29656c0f5af161200052611fe051737076842cdefc55dad1f9e79f7d2bc97101f3abbb3103612020526040612000f3'
    '0x2656fbccc4412287c0dbe6db539124ed29656c0f':
      stateDiff:
        '0x53ec537f2976e192d8f6bfc33d1e877132596ac81572cb5901932c5025d50002': '0x0000000000000000000000000000000000000000000000000000010000000000'
    '0x7076842cdefc55dad1f9e79f7d2bc97101f3abbb':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the entry still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: real-paid
  tx: '0xfdaec01f3a1fddcac1133b4741fa27866226d9cf6a68ba97b773c88f886e8a77'
  to: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  ok: true
  says: 'the entry of block 9,948,720'
  for: [notes]
- id: real-lost
  tx: '0xb56e9d5013551bdbfdebd97942a638f5e7086ad70fdc7a339e27ebbb094de83a'
  to: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  ok: true
  says: 'an entry that succeeded while its 0.1 ETH payment failed'
  for: [evidence-2, notes]
- id: users-fn
  selector: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  fn: users(address)
  says: 'the code has users(address), its member record'
  for: [notes]
- id: first-member
  code: '0x3100a2864003718993656380d597e0fd5234a2fa'
  is: contract
  says: 'the payee of the two failed payments is a contract'
  for: [evidence-2, whose, notes]
- id: owner-slot
  storage: '0x2656fbccc4412287c0dbe6db539124ed29656c0f'
  slot: '0x0'
  is: '0x0000000000000000000000003100a2864003718993656380d597e0fd5234a2fa'
  says: 'slot 0 holds the address the two failed payments went to'
  for: [evidence-2, whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x2656fbccc4412287c0dbe6db539124ed29656c0f']
  is: 200000000000000000
  says: 'the contract holds 0.2 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

In this referral game each new entry of 0.1 ETH or more is passed on to the member it names, with a send whose failure is ignored. If that member's account has code that can't take the 2,300-gas stipend, the entry still counts and the ETH stays in the contract for good.

## Evidence

- [The fallback](https://etherscan.io/address/0x2656fbccc4412287c0dbe6db539124ed29656c0f#code) registers the entrant and pays the member whose address it carries with an unchecked 2,300-gas send.
- [The contract](https://etherscan.io/address/0x2656fbccc4412287c0dbe6db539124ed29656c0f) holds 0.2 ETH at the block: two payments that the contract at 0x3100a286 could not take.

## Reviewer notes

### Mechanism

An entry is a plain transfer of a level's price (0.1 ETH for level 1) whose data is the referrer's address. The entrant is stored, and 0xec5 pays the referrer if its level has not expired, else the referrer's own referrer, and so on: a CALL with 2,300 gas at pc 0xf2b, whose result is popped. The amount is counted as paid and an event is logged either way. No function takes ETH out of the contract, for the payee or for anyone else.

Dormant: the last entry was in block 9,948,720, and levels lasted 64 days, so a member has to buy its level again before entries pay it. Entries are open to anyone.

### Checks

- Header facts: this address alone, at block 26,690,000.
- Executed as read-only calls at the block, with a stand-in for the sender: the send pays the account while it has no code, and the call succeeds without paying it once it has code that writes storage (over 2,300 gas). The member is the real 0x7076842c, with its expired level set to a later date in storage.
- Three entries succeeded (XATU traces, to block 26,690,000): two failed payments of 0.1 ETH to 0x3100a286 and one payment of 0.1 ETH that went through.
- Ruled out: a rescue: the code has one CALL that carries ETH, the referral payment.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #5094: filed as a candidate under PQ-40 from a scan of failed sends whose result the code ignores.
