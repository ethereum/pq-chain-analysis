---
id: coa-8854b8d5-rotate-signer-before-migrating
format: 2
title: 'COA: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nobody holds the creator role, so signed creation is closed; if the admin grants it, a creator with code is refused.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  name: COA
  code: verified
  code_url: https://etherscan.io/address/0x8854b8d59de14964727fa28cd60808532a9c6b4b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff55549a3ceea32fba4794bf1a649a2363fcda53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  file: contracts/AccessExtension.sol
  line: 126
  has: ).toEthSignedMessageHash().recover(signature_);
  says: _checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  file: contracts/AccessExtension.sol
  line: 128
  has: if (!hasRole(CREATE_ROLE, signer) || signer != identity_.authority) {
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: one-grant
  logs: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 16724830
  count: 1
  says: The contract emitted one RoleGranted from its deployment to the block
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: grant-is-admin
  logs: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 16724830
  count: 1
  says: That one grant is the default admin role, so the creator role was never granted
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: no-identity
  call: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  fn: getLatestID()(uint256)
  is: 0
  says: No token was ever minted, so no identity exists
  for:
  - what
  - notes
- id: identity-gate
  source: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  file: contracts/TokenExtension.sol
  lines:
  - 32
  - 35
  has: revert IdentityDoesNotExist(tokenId_);
  says: createCertificate, the other signed function, runs only for an existing identity
  for:
  - what
  - notes
- id: add-creator
  source: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  file: contracts/AccessExtension.sol
  line: 31
  has: function addCreator(address newCreater_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: The default admin can grant the creator role
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: admin-role
  call: '0x8854b8d59de14964727fa28cd60808532a9c6b4b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xff55549a3ceea32fba4794bf1a649a2363fcda53'
  is: true
  says: The deployer holds the default admin role
  for:
  - evidence-3
  - notes
- id: admin-code
  code: '0xff55549a3ceea32fba4794bf1a649a2363fcda53'
  is: empty
  says: The admin is an account without code
  for:
  - evidence-3
  - notes
- id: admin-active
  nonce: '0xff55549a3ceea32fba4794bf1a649a2363fcda53'
  min: 1
  says: The admin has sent transactions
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _checkSignature (AccessExtension.sol:126-128) is ECDSA-only and requires CREATE_ROLE; no 1271 selector; grantRole exists and admin 0xff55\u2026da53 (EOA) holds DEFAULT_ADMIN_ROLE, CREATE_ROLE's admin."
  claims: "7e605b90ab90bdc6a1b1156f69fc05602894ae89bd6c650f2590597644cb5d94"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature (AccessExtension.sol:126-128) is ECDSA-only with no 1271 selector; only RoleGranted is admin, getLatestID 0; EOA admin can addCreator, so not closed for good"
  claims: "3877bb40e074cff2affe76872f678e104501ae7f00616973b344ebf4de6f6d20"
related: []
---

## What happens

COA's signed creation is closed: creating an identity needs a signature from a holder of its creator role, and nobody has ever held it; certificates need an identity, and none exists. The admin can grant the role; then a creator whose account takes real code is refused. EIP-7702 delegations work.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x8854b8d59de14964727fa28cd60808532a9c6b4b#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [addCreator and grantRole](https://etherscan.io/address/0x8854b8d59de14964727fa28cd60808532a9c6b4b#code) grant the creator role; only the default admin can call them.
- The only role ever granted is the admin role, to the deployer [0xff55…da53](https://etherscan.io/address/0xff55549a3ceea32fba4794bf1a649a2363fcda53), an account without code.

## Reviewer notes

### Mechanism

_checkSignature (contracts/AccessExtension.sol, line 114) recovers a signer on line 126 and tests it on line 128 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: from its deployment (block 16,724,830) to the block the contract emitted one RoleGranted, the default admin role to the deployer, so no address holds the creator role that createIdentity's check (line 128) needs; getLatestID() is 0, so no identity exists and createCertificate (TokenExtension.sol, line 32) reverts too. The deployer holds the admin role, has no code and has sent transactions; it can grant the creator role with addCreator (AccessExtension.sol, line 31), so the path is not closed for good. Read for task #570 (the logs by the lead, re-run here as checks).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that nobody has ever held the creator role and no identity exists, and that the admin can grant the role; migration notice and rating stand.
