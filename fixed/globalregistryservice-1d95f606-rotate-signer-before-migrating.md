---
id: globalregistryservice-1d95f606-rotate-signer-before-migrating
format: 2
title: GlobalRegistryService operator must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed calls work until the operator account takes real code; the admin can replace the operator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d95f6064f2aa53d6b1c0eab826aeecc303e8c75'
  name: GlobalRegistryService
  code: verified
  code_url: https://etherscan.io/address/0x3b1a5da88b7819f40092ba8707a3cd8b9bc5cb56#code
  proxy_of: '0x3b1a5da88b7819f40092ba8707a3cd8b9bc5cb56'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Add a new operator with addOperator and revoke the old one before the operator account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3b1a5da88b7819f40092ba8707a3cd8b9bc5cb56'
  file: contracts/registry/GlobalRegistryService.sol
  line: 336
  has: address signer = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: noerc
  source: '0x3b1a5da88b7819f40092ba8707a3cd8b9bc5cb56'
  file: contracts/registry/GlobalRegistryService.sol
  line: 339
  has: if (!isOperator(signer)) {
  says: the recovered address is checked only against the operator role
  for:
  - notes
- id: rotate
  source: '0x3b1a5da88b7819f40092ba8707a3cd8b9bc5cb56'
  file: contracts/registry/GlobalRegistryService.sol
  lines:
  - 87
  - 89
  has: function addOperator(
  says: addOperator is restricted to the admin role
  for:
  - action
  - justification
- id: deadline
  source: '0x3b1a5da88b7819f40092ba8707a3cd8b9bc5cb56'
  file: contracts/registry/GlobalRegistryService.sol
  line: 332
  has: if (txData.deadline < block.timestamp) {
  says: a signed call past its deadline reverts
  for:
  - notes
- id: paused
  call: '0x1d95f6064f2aa53d6b1c0eab826aeecc303e8c75'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: isop
  call: '0x1d95f6064f2aa53d6b1c0eab826aeecc303e8c75'
  fn: isOperator(address)(bool)
  args:
  - '0x9262b7c7ffc6c404f0b10206608daaf7b8b46e6c'
  is: true
  says: this account holds the operator role
  for:
  - evidence-1
  - justification
  - what
- id: opcode
  code: '0x9262b7c7ffc6c404f0b10206608daaf7b8b46e6c'
  is: empty
  says: the operator account has no code
  for:
  - what
- id: opnonce
  nonce: '0x9262b7c7ffc6c404f0b10206608daaf7b8b46e6c'
  is: 0
  says: the operator account has sent no transaction
  for:
  - what
- id: admin
  call: '0x1d95f6064f2aa53d6b1c0eab826aeecc303e8c75'
  fn: isAdmin(address)(bool)
  args:
  - '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: true
  says: this account holds the admin role
  for:
  - action
- id: admincode
  code: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
  is: empty
  says: the admin account has no code
  for:
  - action
- id: revoke
  source: '0x3b1a5da88b7819f40092ba8707a3cd8b9bc5cb56'
  file: contracts/registry/GlobalRegistryService.sol
  line: 105
  has: function revokeOperator(address account) external override addressNotZero(account) onlyRole(DEFAULT_ADMIN_ROLE)
    {
  says: revokeOperator is restricted to the admin role
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1d95f606, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-64, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy whose executePreApprovedTransaction recovers an ECDSA signature and accepts it only from
    an operator-role account; the operator read has no code and has sent no transaction; the card says only ''an
    operator account'' (no check shows it is the only one). Admin-only addOperator and revokeOperator (source lines
    87-89 and 105). Not paused. PQ-17, INFORMATIONAL (was LOW). Reader correction after the reviewer''s rejection
    (unproven): added the source check on revokeOperator that ''revoke the old one'' needs; the refuter agreed on
    the draft before that edit, with no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 328-339 of GlobalRegistryService.sol: executePreApprovedTransaction is whenNotPaused, ECDSA.recover then reverts unless isOperator(signer); paused false, operator has no code; add/revokeOperator admin-only."
  claims: "ec432ffb07ed8b151e85d59d3f41d99643b7044d5c24d79645683c6846210524"
related: []
---

## What happens

executePreApprovedTransaction recovers an ECDSA signature and accepts it only from an account holding the operator role. It is not paused, and an operator account has no real code and has sent no transaction. If that account moves to real code, its signatures stop counting.

## Evidence

- [executePreApprovedTransaction](https://etherscan.io/address/0x1d95f6064f2aa53d6b1c0eab826aeecc303e8c75#code) recovers the signer and reverts unless it is an operator.

## Reviewer notes

### Mechanism

ecdsa: the recovered signer is compared with the operator role; no ERC-1271 call in the same function (noerc). rotate: addOperator is admin-only; revoke: revokeOperator is admin-only. admin, admincode: the admin account has no real code. paused: not paused. opcode, opnonce: the operator has no real code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: noerc: the function has no ERC-1271 path for signers with real code.
- Ruled out: deadline: the signed call must not be past its deadline (deadline check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
