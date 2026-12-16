---
id: niftyforwarder-a10fb482-rotate-signer-before-migrating
format: 2
title: Relay refuses signer 0x5323's requests once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for signer 0x5323…a391 if its account takes real code; the admin can grant the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  name: NiftyForwarder
  code: verified
  code_url: https://etherscan.io/address/0xa10fb482873638af1e9034b1c29e16d1812f0c50#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the SIGNER role to a new key with grantRole, and revoke 0x5323…a391, before that key's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  file: contracts/utils/Forwarder.sol
  lines:
  - 33
  - 36
  has: hashForwardRequest(req).toEthSignedMessageHash().recover(sig);
  says: verify recovers the request's signer with ECDSA and returns whether it holds the SIGNER role
  for:
  - evidence-1
  - justification
  - what
- id: notpaused
  source: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  file: contracts/utils/Forwarder.sol
  lines:
  - 46
  - 53
  has: if (!verify(req, signature)) revert InvalidSignature();
  says: execute runs only when not paused and reverts unless verify passes
  for:
  - evidence-1
  - what
- id: paused
  call: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  fn: paused()(bool)
  is: false
  says: the relay is not paused at the block
  for:
  - what
- id: signerrole
  call: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  is: true
  says: 0x53232f…a391 holds the SIGNER role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x53232f9a89cde9032491a4dd70ecb60edb8aa391'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: granttx
  tx: '0xda7b01110cb86e6aca06012a024e413b750fa5d8825759b1a0eb880e2a1f2265'
  to: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  ok: true
  says: the deployer's grantRole of SIGNER to 0x53232f…a391 succeeded
  for:
  - evidence-2
- id: adminrole
  call: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  is: true
  says: the deployer holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers the SIGNER role
  for:
  - notes
- id: admincode
  code: '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
  - justification
- id: adminnonce
  nonce: '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  min: 205
  says: the admin account has sent transactions
  for:
  - notes
- id: grant
  source: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 129
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant SIGNER to a new key
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 142
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke SIGNER from the old key
  for:
  - action
- id: pauseset
  source: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  file: contracts/Admin.sol
  lines:
  - 24
  - 30
  has: function pause() public isGlobalAdmin
  says: the DEFAULT_ADMIN_ROLE holder can pause and unpause the relay
  for:
  - notes
- id: no1271
  bytecode: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: adminbypass
  call: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  from: '0x66faba8c638bc8f336450d3523568da0f4f7a771'
  data: '0xf40ff76e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000066faba8c638bc8f336450d3523568da0f4f7a77100000000000000000000000066faba8c638bc8f336450d3523568da0f4f7a771000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000021b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the admin calling execute with a signature of no signer is refused with InvalidSignature
  for:
  - notes
- id: lastok
  tx: '0x6f2a611eabe28e8f0f7816a8359e5994f050f37a799b15d32dca99aabfaf5c32'
  to: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  ok: true
  says: a relayed execute call succeeded
  for:
  - notes
- id: forward
  source: '0xa10fb482873638af1e9034b1c29e16d1812f0c50'
  file: contracts/utils/Forwarder.sol
  lines:
  - 54
  - 59
  has: abi.encodePacked(req.data, req.from)
  says: execute marks the request nonce used and calls req.to with req.from appended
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
- who: r-a10fb482, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the SIGNER role is a set that cannot be listed and no check shows 0x53232f…a391 is its
    only holder; say the relay refuses a signer key''s requests once that key''s account moves to real code, not
    that the relay stops forwarding (the card was edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; relay live; refuter''s title objection applied: names signer 0x5323 rather than implying
    it is the only SIGNER'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (Forwarder.sol:46-53) needs ECDSA recover + hasRole(SIGNER); paused() false, 0x5323 holds SIGNER, admin holds DEFAULT_ADMIN and can grantRole/revokeRole: live path"
  claims: "3189581915e9bb0e5378364ec185dc1bd0e03fb8decf486f07a785f930cc9f92"
related: []
---

## What happens

This relay forwards a call when an account with its SIGNER role signs the request with ECDSA. It is not paused, so the path is live. If signer 0x5323…a391's account takes real code, its requests fail until the admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xa10fb482873638af1e9034b1c29e16d1812f0c50#code) recovers the request's signer with ECDSA and requires the SIGNER role; it never asks the signer through ERC-1271.
- The deployer [granted](https://etherscan.io/tx/0xda7b01110cb86e6aca06012a024e413b750fa5d8825759b1a0eb880e2a1f2265) the SIGNER role to an account with no code; the deployer still holds the admin role.

## Reviewer notes

### Mechanism

execute (Forwarder.sol lines 46-53) is whenNotPaused, recovers the signer of the request hash with OpenZeppelin ECDSA (line 34) and requires hasRole(SIGNER, signer) (line 35), then marks the request nonce used and calls req.to with req.from appended. The request's from is not compared with the signer: the SIGNER key signs for the relay. The SIGNER role's admin is DEFAULT_ADMIN_ROLE, so its holder can grantRole and revokeRole it (AccessControl lines 129, 142) and pause or unpause the relay (Admin.sol lines 24-30). At the block paused() is false, 0x53232f9a89cde9032491a4dd70ecb60edb8aa391 holds SIGNER and has no code, and the deployer 0x66faba8c638bc8f336450d3523568da0f4f7a771 holds DEFAULT_ADMIN_ROLE, has no code and has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector.
- Ruled out: a way for the admin to forward without a SIGNER signature: execute called by the deployer with a signature of no signer reverts with InvalidSignature.
- Ruled out: a dormant or closed path: paused() is false and the granted signer still holds the role at the block; a relayed call succeeded in tx 0x6f2a611eabe28e8f0f7816a8359e5994f050f37a799b15d32dca99aabfaf5c32.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
