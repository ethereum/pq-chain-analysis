---
id: minter-51e3bad6-rotate-signer-before-migrating
format: 2
title: Minter signer role holders must rotate keys before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer role holder's account takes real code; addSigner grants the role under the admin
  role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  name: Minter
  code: verified
  code_url: https://etherscan.io/address/0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 18
  has: contract Minter is Pausable, AccessControl
  says: the contract is named Minter
  for:
  - name
- id: enum
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 19
  has: enum Stage{ CLOSED, PRIVATE, PUBLIC }
  says: stage value 1 is PRIVATE
  for:
  - what
- id: pm
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 130
  has: function privateMint(uint32 _amount
  says: privateMint takes a waitlist and a signature
  for:
  - what
- id: pm-guard
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 130
  has: whenNotPaused passingStage(Stage.PRIVATE)
  says: privateMint needs not paused and stage PRIVATE
  for:
  - what
- id: sigreq
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 131
  has: require(verifyTypedDataHash(domainSeparator, _waitlist, _signature), "bad sig");
  says: privateMint requires the signature check to pass
  for:
  - what
- id: stagemod
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 191
  has: require(stage == _stage, "bad stage");
  says: the stage modifier compares the stored stage
  for:
  - what
- id: recover
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 198
  has: address signer = ECDSA.recover(digest, _signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 200
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered account must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: addsigner
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 81
  has: function addSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: addSigner is under the admin role
  for:
  - justification
- id: grant
  source: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  file: contracts/Minter.sol
  line: 82
  has: _grantRole(SIGNER_ROLE, _signer);
  says: addSigner grants the signer role
  for:
  - justification
- id: stage-read
  call: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  fn: stage()(uint8)
  is: '1'
  says: stage reads 1
  for:
  - what
- id: paused-read
  call: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  fn: paused()(bool)
  is: 'false'
  says: paused reads false
  for:
  - what
- id: granted
  logs: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 15820353
  to: 15820353
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000002cafb63a99fa29c64f988bca5a2591513e34b48f'
  count: 1
  says: the signer role was granted to this account in block 15820353
  for:
  - evidence-2
- id: holds
  call: '0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x2cafb63a99fa29c64f988bca5a2591513e34b48f'
  is: 'true'
  says: the account holds the signer role at the block
  for:
  - evidence-2
- id: holder-code
  code: '0x2cafb63a99fa29c64f988bca5a2591513e34b48f'
  is: empty
  says: it holds no code
  for:
  - evidence-2
- id: holder-nonce
  nonce: '0x2cafb63a99fa29c64f988bca5a2591513e34b48f'
  is: 0
  says: it has sent no transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x51e3bad6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until a signer role holder''s account takes real code; addSigner grants
    the role under the admin role.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint (Minter.sol:130-131) requires verifyTypedDataHash, which uses ECDSA.recover (198) and hasRole(SIGNER_ROLE) (200); stage()=1 and paused()=false read, so the path is live."
  claims: "f072542c35e3c28c23fdfaf28a96d7127c77a66e14b4d6ee1400e0d4410e8b58"
related: []
---

## What happens

privateMint recovers the waitlist signature's signer with ECDSA and requires that account to hold the signer role. Stage reads 1 (PRIVATE) and paused reads false. A signer that takes real code stops recovering.

## Evidence

- [verifyTypedDataHash](https://etherscan.io/address/0x51e3bad6efe119fa902bf10f5bd9c0b1eba814a5#code) recovers with ECDSA and returns hasRole(SIGNER_ROLE, signer).
- [One read signer role holder](https://etherscan.io/address/0x2cafb63a99fa29c64f988bca5a2591513e34b48f) holds the role at the block, has no code and nonce 0.

## Reviewer notes

### Mechanism

privateMint (pm, pm-guard) requires verifyTypedDataHash (sigreq), which recovers with ECDSA (recover) and returns hasRole(SIGNER_ROLE, signer) (hasrole). addSigner (addsigner, grant) grants the role. One holder read: granted, holds, holder-code, holder-nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The list of role holders is not read in full: only the grant in the creation block was read (granted).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
