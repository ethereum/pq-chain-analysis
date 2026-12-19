---
id: agoras01-c0a302e6-rotate-signer-before-migrating
format: 2
title: Claim signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: claim needs a signer holding the minter role; hasRole(DEFAULT_ADMIN_ROLE, 0x5581…) reads true.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  name: AgoraS01
  code: verified
  code_url: https://etherscan.io/address/0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a new key, from an account with the admin role, before the current minter account
  takes real code.
evidence_level: source
checks:
- id: contractline
  source: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  file: AgoraS01.sol
  line: 1997
  has: contract AgoraS01 is AccessControl
  says: the contract is named AgoraS01
  for:
  - name
- id: name
  call: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  fn: name()(string)
  is: Agora Citizenship S01
  says: the contract's name() reads Agora Citizenship S01
  for:
  - what
- id: claim
  source: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  file: AgoraS01.sol
  lines:
  - 2023
  - 2031
  has: require(hasRole(MINTER_ROLE, signer)
  says: claim recovers the signer with ECDSA.recover and requires the minter role
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  file: AgoraS01.sol
  line: 377
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  for:
  - action
- id: logs
  logs: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 13761177
  to: 13761177
  has: 0000000000000000000000006f22e55508bb7cab9e0e080d997d682f024844a1
  says: the minter role was granted to this account in the creation block
  for:
  - what
- id: hasminter
  call: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x6f22E55508Bb7cAB9E0E080D997D682F024844A1'
  is: 'true'
  says: that account holds the minter role at the block
  for:
  - what
- id: minteradmin
  call: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role reads zero
  for:
  - action
- id: signercode
  code: '0x6f22e55508bb7cab9e0e080d997d682f024844a1'
  is: empty
  says: the minter holder has no code
  for:
  - what
- id: signernonce
  nonce: '0x6f22e55508bb7cab9e0e080d997d682f024844a1'
  is: 0
  says: the minter holder has sent no transaction
  for:
  - what
- id: deadline
  call: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  fn: _deadline()(uint256)
  is: '1640995200'
  says: _deadline reads 1640995200
  for:
  - what
- id: claimfull
  source: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  file: AgoraS01.sol
  lines:
  - 2023
  - 2045
  has: if (block.timestamp < _deadline) {
  says: 'whole claim function: signature role check, balance check, mint, and a token transfer guarded by block.timestamp
    < _deadline'
  for:
  - what
- id: adminrole
  call: '0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5581853b68b9EeE4f91dbA5Ad1202D9375AA5997'
  is: 'true'
  says: hasRole(DEFAULT_ADMIN_ROLE, 0x5581…) reads true
  for:
  - action
  - justification
- id: admincode
  code: '0x5581853b68b9eee4f91dba5ad1202d9375aa5997'
  is: contract
  says: 0x5581… has code at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc0a302e6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: claim needs a signer holding the minter role; hasRole(DEFAULT_ADMIN_ROLE,
    0x5581…) reads true.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (AgoraS01.sol:2023-2045) recovers ECDSA signer, requires MINTER_ROLE; holder 0x6f22 has role, no code, nonce 0; admin 0x5581 holds DEFAULT_ADMIN_ROLE, which administers the minter role."
  claims: "672371e0b8a1a8ad235a86866379c44dc43d70c83ae343de94b08327f59162b8"
related: []
---

## What happens

AgoraS01's claim function recovers an ECDSA signer and requires that signer to hold the minter role. hasRole reads true for an account with no code and no sent transactions. claim needs its NFT balance for the caller to be 0; its token transfer needs time below _deadline, which reads 1640995200.

## Evidence

- [claim](https://etherscan.io/address/0xc0a302e6ad8eccc4d7a6c1514f8671d6b79269c7#code) recovers the signer with ECDSA and requires the minter role.

## Reviewer notes

### Mechanism

claim (check claim) recovers the signer from the signature and requires hasRole(MINTER_ROLE, signer). An account holding the minter role read: logs (grant event), hasminter, signercode, signernonce. grantRole is guarded by the role's admin role (grant); the admin role of the minter role reads zero (minteradmin).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: not claimed; the source lines of claim (claim) show ECDSA.recover followed by the role check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
