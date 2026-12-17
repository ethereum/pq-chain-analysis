---
id: marketplace-45ff6f86-rotate-signer-before-migrating
format: 2
title: Marketplace purchase signature comes from a signer-role holder
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: purchase matches an ecrecover result to a role holder; grantRole and revokeRole
  change holders.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  name: Marketplace
  code: verified
  code_url: https://etherscan.io/address/0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  file: contracts/marketplace/Martketplace.sol
  line: 19
  has: contract Marketplace is AccessControl
  says: the contract is named Marketplace
  for:
  - name
  - what
- id: purchase-hdr
  source: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  file: contracts/marketplace/Martketplace.sol
  line: 260
  has: function purchase(
  says: the signed function is purchase
  for:
  - evidence-1
  - what
- id: purchase-role
  source: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  file: contracts/marketplace/Martketplace.sol
  line: 267
  has: hasRole(SIGNER_MARKETPLACE_ROLE, _getSigner(msg.sender, purchaseData, v, r, s))
  says: purchase asks whether the address recovered from the signature holds the signer role
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  file: contracts/marketplace/MarketplaceSignature.sol
  line: 106
  has: return ecrecover(digest, v, r, s);
  says: the address comes from ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role-decl
  source: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  file: contracts/marketplace/Martketplace.sol
  line: 48
  has: bytes32 public constant SIGNER_MARKETPLACE_ROLE = keccak256('SIGNER_MARKETPLACE_ROLE');
  says: the signer role is declared here
  for:
  - what
- id: role-id
  call: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  fn: SIGNER_MARKETPLACE_ROLE()(bytes32)
  is: '0x8854c89b53c45e2e1c16e6555edb6785bdc3cc0c64340db04f69379a6b3fb467'
  says: the signer role id
  for:
  - what
- id: grant-log
  logs: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x8854c89b53c45e2e1c16e6555edb6785bdc3cc0c64340db04f69379a6b3fb467'
  from: 16470056
  to: 16470056
  count: 1
  has: 00000000000000000000000024eb22634e29e266bc08c1a39a47373005acd17f
  says: the signer role was granted to 0x24eb22634e29e266bc08c1a39a47373005acd17f in block 16470056
  for:
  - what
- id: holder-role
  call: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8854c89b53c45e2e1c16e6555edb6785bdc3cc0c64340db04f69379a6b3fb467'
  - '0x24eb22634e29e266bc08c1a39a47373005acd17f'
  is: true
  says: that account holds the signer role at the block
  for:
  - what
- id: holder-code
  code: '0x24eb22634e29e266bc08c1a39a47373005acd17f'
  is: empty
  says: that account has no code
  for:
  - what
- id: holder-nonce
  nonce: '0x24eb22634e29e266bc08c1a39a47373005acd17f'
  is: 0
  says: that account has sent no transaction
  for:
  - what
- id: grant-hdr
  source: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  for:
  - justification
  - what
- id: revoke-hdr
  source: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole is guarded by the role's admin role
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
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
- who: r-0x45ff6f86, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A migration notice: purchase matches an ecrecover result to a role holder;
    grantRole and revokeRole change holders. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase (Martketplace.sol:267) passes the ecrecover result (MarketplaceSignature.sol:106) to hasRole; the granted holder has no code, nonce 0; grant/revoke use the role admin."
  claims: "5ba73db4db5a232d481972c01afbe3467e250fd2f9e0113ec5f09ad5249feba4"
related: []
---

## What happens

Marketplace's purchase recovers the signer with ecrecover and requires the recovered address to hold the signer role. An account that holds the role has no code and has sent no transaction. grantRole and revokeRole are guarded by the role's admin role.

## Evidence

- [purchase](https://etherscan.io/address/0x45ff6f86823af1f7fe4200eb16a0f3d54ed6eb7d#code) passes the recovered address to hasRole with the signer role.

## Reviewer notes

### Mechanism

purchase-hdr and purchase-role: purchase calls hasRole on the address that the signature gives; recover: that address comes from ecrecover; role-decl and role-id: the role is SIGNER_MARKETPLACE_ROLE, whose id the call returns; grant-log, holder-role, holder-code, holder-nonce: one account granted the role in one block holds it at the block, has no code and nonce 0; grant-hdr and revoke-hdr: the guard is the role's admin role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the selector 1626ba7e is absent from the runtime code.

### Questions

- Which mission ids exist: purchase requires a mission id the caller supplies, and missions is a private mapping, so whether any purchase can pass is not read.
- Who holds the admin role of the signer role at the block is not read, and the role's other holders are not listed: one grant log in one block was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
