---
id: tokencollection-b6704dd5-rotate-signer-before-migrating
format: 2
title: Owner key behind redeem signatures must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Redeem signatures count only while the owner key recovers; the owner can hand ownership over first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6704dd58fff8db60619a72d79bf074d59889e6f'
  name: TokenCollection
  code: verified
  code_url: https://etherscan.io/address/0xe91e96eabaf07e7794be56fdb235ad323f13e5dc#code
  proxy_of: '0xe91e96eabaf07e7794be56fdb235ad323f13e5dc'
  copies: 119
  family: 593ad07f4923cb06e7f0643968fc8e7c
  upgradeable: 'no'
  admin: '0xc7571bad16ae2a2fb43f92b684a977d098f033b2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new account before the owner account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe91e96eabaf07e7794be56fdb235ad323f13e5dc'
  file: contracts/TokenCollection.sol
  line: 70
  has: .recover(signature) == owner(),
  says: the recovered address is compared to owner()
  for:
  - evidence-1
  - justification
  - what
- id: redeem1
  source: '0xe91e96eabaf07e7794be56fdb235ad323f13e5dc'
  file: contracts/TokenCollection.sol
  line: 143
  has: public payable onlyRedeemable(redeemableId, numberOfTokens, signature)
  says: the first redeem function uses the signature modifier
  for:
  - what
- id: redeem2
  source: '0xe91e96eabaf07e7794be56fdb235ad323f13e5dc'
  file: contracts/TokenCollection.sol
  line: 155
  has: public payable onlyRedeemable(redeemableId, numberOfTokens, signature)
  says: the second redeem function uses the signature modifier
  for:
  - what
- id: owner
  call: '0xb6704dd58fff8db60619a72d79bf074d59889e6f'
  fn: owner()(address)
  is: '0xC7571bad16AE2a2fB43f92B684A977d098F033b2'
  says: the owner is this account
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xc7571bad16ae2a2fb43f92b684a977d098f033b2'
  is: empty
  says: the owner account has no code
  for:
  - action
  - what
- id: total
  call: '0xb6704dd58fff8db60619a72d79bf074d59889e6f'
  fn: totalRedeemables()(uint256)
  is: '0'
  says: no redeemable has been created
  for:
  - what
- id: active
  source: '0xe91e96eabaf07e7794be56fdb235ad323f13e5dc'
  file: contracts/TokenCollection.sol
  line: 52
  has: 'require(redeemable.active, "Not valid: 1");'
  says: the signature modifier requires an active redeemable first
  for:
  - what
- id: create
  source: '0xe91e96eabaf07e7794be56fdb235ad323f13e5dc'
  file: contracts/TokenCollection.sol
  line: 97
  has: ) public onlyOwner {
  says: the function that follows (createRedeemable, line 91) is owner-only
  for:
  - what
- id: transfer
  source: '0xe91e96eabaf07e7794be56fdb235ad323f13e5dc'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 68
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership is owner-only
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0xe91e96eabaf07e7794be56fdb235ad323f13e5dc'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 49
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb6704dd5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: redeem signatures are compared with ECDSA only against owner() (no ERC-1271
    branch), which has no code; the owner can transfer ownership; redeeming is dormant (no redeemable exists); refuter
    agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyRedeemable (TokenCollection.sol:70) accepts only a signature recovering to owner(), an EOA at the block; totalRedeemables is 0 so dormant; transferOwnership is onlyOwner."
  claims: "bc5a75ea939913aea6b6f41522ceaa3e5b0327394a8b7e5d743cbc6689efe011"
related: []
---

## What happens

Redeeming needs a signature that recovers to the contract's owner, and the owner can only act through that key. If the owner account moves to real code, those signatures stop counting. No redeemable exists at the block, so redeeming is dormant; the owner can create one.

## Evidence

- [The redeem check](https://etherscan.io/address/0xe91e96eabaf07e7794be56fdb235ad323f13e5dc#code) recovers the signature and compares it to owner().
- [transferOwnership](https://etherscan.io/address/0xe91e96eabaf07e7794be56fdb235ad323f13e5dc#code) is restricted to the current owner.

## Reviewer notes

### Mechanism

recover: the signature is recovered and compared to owner(), with no other branch. redeem1 and redeem2: both redeem functions use that modifier. owner, ownercode: the owner read is an account with no code. total, active: no redeemable exists, so redeeming is dormant. create: only the owner creates one. transfer, guard: the owner can hand ownership over.

### Checks

- Header facts: this address alone, at block 26,438,999; 119 addresses run this code.
- Ruled out: recover shows the signature is compared to owner() directly, with no further branch in the modifier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
