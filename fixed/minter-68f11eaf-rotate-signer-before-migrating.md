---
id: minter-68f11eaf-rotate-signer-before-migrating
format: 2
title: SIGNER_ROLE keys must be replaced before their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures of a SIGNER_ROLE holder stop counting once its account takes real code, so the key is
  replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  name: Minter
  code: verified
  code_url: https://etherscan.io/address/0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1#code
  copies: 3
  family: 8672e90153d9c5585d49dd403800cb12
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key with addSigner before a signer's account takes real code.
evidence_level: source
checks:
- id: nm
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  has: contract Minter is Pausable, AccessControl
  says: the contract is declared Minter
  line: 18
  for:
  - name
- id: pm
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  has: function privateMint(
  says: privateMint takes a signature
  line: 130
  for:
  - evidence-1
  - justification
  - what
- id: pme
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  has: function privateMintERC20(
  says: privateMintERC20 takes a signature
  line: 170
  for:
  - what
- id: rec
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  has: ECDSA.recover(digest, _signature)
  says: the signature is recovered with ECDSA and tested with hasRole(SIGNER_ROLE, signer)
  lines:
  - 198
  - 203
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  has: bytes32 public constant SIGNER_ROLE
  says: SIGNER_ROLE is the role tested
  line: 22
  for:
  - justification
  - what
- id: add
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  has: function addSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: addSigner grants SIGNER_ROLE under an admin-role guard
  lines:
  - 81
  - 83
  for:
  - action
- id: stg
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  has: require(stage == _stage
  says: the stage modifier requires the stage
  lines:
  - 192
  - 194
  for:
  - what
- id: stage
  call: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  fn: stage()(uint8)
  is: '0'
  says: stage reads 0
  for:
  - what
- id: log
  logs: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000009939e067aa953211962a9a48469951449e714b26'
  from: 15824967
  to: 15824967
  count: 1
  says: RoleGranted logged this signer for SIGNER_ROLE in this block
  for:
  - what
- id: has
  call: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x9939e067aa953211962a9a48469951449e714b26'
  is: 'true'
  says: that signer holds SIGNER_ROLE at the block
  for:
  - what
- id: scode
  code: '0x9939e067aa953211962a9a48469951449e714b26'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: snonce
  nonce: '0x9939e067aa953211962a9a48469951449e714b26'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: pmv
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  line: 131
  has: require(verifyTypedDataHash(domainSeparator, _waitlist, _signature)
  says: privateMint requires verifyTypedDataHash
  for:
  - what
- id: pmg
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  line: 130
  has: passingStage(Stage.PRIVATE)
  says: privateMint carries the PRIVATE stage modifier
  for:
  - what
- id: pmev
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  line: 172
  has: require(verifyTypedDataHash(domainSeparator, _waitlist, _signature)
  says: privateMintERC20 requires verifyTypedDataHash
  for:
  - what
- id: pmeg
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  line: 170
  has: passingStage(Stage.PRIVATE)
  says: privateMintERC20 carries the PRIVATE stage modifier
  for:
  - what
- id: ss
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  line: 105
  has: function setStage(Stage _stage) public onlyRole(DEFAULT_ADMIN_ROLE)
  says: setStage changes stage under an admin-role guard
  for:
  - what
- id: cl
  source: '0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1'
  file: contracts/Minter.sol
  line: 19
  has: enum Stage{ CLOSED, PRIVATE, PUBLIC }
  says: stage 0 is CLOSED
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
- who: r-0x68f11eaf, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''both need PRIVATE'' has no check that privateMint and privateMintERC20 carry passingStage(Stage.PRIVATE);
    add source checks on lines 130 and 170; evidence-1/what-1: pm and pme check only the function headers; add checks
    that the bodies require verifyTypedDataHash (lines 131 and 172) (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate: verifyTypedDataHash recovers with ECDSA.recover and tests hasRole(SIGNER_ROLE);
    the refuter objected only to wording (the mint bodies and the stage read), which the author fixed with source
    and call checks; stage reads 0 at the block and whether the admin can reach setStage is under Questions.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: rec (Minter.sol 198-203) shows ECDSA.recover plus hasRole; pmv/pmg/pmev/pmeg/stg show both mints need the signature and PRIVATE stage; stage call reads 0, cl says CLOSED."
  claims: "76a15bf6a8a2680fbe713faa9d5efba46b29f4e76983dd85967b9333c00a67c6"
related: []
---

## What happens

privateMint and privateMintERC20 require a signature that ECDSA recovers to a SIGNER_ROLE holder, and stage PRIVATE. One holder read has no code and nonce 0. stage reads 0 (CLOSED); setStage is guarded by the admin role. If a signer takes real code, EIP-8151 stops its signatures.

## Evidence

- [privateMint](https://etherscan.io/address/0x68f11eaf81c6f9a646c343f2bb60cd62458e94c1#code) requires verifyTypedDataHash, which recovers the signature with ECDSA and checks hasRole(SIGNER_ROLE, signer).

## Reviewer notes

### Mechanism

pm, pme, pmv, pmev, pmg, pmeg show both mints need verifyTypedDataHash and stage PRIVATE; rec shows the recovery and role test; add and ss the guarded setters; log, has, scode, snonce read one holder; stage, cl, stg the stage.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: rec shows the whole verifyTypedDataHash body: the signature goes to ECDSA.recover and the result is tested with hasRole.

### Questions

- Who can call addSigner: the guard line is in add, but who holds the admin role is not read.
- Whether a held signed approval can be used after its signer migrates is not read.
- Whether the admin role holder can reach setStage is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
