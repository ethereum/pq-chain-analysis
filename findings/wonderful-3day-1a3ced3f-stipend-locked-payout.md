---
id: wonderful-3day-1a3ced3f-stipend-locked-payout
format: 2
title: 'One depositor''s code locks the final payout of the last ten'
status: confirmed
severity: INFORMATIONAL
justification: 'All shares leave in one call by transfer; one coded depositor makes it revert, and nobody is paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1a3ced3f551276f94ede075c51980d4751c7fe73"
  name: "wonderful_3day"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a3ced3f551276f94ede075c51980d4751c7fe73#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 720
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Call distribution72 before any of the last ten depositors takes code that refuses 2,300 gas; nothing else pays it.'
evidence_level: source
checks:
- id: record
  source: '0x1a3ced3f551276f94ede075c51980d4751c7fe73'
  file: browser/wonderful_3day.sol
  line: 99
  has: 'rechargeAddress.push(RechargeInfo({rec_addr:msg.sender,rec_value:msg.value,rec_time:block.timestamp}));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x1a3ced3f551276f94ede075c51980d4751c7fe73'
  file: browser/wonderful_3day.sol
  line: 143
  has: 'payable(rechargeAddress[a].rec_addr).transfer(total.div(10));'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b73d8dc9747a68be486f95cd96d8425b950b730529131611fe0527f4f036aaa00000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000731a3ced3f551276f94ede075c51980d4751c7fe735af161200052611fe05173d8dc9747a68be486f95cd96d8425b950b73052913103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000997a2bce4c0000'
  says: 'a third party''s distribution72 pays a stored depositor 0.0432 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b73d8dc9747a68be486f95cd96d8425b950b730529131611fe0527f4f036aaa00000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000731a3ced3f551276f94ede075c51980d4751c7fe735af161200052611fe05173d8dc9747a68be486f95cd96d8425b950b73052913103612020526040612000f3'
    '0xd8dc9747a68be486f95cd96d8425b950b7305291':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: sent
  call: '0x1a3ced3f551276f94ede075c51980d4751c7fe73'
  fn: ISEND()(bool)
  is: false
  says: 'the payout has not been made'
  for: [evidence-2, notes]
- id: due
  call: '0x1a3ced3f551276f94ede075c51980d4751c7fe73'
  fn: isTime()(bool)
  is: true
  says: 'the payout is due'
  for: [evidence-2, notes]
- id: payee-code
  code: '0xd8dc9747a68be486f95cd96d8425b950b7305291'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1a3ced3f551276f94ede075c51980d4751c7fe73']
  is: 480000000000000000
  says: 'the contract holds 0.48 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: distribution72 pays the last ten by transfer in one loop (143) and runs once; deposits are closed; ownerWitETH needs ISEND, so nothing else pays"
  claims: "9bc0b87f8ed312cd1147850702b5106ba273cc369e20abcb7ea1e2e4dffea3ae"
related: []
---

## What happens

When deposits stop for three days, this contract shares 90% of its ETH among its last ten deposits, in one call anyone can make, each with transfer. If one of those accounts has code that can't take the 2,300-gas stipend, the call reverts and none of the ten is paid.

## Evidence

- [distribution72](https://etherscan.io/address/0x1a3ced3f551276f94ede075c51980d4751c7fe73#code) is open to anyone; it pays the last ten depositors with transfer in one call, so one refusal reverts it for all.
- [The contract](https://etherscan.io/address/0x1a3ced3f551276f94ede075c51980d4751c7fe73#code) holds 0.48 ETH, and the payout is due now: 0.0432 ETH for each of the last ten deposits.

## Reviewer notes

### Mechanism

deposit stores msg.sender in rechargeAddress (line 99). Once 72 hours have passed since the last deposit, distribution72 sends each of the last ten entries a tenth of 90% of the balance (line 143) and sets ISEND, so it runs once. A refusal reverts all of it. No entry can be skipped or replaced, since deposits are closed. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out). The other depositors then lose as well, without having done anything.

The owner can't help either: ownerWitETH(), for the manager 0xdfe96077, works only once this payout has gone through (ISEND true), so a coded depositor locks the owner's part as well.

withdraw(value) pays a depositor its own daily income by its own call, which is separate from this pot's shares.

At the block: ISEND false, the term has run out, 12 deposits, balance 0.48 ETH. The simulated payee is 0xd8dc9747 (no code), the tenth deposit.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a payout that skips a coded depositor: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
