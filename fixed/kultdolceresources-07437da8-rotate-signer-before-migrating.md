---
id: kultdolceresources-07437da8-rotate-signer-before-migrating
format: 2
title: Minter signer key must rotate before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from a minter that moves to real code stop counting; the admin role holder can grant the
  role to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  name: KultDolceResources
  code: verified
  code_url: https://etherscan.io/address/0x07437da8bb2144aa4d1060b7669ea155e427990b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa799db913c4f10762d9c45d17afad3e36be7989e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a new key with grantRole before the current minter's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  file: contracts/KultDolceResources.sol
  line: 15
  has: contract KultDolceResources is
  says: the contract is named KultDolceResources
  for:
  - name
- id: ecdsa
  source: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  file: contracts/KultDolceResources.sol
  lines:
  - 116
  - 169
  has: address recoveredSigner = ECDSA.recover(typedHash, v, r, s);
  says: claimBatch recovers the signer with ECDSA and requires it to equal the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  file: contracts/KultDolceResources.sol
  line: 128
  has: require(hasRole(MINTER_ROLE, signer), "MINTER_NOT_ALLOWED");
  says: the signer argument must hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole needs the role's admin role
  for:
  - action
  - justification
- id: radmin
  call: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is the zero role
  for:
  - action
- id: owner
  call: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  fn: owner()(address)
  is: '0xA799dB913C4F10762d9C45D17AFad3e36BE7989E'
  says: the owner at the block
  for:
  - what
- id: hasminter
  call: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xa799db913c4f10762d9c45d17afad3e36be7989e'
  is: true
  says: the owner holds the minter role
  for:
  - what
- id: admin
  call: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa799db913c4f10762d9c45d17afad3e36be7989e'
  is: true
  says: the owner holds the zero role, the minter role's admin
  for:
  - action
  - justification
- id: gadmin
  call: '0x07437da8bb2144aa4d1060b7669ea155e427990b'
  fn: MINTER_ROLE()(bytes32)
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: the minter role id read here is the one checked above
  for:
  - action
  - justification
- id: ocode
  code: '0xa799db913c4f10762d9c45d17afad3e36be7989e'
  is: empty
  says: the owner address holds no code
  for:
  - what
- id: onc
  nonce: '0xa799db913c4f10762d9c45d17afad3e36be7989e'
  is: 117
  says: the owner has sent 117 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x07437da8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from a minter that moves to real code stop counting; the admin
    role holder can grant the role to another key.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimBatch requires hasRole(MINTER_ROLE, signer) (line 128) then ECDSA.recover == signer (116-169); owner holds minter and zero (admin) role, no code; grantRole is onlyRole(getRoleAdmin)."
  claims: "618267549dd7057875bae41db2c3e3804523b97732e19881b4b5cd856d2e1f3b"
related: []
---

## What happens

claimBatch mints tokens when a signer holding the minter role signs it with ECDSA. The owner holds that role and has no code today. If it moves to real code, its signatures stop counting.

## Evidence

- [claimBatch](https://etherscan.io/address/0x07437da8bb2144aa4d1060b7669ea155e427990b#code) requires the signer to hold the minter role, then recovers it with ECDSA.

## Reviewer notes

### Mechanism

ecdsa: claimBatch (lines 116-169) recovers the signer with ECDSA.recover and compares it to the signer argument. guard: that argument must hold the minter role. owner, hasminter, ocode, onc: the owner holds the role, has no code and has sent transactions. grant, gadmin, radmin, admin: grantRole needs the role's admin role, which is the default admin role, which the owner holds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ecdsa: the whole function (lines 116-169) recovers with ECDSA.recover and has an INVALID_SIGNATURE require; no ERC-1271 call appears in those lines.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
