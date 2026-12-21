---
id: mpcforwarder-591395a6-signed-shortcut-lost
format: 2
title: MpcForwarder refuses relayed calls signed by accounts with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a user who moves its account to real code, and only its calls relayed through this
  forwarder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x591395a654f194d99bcbbf9d93f7c432407f353e'
  name: MpcForwarder
  code: verified
  code_url: https://etherscan.io/address/0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24#code
  proxy_of: '0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1fc05979581037021929c197184ebef06605f919'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Warn users that once their account takes real code, this forwarder refuses their signed requests.
evidence_level: source
checks:
- id: relayer
  source: '0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24'
  file: src/metatx/MpcForwarder.sol
  line: 117
  has: function forward(MetaTx calldata req, bytes calldata sig) external payable onlyRolesOrOwner(RELAYER_ROLE)
  says: only the owner or a holder of the relayer role can submit a request
  for:
  - what
- id: ecdsa
  source: '0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24'
  file: src/metatx/MpcForwarder.sol
  line: 123
  has: address result = ECDSA.recover(_digest, sig);
  says: the request's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24'
  file: src/metatx/MpcForwarder.sol
  line: 125
  has: if (result != req.from) revert BadSignature();
  says: the recovered address must be the user named in the request
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call
  source: '0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24'
  file: src/metatx/MpcForwarder.sol
  lines:
  - 145
  - 160
  has: abi.encodePacked(req.data, req.from)
  says: the forwarder calls the target with the user's address appended, as an ERC-2771 relay
  for:
  - what
- id: upgrade
  source: '0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24'
  file: src/metatx/MpcForwarder.sol
  line: 195
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner { }
  says: an upgrade needs the owner
  for:
  - notes
- id: grant
  source: '0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24'
  file: node_modules/solady/src/auth/OwnableRoles.sol
  line: 207
  has: function grantRoles(address user, uint256 roles) public payable virtual onlyOwner
  says: roles are granted only by the owner
  for:
  - notes
- id: gas
  source: '0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 122
  - 124
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery gets all remaining gas, no fixed amount
  for:
  - notes
- id: owner
  call: '0x591395a654f194d99bcbbf9d93f7c432407f353e'
  fn: owner()(address)
  is: '0x1fc05979581037021929c197184ebef06605f919'
  says: the proxy is initialized and has an owner at the block
  for:
  - notes
- id: roles
  call: '0x591395a654f194d99bcbbf9d93f7c432407f353e'
  fn: rolesOf(address)(uint256)
  args:
  - '0x1fc05979581037021929c197184ebef06605f919'
  is: '3'
  says: the owner holds the manager and relayer roles
  for:
  - notes
- id: min-session
  call: '0x591395a654f194d99bcbbf9d93f7c432407f353e'
  fn: minimumSessionId()(uint256)
  is: '0'
  says: no session floor blocks requests at the block
  for:
  - notes
- id: owner-threshold
  call: '0x1fc05979581037021929c197184ebef06605f919'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - notes
- id: owner-code
  code: '0x1fc05979581037021929c197184ebef06605f919'
  is: contract
  says: the owner is a contract (a Safe proxy)
  for:
  - notes
- id: impl
  storage: '0x591395a654f194d99bcbbf9d93f7c432407f353e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000047fbbe68172ea3bf8e9fd9de9dfb390b825cbe24'
  says: the proxy runs the MpcForwarder implementation
  for:
  - notes
- id: no-recent
  logs: '0x591395a654f194d99bcbbf9d93f7c432407f353e'
  topic: '0xac109084a16600571a07d6fc621c60cab4deb542ae1680d3a10cd2a106e92370'
  from: 26437000
  to: 26438999
  count: 0
  says: no request was forwarded in the last 2,000 blocks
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
- who: r-591395a6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to signed-shortcut-lost (PQ-19), INFORMATIONAL, candidate: MpcForwarder proxy stores no signer,
    forward() recovers req.from; the user can still call the trusting token directly; refuter agrees'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: forward recovers ECDSA and requires result == req.from (MpcForwarder.sol:123-125), no ERC-1271; all 4 recipients trust it at the block and a direct call reaches their logic; no guard closes the path."
  claims: "6c2e88388b9b6efa409b5240c5159b95b991f27274fd84b898853b7f3940d142"
related: []
---

## What happens

This forwarder relays a user's call to another contract when its owner or a relayer submits a request the user signed with ECDSA. Once the user's account takes real code, its signature no longer recovers and the request is refused; an EIP-7702 delegation keeps working.

## Evidence

- [forward](https://etherscan.io/address/0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24#code) recovers the signer with ECDSA and refuses the request unless it is the user named in it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to MpcForwarder 0x47fbbe68172ea3bf8e9fd9de9dfb390b825cbe24. forward (lines 117-135) is callable only by the owner or an account with RELAYER_ROLE. It recovers the EIP-712 digest of the MetaTx with ECDSA.recover (line 123), which passes all remaining gas to the precompile, and reverts unless the result equals req.from (line 125); _execute (lines 137-173) then calls req.to with req.from appended (ERC-2771, line 145). The signer is the user named in the request, not a stored key: the roles, granted only by the owner, gate who may submit. Under EIP-8151 a req.from with real code no longer recovers, so its requests revert. At the block the owner is 0x1fc05979581037021929c197184ebef06605f919, a Safe with threshold 2, holding both roles (rolesOf = 3); minimumSessionId is 0, so no session floor closes the path; upgrades need the owner (line 195).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's claim of a stored signer to rotate: the roles only gate msg.sender of forward (line 117); the recovered address is compared with req.from (line 125), the user named in the request, so no MPC or signer key is stored.
- Ruled out: an ERC-1271 path for users with code: forward has none (lines 117-135).
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover passes gas() to the precompile; req.gas limits only the inner call to req.to.
- Ruled out: the address unused: the proxy is initialized; owner() answers 0x1fc05979581037021929c197184ebef06605f919 at the block; its implementation is a separate row, removed as not used alone.
- Ruled out: recent use: no Forwarded events in blocks 26,437,000 to 26,438,999, so recent use is not shown either way.
- Ruled out: a sibling deployment: 0x16d2eb2c9a41d0bcca0317fd4f3b99cc651f2e98 runs another MpcForwarder build and has its own card.

### Questions

- Which recipient contracts trust this forwarder (isTrustedForwarder), and does each accept the same call directly from the user (PQ-19) or only through the forwarder (PQ-16 or PQ-21)? Needs the Forwarded logs of 0x591395a654f194d99bcbbf9d93f7c432407f353e over its life to list the req.to addresses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
