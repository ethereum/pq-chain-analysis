---
id: proxy-7737d2af-rotate-signer-before-migrating
format: 2
title: Registration is signed by a stored admin that governance can replace
status: candidate
severity: INFORMATIONAL
justification: Registration needs a signature that recovers to a stored user admin; a governance-only call adds
  or removes admins.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7737d2afcd437a07dc8d58792344e76b4f8e93b6'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x7737d2afcd437a07dc8d58792344e76b4f8e93b6#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: impl
  call: '0x7737d2afcd437a07dc8d58792344e76b4f8e93b6'
  fn: implementation()(address)
  is: '0x4126cf347cD0D3Aa900041756329De4C319933B0'
  says: the proxy runs the implementation whose source is read
  for:
  - notes
- id: recover
  source: '0x4126cf347cd0d3aa900041756329de4c319933b0'
  file: Users.sol
  line: 119
  has: address signer = ecrecover(keyPairHash, v, r, s);
  says: register recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x4126cf347cd0d3aa900041756329de4c319933b0'
  file: Users.sol
  line: 120
  has: require(isUserAdmin(signer), "INVALID_SIGNATURE");
  says: the recovered signer must be a user admin
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4126cf347cd0d3aa900041756329de4c319933b0'
  file: Users.sol
  line: 77
  has: function registerUserAdmin(address newAdmin) external onlyGovernance() {
  says: adding an admin is behind onlyGovernance
  for:
  - justification
  - what
- id: guard
  source: '0x4126cf347cd0d3aa900041756329de4c319933b0'
  file: Governance.sol
  line: 72
  has: require(isGovernor(msg.sender), "ONLY_GOVERNANCE");
  says: onlyGovernance requires the caller to be a governor
  for:
  - justification
  - what
- id: grant
  logs: '0x7737d2afcd437a07dc8d58792344e76b4f8e93b6'
  topic: '0x7284e8b42a1333a4f23e858e513b3b28d2667a3531b7c1872cce3f7720a25046'
  from: 10463160
  to: 10463160
  count: 1
  has: e41bc166e36d89df4c0dcbf1e0b625f5623bb9df
  says: a user-admin-added event in block 10463160 names this address
  for:
  - what
- id: isadmin
  call: '0x7737d2afcd437a07dc8d58792344e76b4f8e93b6'
  fn: isUserAdmin(address)(bool)
  args:
  - '0xe41bc166e36d89df4c0dcbf1e0b625f5623bb9df'
  is: 'true'
  says: that address reads as a user admin at the block
  for:
  - justification
  - what
- id: admincode
  code: '0xe41bc166e36d89df4c0dcbf1e0b625f5623bb9df'
  is: empty
  says: that admin account has no code
  for:
  - what
- id: adminnonce
  nonce: '0xe41bc166e36d89df4c0dcbf1e0b625f5623bb9df'
  min: 37
  says: that admin account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7737d2af, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: none'
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Registration needs a signature that recovers to a stored user admin; a governance-only
    call adds or removes admins. (candidate); the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: register recovers via ecrecover and requires isUserAdmin (Users.sol:119-120); the grant-log admin reads true at the block with empty code; registerUserAdmin is onlyGovernance (Users.sol:77, Governance.sol:72)."
  claims: "64ae0d43f8e579bf0e07f36784bb26ab44777948a72254ecbf2462e2351e843c"
related: []
---

## What happens

Registration recovers a signer with ECDSA and requires it to be a registered user admin. The admin its grant log shows still reads as one, and that account has no code. Admins are added or removed by a governance-only call.

## Evidence

- [register](https://etherscan.io/address/0x4126cf347cd0d3aa900041756329de4c319933b0#code) recovers the signer and requires a user admin.

## Reviewer notes

### Mechanism

impl shows the proxy's implementation address. recover and require show the signer recovered from userAdminSignature must satisfy isUserAdmin. grant, isadmin, admincode and adminnonce read one admin and its account. setter and guard show who may change admins by the modifier line.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Who the governors are is not read here, so the card does not say who can call the setter: guard shows only the modifier's requirement.

### Questions

- Who holds governance on this address is not read (governor events are not scanned); the setter's reach is unknown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
