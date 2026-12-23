---
id: bridge-635ded00-rotate-signer-before-migrating
format: 2
title: Signer role holders must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from a signer-role holder stop counting if its account takes real code; the role's admin
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x635ded00a9ff21f3beb6dd268aa50e0ce8973f46'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x78226a71c36e6af3c8d80f321e123c1500d0165c#code
  proxy_of: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  copies: 2
  family: c59864e5f9a6db4408cf181168cf0e9e
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke it from the old holder before that account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: contracts/Bridge.sol
  has: contract Bridge is
  says: the verified source declares the contract Bridge
  line: 38
  for:
  - name
- id: impl
  storage: '0x635ded00a9ff21f3beb6dd268aa50e0ce8973f46'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000078226a71c36e6af3c8d80f321e123c1500d0165c'
  says: the address in use holds the implementation address in its EIP-1967 implementation slot
  for:
  - notes
- id: mint
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: contracts/Bridge.sol
  has: function mint(
  says: mint takes encoded data and a signature
  line: 192
  for:
  - what
- id: pausedg
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: contracts/Bridge.sol
  has: whenNotPaused
  says: mint requires the contract not to be paused
  line: 195
  for:
  - what
- id: paused
  call: '0x635ded00a9ff21f3beb6dd268aa50e0ce8973f46'
  fn: paused()(bool)
  is: false
  says: the pause flag reads false at the block
  for:
  - what
- id: status
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: contracts/Bridge.sol
  has: if (!subnet.status) revert DisabledSubnet();
  says: the signed mint path requires the subnet's status flag set
  line: 492
  for:
  - notes
- id: s0
  call: '0x635ded00a9ff21f3beb6dd268aa50e0ce8973f46'
  fn: subnetDetails(uint16)(uint16,address,string,string,bool,uint256)
  args:
  - 0
  says: subnet 0 reads status true (fifth returned value)
  is:
  - 0
  - '0xd9E21037540aa30a2D80476d16f7881B1513BEF0'
  - Wrapped TAO
  - xTAO
  - true
  - 0
  for:
  - notes
- id: verify
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: contracts/Bridge.sol
  has: function _verifySignature(
  says: the signature check function
  line: 516
  for:
  - evidence-1
- id: recover
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: contracts/Bridge.sol
  has: hash.toEthSignedMessageHash().recover(signature)
  says: the signer is recovered from the signature
  line: 529
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: contracts/ECDSALib.sol
  has: address recovered = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  line: 41
  for:
  - evidence-2
  - justification
  - what
- id: hasrole
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: contracts/Bridge.sol
  has: if (!hasRole(role, signer)) revert InvalidSigner();
  says: the recovered address must hold the role
  line: 530
  for:
  - evidence-1
  - justification
  - what
- id: rolec
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: contracts/Bridge.sol
  has: SIGNER_ROLE
  says: the signer role is a constant of the contract
  line: 55
  for:
  - what
- id: role
  call: '0x635ded00a9ff21f3beb6dd268aa50e0ce8973f46'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: the constant reads the role id used in the grant log
  for:
  - notes
- id: grant
  logs: '0x635ded00a9ff21f3beb6dd268aa50e0ce8973f46'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 23818720
  to: 23818720
  has: a94ddac69cdf3b7fc5ebb738e848f65927e48bb5
  says: in block 23818720 the role was granted to the holder
  for:
  - what
- id: holds
  call: '0x635ded00a9ff21f3beb6dd268aa50e0ce8973f46'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  is: true
  says: the holder has the signer role at the block
  for:
  - what
- id: nocode
  code: '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  is: empty
  says: the holder's account has no code at the block
  for:
  - what
- id: nonce
  nonce: '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  min: 1
  says: the holder has sent transactions
  for:
  - what
- id: adm
  call: '0x635ded00a9ff21f3beb6dd268aa50e0ce8973f46'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5'
  is: true
  says: the holder has the default admin role
  for:
  - action
  - justification
- id: radm
  call: '0x635ded00a9ff21f3beb6dd268aa50e0ce8973f46'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of the signer role is the default admin role
  for:
  - notes
- id: gr
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: grantRole needs the role's admin role
  for:
  - action
  - justification
- id: rv
  source: '0x78226a71c36e6af3c8d80f321e123c1500d0165c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 157
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: revokeRole needs the role's admin role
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
- who: r-0x635ded00, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''That role''s holder'' implies a single holder; only one holder was read, so say ''one
    holder of the role, read at the block'' and that others are not excluded; title: singular ''Signer role holder''
    has same wording issue (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL card: one holder of the signer role, read at the block, has no code; the
    refuter objected only to wording that implied a single signer, which the author changed to one holder read at
    the block.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires not paused and enabled subnet, recovers via ECDSALib ecrecover (Bridge.sol:529, ECDSALib.sol:41), requires SIGNER_ROLE (530); holder read at block 23818720 has no code."
  claims: "7420d8e1bccae06dce2ea0b5e645f29971a600078d289c86fc4861ecd0718e3b"
related: []
---

## What happens

The contract accepts a mint when the signature recovers to an account holding the signer role. One holder of the signer role, read at the block, is an account with no code; moving it to real code would stop its signatures. The pause flag reads false at the block.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x78226a71c36e6af3c8d80f321e123c1500d0165c#code) recovers the signer and requires the role.
- [ecrecover](https://etherscan.io/address/0x78226a71c36e6af3c8d80f321e123c1500d0165c#code) is the recovery used.

## Reviewer notes

### Mechanism

mint (check mint) requires not paused (pausedg, paused reads false) and an enabled subnet (status, s0), then _verifySignature (verify) recovers the signer (recover, ecr) and requires the role (hasrole). The role id is read in role; its holder in grant, holds, nocode, nonce. The same account has the admin role (adm, radm) that guards grantRole and revokeRole (gr, rv).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The address in use runs the verified implementation (impl).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
