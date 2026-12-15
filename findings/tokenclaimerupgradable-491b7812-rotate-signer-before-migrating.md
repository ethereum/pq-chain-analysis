---
id: tokenclaimerupgradable-491b7812-rotate-signer-before-migrating
format: 2
title: Claim signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop when the stored signer's account takes real code; an admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x491b78127886b76054a3c1ecf676c27a9920614e'
  name: TokenClaimerUpgradable
  code: verified
  code_url: https://etherscan.io/address/0x06bc1f0ddd1da6ae87c2bc25746f35e9e0c3d978#code
  proxy_of: '0x06bc1f0ddd1da6ae87c2bc25746f35e9e0c3d978'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbc394d380ebfa760349244fcf220eb68788640aa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x06bc1f0ddd1da6ae87c2bc25746f35e9e0c3d978'
  file: contracts/TokenClaimerUpgradable.sol
  lines:
  - 99
  - 108
  has: ECDSAUpgradeable.recover(digest, signature_)
  says: the claim modifier recovers the signature with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x06bc1f0ddd1da6ae87c2bc25746f35e9e0c3d978'
  file: contracts/TokenClaimerUpgradable.sol
  lines:
  - 70
  - 72
  has: function setSigner(address signer_) external onlyAdmin
  says: setSigner replaces the stored signer and is restricted by onlyAdmin
  for:
  - action
  - justification
- id: guard
  source: '0x06bc1f0ddd1da6ae87c2bc25746f35e9e0c3d978'
  file: contracts/AdminManagerUpgradable.sol
  lines:
  - 28
  - 31
  has: require(isAdmin(msg.sender), "Not an admin");
  says: onlyAdmin requires the caller to be marked admin
  for:
  - action
  - justification
- id: isadmin
  source: '0x06bc1f0ddd1da6ae87c2bc25746f35e9e0c3d978'
  file: contracts/AdminManagerUpgradable.sol
  lines:
  - 24
  - 26
  has: return _admins[account_];
  says: isAdmin reads the admin mapping
  for:
  - action
- id: name
  source: '0x06bc1f0ddd1da6ae87c2bc25746f35e9e0c3d978'
  file: contracts/TokenClaimerUpgradable.sol
  line: 12
  has: contract TokenClaimerUpgradable is
  says: the implementation's contract is named TokenClaimerUpgradable
  for:
  - name
- id: signer
  call: '0x491b78127886b76054a3c1ecf676c27a9920614e'
  fn: signer()(address)
  is: '0xf883f768177cED984bba5D10a74cc7f0F969746E'
  says: the proxy's stored signer
  for:
  - what
- id: nocode
  code: '0xf883f768177ced984bba5d10a74cc7f0f969746e'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: nonce
  nonce: '0xf883f768177ced984bba5d10a74cc7f0f969746e'
  is: 0
  says: the signer has sent no transaction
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
- who: r-0x491b7812, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims stop when the stored signer''s account takes real code; an admin
    can replace the signer first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa (TokenClaimerUpgradable.sol:99-108) recovers with ECDSA, no 1271 branch; setSigner onlyAdmin (70-72, guard 28-31); signer read via proxy has no code, nonce 0."
  claims: "19318737154c4855ba05c92e26a131ef803b6af11eaacb04304e9ff718045600"
related: []
---

## What happens

A claim goes through only if its signature recovers with ECDSA to the stored signer. The signer reads an address with no code that has sent no transactions.

## Evidence

- [The claim check](https://etherscan.io/address/0x06bc1f0ddd1da6ae87c2bc25746f35e9e0c3d978#code) recovers the signature with ECDSA and requires the stored signer.

## Reviewer notes

### Mechanism

ecdsa shows the signed-claim modifier recovering the signer from the signature and comparing it with the stored signer. setter and guard show setSigner restricted to accounts marked admin. signer, nocode and nonce show the current signer read through the proxy, its code and its nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ecdsa covers the whole modifier: it has no ERC-1271 branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
