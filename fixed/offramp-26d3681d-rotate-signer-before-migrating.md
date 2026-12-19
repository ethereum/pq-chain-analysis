---
id: offramp-26d3681d-rotate-signer-before-migrating
format: 2
title: CCIP off-ramp commit signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their own accounts to real code; the owner can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  name: OffRamp
  project: chainlink
  code: verified
  code_url: https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a commit signer with setOCR3Configs before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 318
  has: address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each commit signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: role
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  lines:
  - 320
  - 323
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner(); if (signed & (0x1 << oracle.index) != 0) revert
    NonUniqueSignatures();
  says: each recovered address must hold the stored Signer role, and signers must be distinct
  for:
  - evidence-1
  - what
- id: count
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 288
  has: if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();
  says: a report carries exactly F+1 signatures
  for:
  - what
- id: config
  call: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  fn: latestConfigDetails(uint8)(((bytes32,uint8,uint8,bool),address[],address[]))
  args:
  - 0
  is:
  - - '0x000a4629e22851b5fc99f512c204ca08926586e4596b20309d2044cc6caab70b'
    - 5
    - 16
    - true
  - - '0x8c8167acfa0dc624e88054f5f4f92853ff0300cb'
    - '0xd33e2ea7f20e734617db6261105fb392dfe5e3ef'
    - '0x8c027d245d800f9887adb0a0bf23fb0816fc3d83'
    - '0x376038c76d067eae5cefa1042dd7fd382f9ebc61'
    - '0xd7956c40e387ea45a0b28df568353436e869b4a7'
    - '0xc3cfa4ff2a4b4fe39cf7ffdcdd44584ce57d244b'
    - '0x0fab8d0907d1349bb9e21af4c42bdfb52ca03ce0'
    - '0x2d2251fac6871df405450337e327683822bafc52'
    - '0x21e0fd5bc82a8760abfb9faa3ceedc5e7a77b6bf'
    - '0x7502128af7a58e9906696ea6b60434f75d0026e0'
    - '0x0de127a00242d8b7b477df58656ffbb127835468'
    - '0x64ef6a50875b1d9824e8e51ec1cad93c559e8e26'
    - '0x1e78d24845a94dd27cc2c746fc920a3958eca29f'
    - '0x6ec3b0c8604043f78f8fc425a5ca47fcf4b3404d'
    - '0xa761c71063cbdd6bce3d83b6da19bbac10aa23f7'
    - '0xc4940a913488e924820a66dabcd0cf33830b8c1d'
  - - '0xccad6836e9e3c05f737573c4a4ca8b311a684df2'
    - '0xbe004180112433deb2f9ccb3ed17920bd13ca2ba'
    - '0x802d353c5d8b1865f73f6669e48e7c4b752853eb'
    - '0xceeb4c3b08a10b4ee3dbb83996c14454d425e37f'
    - '0x19d5d543878ce0163874faf3b5a8f8aa12bea03e'
    - '0x69a0720c66a1f9c8893b9982ba1578ddf6137546'
    - '0x564a5b77edc6e66b32f108b9b8df63a4e6b7ab44'
    - '0x6b0f53dadc2ce610b963788f8014ffed1b818fb4'
    - '0x796dbe6593e339d76ad5d59ad584595156071849'
    - '0x6d955d32713abaa10c34f27d9f5608bb73711984'
    - '0x0ee05ab47c2d68dbc821d205d876955b2289d9fb'
    - '0x7ca4321170ede03dacf21cd2d57945226c93839a'
    - '0x2ed0c5eedc30985feecbaa446fbc80e34742d217'
    - '0xb0a0a0d9f00813c5e1ccd5f677263c0bc156093f'
    - '0x66ed924143d3a20382cd70bf73813070fffe7d8c'
    - '0x1374fe931e49b15e397a15244eb2d3dc86219bd1'
  says: 'commit plugin: F = 5, 16 signers, signature checks on, 16 transmitters'
  for:
  - what
- id: setter
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  lines:
  - 131
  - 133
  has: function setOCR3Configs( OCRConfigArgs[] memory ocrConfigArgs ) external onlyOwner {
  says: only the owner replaces signers and transmitters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner is the RBACTimelock
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tlcode
  code: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: contract
  says: the owner is a contract
  for:
  - what
- id: delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: 10800
  says: the timelock's minimum delay is 3 hours
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26d3681d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CCIP off-ramp commit signers must be replaced before moving to real code. This CCIP off-ramp
    accepts a commit report only with F+1 ECDSA signatures from its 16 configured signers (F is 5). Signers whose
    accounts move to real code stop counting; with fewer than six left, commits stop until the owner timelock sets
    new signers. Replace a commit signer with setOCR3Configs before that signer''s account moves to real code. INFORMATIONAL
    PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This CCIP off-ramp accepts a commit report only with F+1 ECDSA signatures from its 16 configured signers (F is 5). Signers whose accounts move to real code stop counting; with fewer than six left, commits stop until the owner timelock sets new signers.

## Evidence

- [_transmit](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) recovers each signature with ecrecover and requires the Signer role.
- [setOCR3Configs](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) lets only the owner replace signers.

## Reviewer notes

### Mechanism

MultiOCR3Base._transmit requires F+1 signatures (line 288), recovers each with ecrecover (line 318) and requires the Signer role and distinct signers (lines 320-323). The commit plugin has F = 5 and 16 signers. setOCR3Configs (lines 131-133, onlyOwner) replaces signers; the owner is the RBACTimelock 0x44835bbb with a 3-hour minimum delay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _transmit uses ecrecover only (line 318).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
