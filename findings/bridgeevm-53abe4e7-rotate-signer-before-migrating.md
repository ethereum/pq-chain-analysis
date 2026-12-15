---
id: bridgeevm-53abe4e7-rotate-signer-before-migrating
format: 2
title: Operator-role signing keys must be rotated before their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures of an operator-role holder stop counting once its account takes real code, so the role
  moves first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53abe4e79bcbe4e45f7e5be844859b407182d1a2'
  name: BridgeEVM
  code: verified
  code_url: https://etherscan.io/address/0xbfd5f56ca0287e551f12a2c066f40e29ae6b1cff#code
  proxy_of: '0xbfd5f56ca0287e551f12a2c066f40e29ae6b1cff'
  copies: 2
  family: f4e7ee0f60af569579f20f2494ba2d53
  upgradeable: 'yes'
  admin: '0xb338c3f8514cc5ad7cb7af14cd8e0e7718f768a1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the operator role to a new key and revoke it from the old one before that key's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xbfd5f56ca0287e551f12a2c066f40e29ae6b1cff'
  file: contracts/Bridge.sol
  lines:
  - 158
  - 177
  has: ECDSA.recover(digest, signature)
  says: receiveTokens recovers the signature with ECDSA and requires the operator role
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xbfd5f56ca0287e551f12a2c066f40e29ae6b1cff'
  file: contracts/Bridge.sol
  line: 21
  has: OPERATOR_ROLE = keccak256("OPERATOR_ROLE")
  says: names the operator role
  for:
  - action
  - what
- id: name
  source: '0xbfd5f56ca0287e551f12a2c066f40e29ae6b1cff'
  file: contracts/BridgeEVM.sol
  line: 6
  has: contract BridgeEVM is Bridge
  says: the implementation is BridgeEVM
  for:
  - name
- id: impl
  storage: '0x53abe4e79bcbe4e45f7e5be844859b407182d1a2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bfd5f56ca0287e551f12a2c066f40e29ae6b1cff'
  says: the EIP-1967 slot names the implementation
  for:
  - proxy_of
- id: admin
  storage: '0x53abe4e79bcbe4e45f7e5be844859b407182d1a2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b338c3f8514cc5ad7cb7af14cd8e0e7718f768a1'
  says: the EIP-1967 admin slot names the admin
  for:
  - admin
  - upgradeable
- id: paused
  call: '0x53abe4e79bcbe4e45f7e5be844859b407182d1a2'
  fn: paused()(bool)
  is: 'true'
  says: paused reads true
  for:
  - what
- id: grant
  source: '0xbfd5f56ca0287e551f12a2c066f40e29ae6b1cff'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: grantRole needs the admin of the role
  for:
  - action
- id: revoke
  source: '0xbfd5f56ca0287e551f12a2c066f40e29ae6b1cff'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: revokeRole needs the admin of the role
  for:
  - action
- id: log
  logs: '0x53abe4e79bcbe4e45f7e5be844859b407182d1a2'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x000000000000000000000000c40e7e4946b626fa4da103b1aef98cc61cd25529'
  from: 19827192
  to: 19827192
  count: 1
  says: RoleGranted logged the operator role to this account in this block
  for:
  - what
- id: held
  call: '0x53abe4e79bcbe4e45f7e5be844859b407182d1a2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xc40e7e4946b626fa4da103b1aef98cc61cd25529'
  is: 'true'
  says: that account holds the operator role at the block
  for:
  - justification
  - what
- id: hcode
  code: '0xc40e7e4946b626fa4da103b1aef98cc61cd25529'
  is: empty
  says: the holder holds no code
  for:
  - what
- id: hnonce
  nonce: '0xc40e7e4946b626fa4da103b1aef98cc61cd25529'
  is: 0
  says: the holder has sent no transaction
  for:
  - what
- id: pausereq
  source: '0xbfd5f56ca0287e551f12a2c066f40e29ae6b1cff'
  file: contracts/Bridge.sol
  line: 158
  has: public virtual whenNotPaused
  says: receiveTokens requires the contract not paused
  for:
  - what
- id: unpause
  source: '0xbfd5f56ca0287e551f12a2c066f40e29ae6b1cff'
  file: contracts/Bridge.sol
  line: 269
  has: function unpause() external onlyRole(DEFAULT_ADMIN_ROLE)
  says: unpause needs the default admin role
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
- who: r-0x53abe4e7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the role admin (DEFAULT_ADMIN_ROLE holder) is not read; card must name who can grant/revoke
    or move it to Questions as a candidate; what-2: paused is stated but who can unpause is not; the card must say
    the path is dormant and that only the admin role can reopen it, with that holder read (the card was edited after
    this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate: an operator-role holder read with a RoleGranted log and hasRole
    signs; paused() reads true; the first refuter''s wording objections (who holds the admin role is not read; the
    paused state to be stated) were fixed by the author after that answer, so no new refuter was run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveTokens (Bridge.sol:158-177) requires hasRole(OPERATOR_ROLE, ECDSA.recover(...)) with no other branch; paused() true, unpause admin-only, holder has no code/nonce 0, all read."
  claims: "06e22d36c01270b899a01e5f8900c8c08631899bef5188e7d401c95ebee66264"
related: []
---

## What happens

A transfer is accepted only if its signature recovers with ECDSA to an operator-role holder. paused() reads true; receiveTokens requires not paused, and unpause needs the default admin role. A logged holder of that role has no code and has sent no transaction; real code would stop its signatures.

## Evidence

- [receiveTokens](https://etherscan.io/address/0x53abe4e79bcbe4e45f7e5be844859b407182d1a2#code) recovers the signature with ECDSA and requires the operator role.

## Reviewer notes

### Mechanism

recover shows the whole receiveTokens body; role names the role; log, held, hcode and hnonce read one holder; grant and revoke show the guard lines of the role setters; paused, pausereq and unpause read the pause state.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: recover shows the full function body has no ERC-1271 branch.

### Questions

- Who holds the default admin role, which guards grantRole, revokeRole and unpause, is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
