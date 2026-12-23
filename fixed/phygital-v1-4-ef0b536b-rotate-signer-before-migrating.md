---
id: phygital-v1-4-ef0b536b-rotate-signer-before-migrating
format: 2
title: 'Tyler Hobbs Physicals: repoint the signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can repoint the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  name: Phygital__v1_4
  code: verified
  code_url: https://etherscan.io/address/0x99af3279592754a9c4ec867c3bf7e6789dde98ad#code
  proxy_of: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point the registry id at a new signer key with update before moving the current signer's account to real
  code.
evidence_level: source
checks:
- id: recover-claim
  source: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 86
  has: require(ECDSA.recover(message, sig) == getSignVerifier(), "Permission to call this function failed");
  says: claimNFT recovers the signature with ECDSA and compares it with getSignVerifier()
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover-mint
  source: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 99
  has: require(ECDSA.recover(message, sig) == getSignVerifier(), "Permission to call this function failed");
  says: mintNFT recovers the signature with ECDSA and compares it with getSignVerifier()
  for:
  - evidence-1
  - what
- id: recover-batch
  source: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  file: contracts/phygital/Phygital__v1_4.sol
  line: 49
  has: require(ECDSA.recover(message, sig) == getSignVerifier(), "Permission to call this function failed");
  says: mintBatchWithSig recovers the signature with ECDSA and compares it with getSignVerifier()
  for:
  - evidence-1
  - what
- id: registry-get
  source: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 78
  has: address signVerifier = signVerifierRegistry.get(signVerifierId);
  says: getSignVerifier reads the signer from the registry at the stored id
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: version
  call: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  fn: minorVersion()(uint16)
  is: 4
  says: the proxy is at minor version 4
  for:
  - notes
- id: registry
  call: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  fn: signVerifierRegistry()(address)
  is: '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe'
  says: the registry this proxy reads
  for:
  - notes
- id: id
  call: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  fn: signVerifierId()(bytes32)
  is: '0x5c3aa0253576d2e18982cdb774a9fca10613a65d4bd8d2477670b8461bd1431e'
  says: the id it looks up in the registry
  for:
  - notes
- id: signer
  call: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  fn: getSignVerifier()(address)
  is: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  says: the signer the registry returns at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
  - justification
  - what
- id: live
  call: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  data: '0x822fc7d400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000001c9c380000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000003b9ac9ff00000000000000000000000000000000000000000000000000000000000000414f05fd54aa61f169538e1ae10837bec7d13e07b4a7b1dbbec373ffc67c597d2e46345496a72204ac7f59e21e8b93c296fe7067344410b8d290d30baca9531c791c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe':
      stateDiff:
        '0xe978deb59ebb33fc50213a5d3338cff335cec4aac8c7f6ee72621f67912eda5d': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: 'with the id''s registry entry stubbed to a test key, a mintNFT that key signs succeeds: no pause or other
    state stops it'
  for:
  - what
- id: forged
  call: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  data: '0x822fc7d400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000001c9c380000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000003b9ac9ff00000000000000000000000000000000000000000000000000000000000000414f05fd54aa61f169538e1ae10837bec7d13e07b4a7b1dbbec373ffc67c597d2e46345496a72204ac7f59e21e8b93c296fe7067344410b8d290d30baca9531c791c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Permission to call this function failed
  says: the same mintNFT without the stub reverts on the signature check
  for:
  - what
