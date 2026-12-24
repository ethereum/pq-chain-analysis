---
id: kingoftheetherthrone-a9d160e3-stipend-locked-payout
format: 2
title: 'KingOfTheEtherThrone pays a monarch only by a send its successor triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'The next claim pays the old monarch by unchecked send; a coded one loses its compensation, which stays inside.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa9d160e32ad37ac6f2b8231e4efe14d35abb576e"
  name: "KingOfTheEtherThrone"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9d160e32ad37ac6f2b8231e4efe14d35abb576e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 547
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a monarch''s account free of code that can''t take 2,300 gas until it is replaced and paid; no other function pays it.'
evidence_level: source
checks:
- id: record
  source: '0xa9d160e32ad37ac6f2b8231e4efe14d35abb576e'
  file: KingOfTheEtherThrone.sol
  line: 126
  has: 'msg.sender,'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xa9d160e32ad37ac6f2b8231e4efe14d35abb576e'
  file: KingOfTheEtherThrone.sol
  line: 117
  has: 'currentMonarch.etherAddress.send(compensation);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73fe159b1852a4450ba4bd9c2630dbea72c9b8cd6531611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000001b02461a712d789873a9d160e32ad37ac6f2b8231e4efe14d35abb576e5af161200052611fe05173fe159b1852a4450ba4bd9c2630dbea72c9b8cd653103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000001abd218ff00bbc82'
  says: 'a third party''s claim pays the old monarch 1.9267 ETH'
  for: [evidence-1, evidence-2, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73fe159b1852a4450ba4bd9c2630dbea72c9b8cd6531611fe0525f5f6100005f7f0000000000000000000000000000000000000000000000001b02461a712d789873a9d160e32ad37ac6f2b8231e4efe14d35abb576e5af161200052611fe05173fe159b1852a4450ba4bd9c2630dbea72c9b8cd653103612020526040612000f3'
    '0xfe159b1852a4450ba4bd9c2630dbea72c9b8cd65':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, evidence-2, justification, what, action]
- id: price
  call: '0xa9d160e32ad37ac6f2b8231e4efe14d35abb576e'
  fn: currentClaimPrice()(uint256)
  is: 1946195068359375000
  says: 'the claim price is 1.9462 ETH'
  for: [evidence-2, notes]
- id: monarch-code
  code: '0xfe159b1852a4450ba4bd9c2630dbea72c9b8cd65'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: commission
  storage: '0xa9d160e32ad37ac6f2b8231e4efe14d35abb576e'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000013abe8c0a73842c'
  says: 'the wizard''s accumulated commission is 0.0886 ETH'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa9d160e32ad37ac6f2b8231e4efe14d35abb576e']
  is: 364593823242187500
  says: 'the contract holds 0.3646 ETH'
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimThrone pays the old monarch by unchecked send and replaces it either way, the unpaid compensation unreachable; checks pass at block 26,660,000."
  claims: "d86c0ba1edabebd3acb3c8a9e9a3ee592cd9366b2a9eb1d3c6187a29318027d4"
related: []
---

## What happens

KingOfTheEtherThrone sells a throne at a rising price and sends the old monarch almost all of what the next one pays. A monarch whose account has code that can't take the 2,300-gas stipend is replaced anyway, and its compensation stays in the contract.

## Evidence

- [claimThrone](https://etherscan.io/address/0xa9d160e32ad37ac6f2b8231e4efe14d35abb576e#code) sends the old monarch its compensation with an unchecked send in the new monarch's transaction and replaces it either way.
- The monarch, [0xfe159b18](https://etherscan.io/address/0xfe159b1852a4450ba4bd9c2630dbea72c9b8cd65), is due 1.9267 ETH when someone claims the throne for 1.9462 ETH.

## Reviewer notes

### Mechanism

claimThrone(string) (also the fallback) keeps a commission, sends the rest of the claim price to currentMonarch by send (line 117) without checking the result, and stores msg.sender as the new monarch (line 126). A send to an account whose code needs more than 2,300 gas fails, the claim succeeds, and the compensation stays in the contract, where no function reaches it: sweepCommission() pays the wizard only accumulatedWizardPayments.

At the block: monarch 0xfe159b18 (no code), claim price 1.9462 ETH, balance 0.3646 ETH, which is commission and earlier leftovers. Claiming is open to anyone. The monarch can claim its own throne, but only by paying for it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner rescue: sweepCommission pays only the counted commission, to the wizard.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
