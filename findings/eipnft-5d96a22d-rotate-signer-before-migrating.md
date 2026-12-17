---
id: eipnft-5d96a22d-rotate-signer-before-migrating
format: 2
title: The mint authorisation key must be rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: The recovered address must equal owner(); transferOwnership can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  name: EIPNFT
  code: verified
  code_url: https://etherscan.io/address/0x5d96a22daae62e6c18dcdc32b5c102c317a0187a#code
  copies: 1
  admin: '0x5fd2d59dec52b6ace1b5bfe3f77dd2194ad8a270'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a new key before the owner's account takes real code.
evidence_level: source
checks:
- id: mint-header
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 1495
  has: function authenticatedMint(
  says: authenticatedMint is a public function that takes an authorisation signature
  for:
  - what
- id: calls-verify
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 1504
  has: verifyMint(_eipNumber, _maxMints, _authorAddress, _dateCreated, _eipDescription, _authSignature)
  says: authenticatedMint calls verifyMint with the signature
  for:
  - what
- id: verify-header
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 1542
  has: function verifyMint(
  says: verifyMint is declared here
  for:
  - evidence-1
  - what
- id: verify-body
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  lines:
  - 1542
  - 1564
  has: ECDSA.recover(
  says: verifyMint recovers an address from the signature with ECDSA and returns its comparison with owner
  for:
  - what
- id: compare
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 1563
  has: ) == owner;
  says: the recovered address is compared with the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 238
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recovery calls ecrecover
  for:
  - what
- id: owner-decl
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 1459
  has: address public owner;
  says: the owner is a stored address
  for:
  - notes
- id: transfer-header
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 1605
  has: function transferOwnership(
  says: transferOwnership is declared here
  for:
  - action
  - what
- id: transfer-guard
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 1606
  has: require(owner == msg.sender, "Unauthorized");
  says: transferOwnership requires the caller to be the owner
  for:
  - action
  - justification
  - what
- id: name-decl
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 1453
  has: contract EIPNFT is IERC2981, ERC721 {
  says: the contract declaration
  for:
  - name
- id: owner
  call: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  fn: owner()(address)
  is: '0x5fd2d59dec52b6ace1b5bfe3f77dd2194ad8a270'
  says: owner() returns this address
  for:
  - what
- id: owner-code
  code: '0x5fd2d59dec52b6ace1b5bfe3f77dd2194ad8a270'
  is: empty
  says: the owner account holds no code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x5fd2d59dec52b6ace1b5bfe3f77dd2194ad8a270'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: guard-revert
  call: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Unauthorized
  says: transferOwnership called by another account reverts with Unauthorized
  for:
  - action
  - what
- id: guard-ok
  call: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  from: '0x5fd2d59dec52b6ace1b5bfe3f77dd2194ad8a270'
  reverts: false
  says: the same call from the owner does not revert
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000002'
  for:
  - action
  - what
- id: assign
  source: '0x5d96a22daae62e6c18dcdc32b5c102c317a0187a'
  file: EIPNFT.sol
  line: 1608
  has: owner = newOwner;
  says: transferOwnership assigns newOwner to owner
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
- who: r-0x5d96a22d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The recovered address must equal owner(); transferOwnership can replace
    it. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyMint compares the ECDSA-recovered address with owner(); owner has no code, nonce 4; transferOwnership is owner-guarded. Open flag questions stay a candidate."
  claims: "fdd01f9b8cdb3b61503be1c5344dccc24d6d9d67ceaec4d73ca155c70b576c4f"
related: []
---

## What happens

authenticatedMint calls verifyMint, which compares the address recovered with ECDSA with owner(). owner() returns an address with no code that has sent transactions. transferOwnership replaces the owner when the owner calls it.

## Evidence

- [verifyMint](https://etherscan.io/address/0x5d96a22daae62e6c18dcdc32b5c102c317a0187a#code) compares the recovered address with owner.

## Reviewer notes

### Mechanism

calls-verify, verify-body, compare and ecrecover show the signed path; owner and owner-code show the compared address; transfer-guard, guard-revert and guard-ok show the setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: verify-body reads the whole verifyMint function: it holds the recovery and the comparison with owner.

### Questions

- Whether minting is open for a given EIP number depends on a per-EIP completion flag and on the caller passed as author; neither was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