- id: owner
  call: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  fn: owner()(address)
  is: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  says: the proxy's owner
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: update-src
  source: '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe'
  file: contracts/signVerifierRegistry/SignVerifierRegistry.sol
  line: 24
  has: function update(bytes32 id, address signVerifier) public onlyRole(id) {
  says: the registry's update replaces the signer of an id, for a holder of that id's role
  for:
  - action
  - evidence-3
- id: role
  call: '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5c3aa0253576d2e18982cdb774a9fca10613a65d4bd8d2477670b8461bd1431e'
  - '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: true
  says: the owner holds the role of this proxy's id in the registry
  for:
  - action
  - evidence-3
- id: update-sim
  call: '0x3a5aa1f0b5919f56c7a232cf2b29a4d6e1326ebe'
  data: '0x4ae2ffc05c3aa0253576d2e18982cdb774a9fca10613a65d4bd8d2477670b8461bd1431e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: 0x
  says: update of this id to a new signer, sent by the owner, succeeds at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setid-src
  source: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 65
  has: function setSignVerifierId(bytes32 _signVerifierId) public onlyOwner {
  says: the owner can set a new registry id
  for:
  - evidence-3
- id: setreg-src
  source: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 47
  has: function setSignVerifierRegistry(address _signVerifierRegistry) public onlyOwner {
  says: the owner can set a new registry
  for:
  - evidence-3
- id: setid-sim
  call: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  data: '0xf061ab2600000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: 0x
  says: setSignVerifierId sent by the owner succeeds at the block
  for:
  - evidence-3
  - justification
  - what
- id: old-setter
  call: '0xef0b536bb0d1e697d8139e6fddd84579c1301144'
  data: '0xe8649f58000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  reverts_with: signVerifier is now set by the signVerifierRegistry
  says: the old setSignVerifier reverts even for the owner
  for:
  - notes
- id: upgrade
  source: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  file: contracts/phygital/Phygital__v1_3.sol
  line: 21
  has: function _authorizeUpgrade(address newImplementation) internal virtual override onlyOwner {}
  says: only the owner can upgrade the proxy
  for:
  - notes
- id: mint-owner
  source: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  file: contracts/phygital/Phygital__v1_0.sol
  line: 58
  has: function mint(address recipient, uint256 tokenId) external virtual onlyOwner {
  says: the owner mints without a signature
  for:
  - what
- id: mintbatch-owner
  source: '0x99af3279592754a9c4ec867c3bf7e6789dde98ad'
  file: contracts/phygital/Phygital__v1_2.sol
  line: 35
  has: function mintBatch(address to, uint256[] calldata tokenIds) external virtual onlyOwner {
  says: the owner mints a batch without a signature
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
- who: r-ef0b536b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice on the THP proxy; signed mints open; owner can repoint the registry signer; owner''s
    own mint is a different act, so not PQ-19; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only recovery vs registry signer (v1_3.sol:86,99; v1_4.sol:49), signer has no code, stubbed mintNFT succeeds (live), and owner's update and setSignVerifierId simulations succeed"
  claims: "a5f5e368df29afb7a0b3255e526b6a0aa28e4469718d1acd4703a482b2fb6e45"
related: []
---

## What happens

Tyler Hobbs Physicals mints and hands over tokens on an ECDSA signature of the signer its registry returns, never asking that account. These paths are open at the block; the owner can also mint directly. If the signer's account takes real code, signed calls fail until the owner repoints the signer.

## Evidence

- [claimNFT, mintNFT and mintBatchWithSig](https://etherscan.io/address/0x99af3279592754a9c4ec867c3bf7e6789dde98ad#code) recover the signature with ECDSA and compare it with the registry's signer.
- The signer at the block, [0xfc95…6c6a](https://etherscan.io/address/0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a), has no code; an EIP-7702 delegation keeps it working.
- The [owner](https://etherscan.io/address/0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1) holds the registry role that updates the signer, and can set a new registry or id here.

## Reviewer notes

### Mechanism

The proxy runs Phygital__v1_4 at minor version 4. claimNFT and mintNFT (Phygital__v1_3.sol, lines 86 and 99) and mintBatchWithSig (Phygital__v1_4.sol, line 49) recover the signature with ECDSA and compare it with getSignVerifier(), which reads the registry 0x3a5a…6ebe at the stored id (line 78); at the block it returns 0xfc95…6c6a, an account without code. Neither isValidSignature selector is in the code. The other guards are each signature's own expiry block and, for mints, a token id not yet minted. With the registry entry stubbed to a test key, a mintNFT signed by that key succeeds at the block, and the same call without the stub reverts on the signature. The owner 0x5fe7…6c1, an account without code, holds the id's role in the registry, whose update is gated by that role, and a simulated update from it succeeds; it can also call setSignVerifierId or setSignVerifierRegistry here (onlyOwner; a simulated setSignVerifierId succeeds) and upgrade the proxy (onlyOwner). The old setSignVerifier reverts. The owner mints without a signature through mint and mintBatch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither the final nor the legacy isValidSignature selector is in the implementation's code.
- Ruled out: a closed path: with the registry entry stubbed to a test key, a signed mintNFT succeeds at the block.
- Ruled out: the old storage setter: setSignVerifier reverts when the owner calls it, so the registry decides the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
