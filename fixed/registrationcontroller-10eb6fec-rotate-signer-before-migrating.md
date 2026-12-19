---
id: registrationcontroller-10eb6fec-rotate-signer-before-migrating
format: 2
title: zk.money's terms signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if domain owner 0x7680...1ee1 takes real code; the registry owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10eb6fecd2dce6da55d25c355374c970d5d11e23'
  name: RegistrationController
  code: verified
  code_url: https://etherscan.io/address/0x10eb6fecd2dce6da55d25c355374c970d5d11e23#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move the domain owner role with updateDomainOwner before 0x7680...1ee1 moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x10eb6fecd2dce6da55d25c355374c970d5d11e23'
  file: src/periphery/RegistrationController.sol
  has: if (ECDSA.recover(_hashTypedDataV4(structHash), terms.signature) != NAME_REGISTRY.domainOwner()) {
  says: signed fee terms must recover to the registry's domain owner
  line: 280
  for:
  - evidence-1
  - justification
  - what
- id: optional
  source: '0x10eb6fecd2dce6da55d25c355374c970d5d11e23'
  file: src/periphery/RegistrationController.sol
  has: if (terms.signature.length == 0) return false;
  says: registration without signed terms skips the check
  line: 273
  for:
  - what
- id: domowner
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: domainOwner()(address)
  is: '0x768001056e4d89fd45bf74df3d91809f9beb1ee1'
  says: the domain owner is 0x7680...1ee1
  for:
  - justification
  - what
- id: donce
  nonce: '0x768001056e4d89fd45bf74df3d91809f9beb1ee1'
  is: 4
  says: the domain owner is a live account
  for:
  - what
- id: docode
  code: '0x768001056e4d89fd45bf74df3d91809f9beb1ee1'
  is: empty
  says: the domain owner has no code
  for:
  - what
- id: regowner
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: owner()(address)
  is: '0x8c5EE3f90cA6D24eD2e2c1817f0caEE89e521601'
  says: the registry owner
  for:
  - action
  - justification
  - what
- id: ronce
  nonce: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  is: 673
  says: the registry owner is a live account
  for:
  - justification
  - what
- id: setowner
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: updateDomainOwner(address)()
  args:
  - '0x768001056e4d89fd45bf74df3d91809f9beb1ee1'
  from: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  is: ''
  says: the registry owner can replace the domain owner
  for:
  - action
  - evidence-1
  - justification
- id: setother
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: updateDomainOwner(address)()
  args:
  - '0x768001056e4d89fd45bf74df3d91809f9beb1ee1'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-1
  - justification
- id: own1271
  source: '0x10eb6fecd2dce6da55d25c355374c970d5d11e23'
  file: src/periphery/RegistrationController.sol
  has: bytes4 result = IERC1271(owner).isValidSignature(_consentDigest(recordData, sipa), consentSig);
  says: users' own consent is checked through ERC-1271
  line: 232
  for:
  - notes
- id: curctl
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: registrationController()(address)
  is: '0xec4ddc3b27fffc9593ee63085cbf05bffab6be37'
  says: the registry's current controller is another address
  for:
  - justification
  - what
- id: retired
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: claimName(bytes32,address,(uint256,uint256,bytes))()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - - 0
    - 0
    - 0x
  from: '0x10eb6fecd2dce6da55d25c355374c970d5d11e23'
  reverts_with: '0x3f20b00200000000000000000000000010eb6fecd2dce6da55d25c355374c970d5d11e23'
  says: claimName from this controller reverts NameRegistry__CallerNotRegistrationController
  for:
  - what
- id: reassign
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: updateRegistrationController(address)()
  args:
  - '0x10eb6fecd2dce6da55d25c355374c970d5d11e23'
  from: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  is: ''
  says: the registry owner can point the registry back to this controller
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10eb6fec-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: zk.money RegistrationController (retired): custom fee terms need an ECDSA signature from the domain
    owner 0x7680...1ee1; if that account takes real code signed terms are refused and plain registration still works.
    The registry now uses 0xec4ddc3b... and claimName from this address reverts; it stays dormant until the registry
    owner, a live account, points back with updateRegistrationController. INFORMATIONAL PQ-17, kept. Corrected per
    the refuter (retired, dormant); a second round agreed.'
related: []
---

## What happens

Custom fee terms need an ECDSA signature of the registry's domain owner 0x7680...1ee1. The registry uses another controller: this one is dormant until the registry owner points back. If that key takes real code, signed terms are refused; unsigned registration still works.

## Evidence

- [RegistrationController](https://etherscan.io/address/0x10eb6fecd2dce6da55d25c355374c970d5d11e23#code) compares the recovered address with NAME_REGISTRY.domainOwner(); the registry owner can change it.

## Reviewer notes

### Mechanism

_consumeSignedTermsIfPresent (lines 269-288) returns early when no terms are given, else checks deadline and nonce and requires ECDSA.recover of the EIP-712 terms hash to equal NAME_REGISTRY.domainOwner() (line 280); there is no ERC-1271 path. The registry 0xa986...d14a returns domain owner 0x7680...1ee1 (no code, nonce 4); its owner 0x8c5e...1601 (no code, nonce 673) can call updateDomainOwner (simulated; others revert). The users' own consent and metadata signatures go through ERC-1271 (lines 113, 232).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Users' own signatures: consent and metadata updates are checked through ERC-1271 (lines 113, 232), so a user that takes real code keeps working.
- Ruled out: Funds: the controller holds nothing; only the discount terms depend on the key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
