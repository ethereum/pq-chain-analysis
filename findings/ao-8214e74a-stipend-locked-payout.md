---
id: ao-8214e74a-stipend-locked-payout
format: 2
title: 'AO pays its listed recipients only by sends its administrators trigger'
status: confirmed
severity: INFORMATIONAL
justification: 'Only administrators pay out, by unchecked send; a coded recipient is passed over and can''t claim its share.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8214e74a944370cb2882751057f057b5fb08b439"
  name: "AO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8214e74a944370cb2882751057f057b5fb08b439#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 22
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let recipients claim; a recipient should keep its account free of code that can''t take 2,300 gas.'
evidence_level: source
checks:
- id: record
  source: '0x8214e74a944370cb2882751057f057b5fb08b439'
  file: AO.sol
  line: 296
  has: 'if (m_recipients.insert(addrs[i], values[i], isWinners[i])) {'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x8214e74a944370cb2882751057f057b5fb08b439'
  file: AO.sol
  line: 332
  has: 'if (rAddr.send(dividends)) {'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x98cb2272d85b7a42b745e351de21b9efef7faeb6'
  data: '0x00000000'
  from: '0x98cb2272d85b7a42b745e351de21b9efef7faeb6'
  override:
    '0x98cb2272d85b7a42b745e351de21b9efef7faeb6':
      code: '0x36600557005b738bad801b50eb6cc5e031d4c1d4bbe8a42126c24931611fe0527f63bd1d4a00000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000738214e74a944370cb2882751057f057b5fb08b4395af161200052611fe051738bad801b50eb6cc5e031d4c1d4bbe8a42126c2493103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000001785f329760e'
  says: 'the administrator''s payout sends the next listed account 0.000026 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x98cb2272d85b7a42b745e351de21b9efef7faeb6'
  data: '0x00000000'
  from: '0x98cb2272d85b7a42b745e351de21b9efef7faeb6'
  override:
    '0x98cb2272d85b7a42b745e351de21b9efef7faeb6':
      code: '0x36600557005b738bad801b50eb6cc5e031d4c1d4bbe8a42126c24931611fe0527f63bd1d4a00000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000738214e74a944370cb2882751057f057b5fb08b4395af161200052611fe051738bad801b50eb6cc5e031d4c1d4bbe8a42126c2493103612020526040612000f3'
    '0x8bad801b50eb6cc5e031d4c1d4bbe8a42126c249':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: index
  call: '0x8214e74a944370cb2882751057f057b5fb08b439'
  fn: payKeyIndex()(uint256)
  is: 4746
  says: 'the payout stopped at entry 4746'
  for: [evidence-2, notes]
- id: size
  call: '0x8214e74a944370cb2882751057f057b5fb08b439'
  fn: recipientsSize()(uint256)
  is: 5298
  says: '5,298 recipients are listed'
  for: [evidence-2, notes]
- id: admin
  call: '0x8214e74a944370cb2882751057f057b5fb08b439'
  fn: access(address)(uint8)
  args: ['0x98cb2272d85b7a42b745e351de21b9efef7faeb6']
  is: 3
  says: '0x98cb2272 has full access'
  for: [notes]
- id: value
  call: '0x8214e74a944370cb2882751057f057b5fb08b439'
  fn: payValue()(uint256)
  is: 1332000000000000000
  says: 'the round''s payout was set at 1.332 ETH'
  for: [notes]
- id: payee-code
  code: '0x8bad801b50eb6cc5e031d4c1d4bbe8a42126c249'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x8214e74a944370cb2882751057f057b5fb08b439']
  is: 14364016141768846
  says: 'the contract holds 0.0144 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: payout is admin-only and its send result is ignored (line 332); push-coded pays nothing and succeeds; no other ETH exit in the source"
  claims: "c952f431b67d057d982e60a331d16ed0e614c928afb8c8cb3c86e990d871c50b"
related: []
---

## What happens

AO shares its ETH among a stored list of recipients, and only its administrators can trigger the payout, with send. If a recipient's account has code that can't take the 2,300-gas stipend, the payout passes it over. Its share stays for the next round, and it can't claim it.

## Evidence

- [payout](https://etherscan.io/address/0x8214e74a944370cb2882751057f057b5fb08b439#code) is for administrators only; it pays the stored recipients in turn with sends, and a failed send is not recorded.
- [The contract](https://etherscan.io/address/0x8214e74a944370cb2882751057f057b5fb08b439#code) holds 0.0144 ETH. Its last payout stopped after 4,745 of 5,298 recipients; one more call would pay 0x8bad801b 0.000026 ETH.

## Reviewer notes

### Mechanism

insertRecipients, only for the full administrator, stores the list (line 296). payout fixes payValue at the start of a round and pays each recipient a set share of it (line 332), until the gas runs low; the next call goes on from payKeyIndex. A failed send is skipped without an event. What is left in the balance goes into the next round, shared among everyone.

At the block: balance 0.0144 ETH, payKeyIndex 4746, payValue 1.332 ETH. The shares are small. The simulated payee is 0x8bad801b50eb6cc5e031d4c1d4bbe8a42126c249 (no code), next in line, for 0.000026 ETH. Dormant: the last payout was in December 2018, and an administrator would have to call it again. The deployer, 0x98cb2272, still has full access.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim by a recipient: none.
- Ruled out: an owner withdrawal: none; ETH leaves only through payout.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes: its last payout stopped before the end of the list.
- 2026-12-24: #5021: confirmed by a second reader: the payout path, its sender and what a refusal leaves read again; every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
