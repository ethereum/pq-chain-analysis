---
id: kpopclicknftsingle-c88deb76-rotate-signer-before-migrating
format: 2
title: Mint signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner account takes real code; an ADMIN_ROLE holder can replace the owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef'
  name: kpopclicknftsingle
  code: verified
  code_url: https://etherscan.io/address/0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc079f06499e0a0fccecda89da8aeaf698f6450b6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the owner with transferOwnership before the owner's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef'
  file: contracts/kpopclicknftsingle.sol
  line: 12
  has: contract kpopclicknftsingle is
  says: the contract is named kpopclicknftsingle
  for:
  - name
- id: mint
  source: '0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef'
  file: contracts/kpopclicknftsingle.sol
  line: 73
  has: function mint(
  says: mint takes a token URI, a royalty fee and a signature struct
  for:
  - evidence-1
  - what
- id: verify
  source: '0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef'
  file: contracts/kpopclicknftsingle.sol
  lines:
  - 141
  - 155
  has: owner ==
  says: the ecrecover result must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef'
  file: contracts/kpopclicknftsingle.sol
  lines:
  - 49
  - 51
  has: function transferOwnership(address newOwner)
  says: transferOwnership is guarded by onlyRole("ADMIN_ROLE")
  for:
  - action
  - justification
  - what
- id: role
  call: '0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e5f524f4c4500000000000000000000000000000000000000000000'
  - '0xc079f06499e0a0fccecda89da8aeaf698f6450b6'
  is: true
  says: the owner holds the ADMIN_ROLE role
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef'
  fn: owner()(address)
  is: '0xc079f06499e0a0fccecda89da8aeaf698f6450b6'
  says: the stored owner reads this address
  for:
  - action
  - what
- id: nocode
  code: '0xc079f06499e0a0fccecda89da8aeaf698f6450b6'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: nonce
  nonce: '0xc079f06499e0a0fccecda89da8aeaf698f6450b6'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: supply
  call: '0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef'
  fn: totalSupply()(uint256)
  is: 1
  says: the total supply reads 1
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc88deb76, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the owner account takes real code; an ADMIN_ROLE holder can
    replace the owner first. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by checks plus verified source: mint (line 82) calls verifySign, which requires owner == ecrecover (checks verify); transferOwnership (onlyRole ADMIN_ROLE, sets owner at line 60) with owner holding the role, owner() reads the no-code EOA with nonce 11, totalSupply 1. Used-nonce mapping is a stated open question of a candidate (rule 6)."
  claims: "462aa034fc3931e69fb07d2971d339aefe09e98d5b93707d9a18b07f29ffc69b"
related: []
---

## What happens

The mint function needs a signature that recovers to the stored owner address. The owner account has no code and has sent transactions; transferOwnership replaces it. The total supply reads 1.

## Evidence

- [mint](https://etherscan.io/address/0xc88deb76ea2ac3c3144132e0fe0e5856a4a692ef#code) checks the signature against the stored owner.

## Reviewer notes

### Mechanism

mint (check mint) calls the signature check, which compares the ecrecover result with the stored owner (check verify). transferOwnership replaces it and is guarded by the ADMIN_ROLE modifier (checks transfer, role).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The owner getter reads an address with no code (checks owner, nocode).

### Questions

- The used-nonce mapping that mint checks is private and was not read, so whether a signature can still be used is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
