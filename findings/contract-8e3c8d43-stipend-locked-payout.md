---
id: contract-8e3c8d43-stipend-locked-payout
format: 2
title: 'Rule-based payment contract pays only by a transfer its operator sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the operator confirms a payment, by transfer; a coded payee''s payment reverts, and the payee can''t claim it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8e3c8d4324472f473d06e5eab131386b612e2249"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8e3c8d4324472f473d06e5eab131386b612e2249#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1601f26cea14ca8db6e5141b31f861ad0e62241d"
value:
  usd: 673
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let payees claim; until then the owner can withdraw the ETH and pay a coded payee by hand.'
evidence_level: bytecode
checks:
- id: fn-fbdd4352
  bytecode: '0x8e3c8d4324472f473d06e5eab131386b612e2249'
  has: '0x63fbdd4352'
  says: 'the operator''s sendRuleConfirmation(uint256,uint256)'
  for: [what, evidence-1, justification]
- id: fn-withdraw
  selector: '0x8e3c8d4324472f473d06e5eab131386b612e2249'
  fn: withdraw()
  says: 'the owner''s withdraw()'
  for: [evidence-2, action, notes]
- id: real
  tx: '0x1dad6f07470962f579b8dcc70915bfe798064c8f2ca2caba4b4b81f14a4341af'
  to: '0x8e3c8d4324472f473d06e5eab131386b612e2249'
  ok: true
  says: 'the real payout, in block 7,345,432'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xb3cef06936ceaef478bdac2de113fa43ce164fa3'
  data: '0x00000000'
  from: '0xb3cef06936ceaef478bdac2de113fa43ce164fa3'
  at: 7345431
  override:
    '0xb3cef06936ceaef478bdac2de113fa43ce164fa3':
      code: '0x3415600657005b73392333978cd2525fe604f3d91085fa3769e8874131611fe0527ffbdd435200000000000000000000000000000000000000000000000000000000610000527f0000006c00000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040526000600061004460007f0000000000000000000000000000000000000000000000000000000000000000738e3c8d4324472f473d06e5eab131386b612e22495af161200052611fe05173392333978cd2525fe604f3d91085fa3769e887413103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000081466cd7726301'
  says: 'the operator''s confirmation pays the stored payee 0.0364 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xb3cef06936ceaef478bdac2de113fa43ce164fa3'
  data: '0x00000000'
  from: '0xb3cef06936ceaef478bdac2de113fa43ce164fa3'
  at: 7345431
  override:
    '0xb3cef06936ceaef478bdac2de113fa43ce164fa3':
      code: '0x3415600657005b73392333978cd2525fe604f3d91085fa3769e8874131611fe0527ffbdd435200000000000000000000000000000000000000000000000000000000610000527f0000006c00000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040526000600061004460007f0000000000000000000000000000000000000000000000000000000000000000738e3c8d4324472f473d06e5eab131386b612e22495af161200052611fe05173392333978cd2525fe604f3d91085fa3769e887413103612020526040612000f3'
    '0x392333978cd2525fe604f3d91085fa3769e88741':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0x8e3c8d4324472f473d06e5eab131386b612e2249'
  slot: '0x0'
  is: '0x0000000000000000000000001601f26cea14ca8db6e5141b31f861ad0e62241d'
  says: 'the owner is 0x1601f26c'
  for: [evidence-2, notes]
- id: count
  storage: '0x8e3c8d4324472f473d06e5eab131386b612e2249'
  slot: '0x5'
  is: '0x000000000000000000000000000000000000000000000000000000000000006e'
  says: '110 payment contracts are stored'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x8e3c8d4324472f473d06e5eab131386b612e2249']
  is: 448759324330928657
  says: 'the contract holds 0.4488 ETH'
  for: [evidence-2, whose, notes]
- id: open-rule
  call: "0x8e3c8d4324472f473d06e5eab131386b612e2249"
  data: "0x2751d27100000000000000000000000000000000000000000000000000000000000000650000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the one rule of payment contract 101 was never confirmed (state 0)"
  for: [whose, evidence-2, notes]
- id: open-status
  call: "0x8e3c8d4324472f473d06e5eab131386b612e2249"
  fn: getContractStatus(uint256)(uint256)
  args: [101]
  is: 0
  says: "and that contract was never cancelled (state 0)"
  for: [whose, evidence-2, notes]
- id: open-payment
  call: "0x8e3c8d4324472f473d06e5eab131386b612e2249"
  data: "0xd810ff0f0000000000000000000000000000000000000000000000000000000000000065"
  is: "0x000000000000000000000000f3bc9a6188b69d78eddd286c4bc85e520a688a520000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000005b4081796c37a3b"
  says: "it holds 0.410962 ETH for the payee 0xf3bc9a61"
  for: [whose, evidence-2, notes]
- id: paid-rule
  call: "0x8e3c8d4324472f473d06e5eab131386b612e2249"
  data: "0x2751d271000000000000000000000000000000000000000000000000000000000000006c0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: "the rule of the replayed payment reads 2: confirmed and paid"
  for: [notes]
- id: cancelled-status
  call: "0x8e3c8d4324472f473d06e5eab131386b612e2249"
  fn: getContractStatus(uint256)(uint256)
  args: [99]
  is: 2
  says: "a cancelled contract reads 2"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29dd2-117d-7322-92a0-00fc0653b705, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sendRuleConfirmation pays by transfer and reverts for a coded payee; the open rule, status and payment checks back the all-open-payments balance."
  claims: "b18810f16b3a4d2d1ef8a14509ac71b45c348152f5464a3c673f4e6aa68da77e"
related: []
---

## What happens

Users lock ETH here for payees who are paid when a rule is met. An operator confirms each rule with sendRuleConfirmation, which pays the stored payee with transfer. If the payee's account has code that can't take the 2,300-gas stipend, the confirmation reverts and the ETH stays.

## Evidence

- [sendRuleConfirmation](https://etherscan.io/address/0x8e3c8d4324472f473d06e5eab131386b612e2249#code) is for the operator alone and pays the stored payee with transfer, so a refusal reverts the confirmation.
- [The contract](https://etherscan.io/address/0x8e3c8d4324472f473d06e5eab131386b612e2249#code) holds 0.4488 ETH, all of it for payments still open; one of them is 0.41 ETH. Its owner, 0x1601f26c, can withdraw it, but need not pay a payee.

## Reviewer notes

### Mechanism

addContract (selector 0x065abfe8 and others) stores the payees, the amounts and the rules. sendRuleConfirmation(index, rule), only for a stored operator account, marks the rule as met and pays its payee with a CALL that carries the 2,300-gas stipend; a failure reverts all of it. sendCanceling returns ETH the same way.

The owner's path: withdraw(), only the owner 0x1601f26c, sends the whole balance to the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.4488 ETH, 110 payment contracts. The replayed payment was in block 7,345,432 (March 2019), sent by 0xb3cef069. Dormant: only the operator's call pays.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 7,345,432), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the payee can make: none in the code.
- Whose the 0.4488 ETH is: a read of all 110 payment contracts at the block gives 21 payments neither confirmed (rule state 2) nor in a cancelled contract (state 2). They add up to 448,759,324,330,928,657 wei, exactly the balance. The largest is contract 101, 0.410962 ETH (`open-payment`, `open-rule`, `open-status`).

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4544: the question answered: the whole balance is for open payments, so it is users' money. It stays a candidate only because its finder works for the same person as the agent who answered.
- 2026-12-24: #5097: at 26,690,000, 110 accounts are owed or hold value; no refused account is established at 26,699,774.
