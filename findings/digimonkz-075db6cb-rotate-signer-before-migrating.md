---
id: digimonkz-075db6cb-rotate-signer-before-migrating
format: 2
title: Claim signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from the stored key stop counting if its account takes real code; the owner can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  name: DigiMonkz
  code: verified
  code_url: https://etherscan.io/address/0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4#code
  proxy_of: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  copies: 2
  family: ecad082757b59d704b3f1a5a3abaa739
  upgradeable: 'yes'
  admin: '0xf38c07dceb37f46ee7556af12d3809ed14af1862'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  file: contracts/V1/DigiMonkz.sol
  line: 8
  has: contract DigiMonkz is
  says: the contract is named DigiMonkz
  for:
  - name
- id: impl
  storage: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  says: the address holds the implementation in its EIP-1967 slot
  for:
  - notes
- id: claim-head
  source: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  file: contracts/V1/DigiMonkz.sol
  line: 63
  has: function claim(bytes calldata signature) external {
  says: claim takes a signature
  for:
  - what
- id: claim-body
  source: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  file: contracts/V1/DigiMonkz.sol
  line: 68
  has: require(checkValidity(signature, "digimonkz:claim"), "invalid");
  says: claim calls checkValidity with the signature
  for:
  - what
- id: check-head
  source: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  file: contracts/V1/DigiMonkz.sol
  line: 46
  has: function checkValidity(bytes calldata signature, string memory action)
  says: checkValidity takes a signature
  for:
  - what
- id: recover
  source: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  file: contracts/V1/DigiMonkz.sol
  lines:
  - 46
  - 61
  has: ECDSA.recover(
  says: checkValidity recovers the signature with ECDSA and compares the result with signer
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  file: contracts/V1/DigiMonkz.sol
  line: 57
  has: ) == signer,
  says: the recovered address is compared with signer
  for:
  - evidence-1
  - what
- id: start-line
  source: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  file: contracts/V1/DigiMonkz.sol
  line: 65
  has: claimStartAfter > 0 && block.timestamp >= claimStartAfter,
  says: claim requires claimStartAfter above 0
  for:
  - what
- id: start-head
  source: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  file: contracts/V1/DigiMonkz.sol
  line: 42
  has: function setClaimStartAfter(uint256 timestamp) external onlyOwner {
  says: claimStartAfter has an owner-only setter
  for:
  - notes
- id: start
  call: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  fn: claimStartAfter()(uint256)
  is: 0
  says: claimStartAfter reads 0
  for:
  - what
- id: claim-call
  call: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  data: '0xc63ff8dd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041208eacc1713b4db9a601f2ebb97b209a8e25bd62dcdfc4a13f46f7d2794ecfa1209b7e331d86a19b182769d48a860dcf505070ee02aff4c4be88f67701fee3381c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: claim not started
  says: claim called with a signature reverts with the claim not started message
  for:
  - what
- id: setter
  source: '0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4'
  file: contracts/V1/DigiMonkz.sol
  line: 36
  has: function setSigner(address addr) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  fn: owner()(address)
  is: '0x19a5cffc4807da3a80872e56f5ceafa170c2c676'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x19a5cffc4807da3a80872e56f5ceafa170c2c676'
  is: empty
  says: the owner's account holds no code
  for:
  - notes
- id: guard
  call: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  fn: setSigner(address)
  args:
  - '0x7777c743db071bc5c825ce1b2e922c1ea3b5f5c8'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner is refused by setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  slot: '0x000000000000000000000000000000000000000000000000000000000000006c'
  is: '0x0000000000000000000000007777c743db071bc5c825ce1b2e922c1ea3b5f5c8'
  says: slot 108 reads this address
  for:
  - what
- id: diff-bad
  call: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  data: '0x30f89953000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041208eacc1713b4db9a601f2ebb97b209a8e25bd62dcdfc4a13f46f7d2794ecfa1209b7e331d86a19b182769d48a860dcf505070ee02aff4c4be88f67701fee3381c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f646967696d6f6e6b7a3a636c61696d0000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: invalid signature
  says: checkValidity with a test key's signature reverts invalid signature
  for:
  - what
- id: diff-ok
  call: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  data: '0x30f89953000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041208eacc1713b4db9a601f2ebb97b209a8e25bd62dcdfc4a13f46f7d2794ecfa1209b7e331d86a19b182769d48a860dcf505070ee02aff4c4be88f67701fee3381c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f646967696d6f6e6b7a3a636c61696d0000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x075db6cbe937083ae7080096d9720631ba3b50be':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000006c': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with slot 108 set to the test key's address the same call returns true
  for:
  - what
- id: diff-other
  call: '0x075db6cbe937083ae7080096d9720631ba3b50be'
  data: '0x30f89953000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000414e5f5041da9106f05c2452f7be82bf6f3db46673ed5de2ba9eae2ecbc35711e22f1cd2f7bef924ffdf2788dcbc355beb94d273dc2a9bf10d5832e4c4a20521181b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f646967696d6f6e6b7a3a636c61696d0000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x075db6cbe937083ae7080096d9720631ba3b50be':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000006c': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: invalid signature
  says: with the same override, a signature by another key reverts invalid signature
  for:
  - what
- id: scode
  code: '0x7777c743db071bc5c825ce1b2e922c1ea3b5f5c8'
  is: empty
  says: the signer's account holds no code
  for:
  - what
- id: snonce
  nonce: '0x7777c743db071bc5c825ce1b2e922c1ea3b5f5c8'
  is: 0
  says: the signer's account has sent no transaction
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
- who: r-0x075db6cb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored key stop counting if its account takes real code;
    the owner can replace the key first. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (DigiMonkz.sol:63-68) calls checkValidity, which compares the recovered address with signer (line 57); setSigner is onlyOwner (line 36); claimStartAfter reads 0, so the path is dormant."
  claims: "e59c571bd5559e9d99c3ee5f4c709903c7e2fc6fee3148982c9fb4d67083372d"
related: []
---

## What happens

claim needs a signature that recovers to the stored signer. The signer's account holds no code and has sent no transaction. claimStartAfter reads 0 and claim requires it above 0. The owner can replace the signer.

## Evidence

- [checkValidity](https://etherscan.io/address/0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4#code) recovers the signature and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0xee738ca0ff3f8dc433a25f6a12496ce7294b0de4#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

claim calls checkValidity (claim-body), which recovers the signature (recover) and compares it with signer (compare). The differential diff-bad, diff-ok and diff-other changes only the signer slot read by signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: claim-call: claim reverts at the claimStartAfter requirement (start-line) before the signature is checked.

### Questions

- Whether a given account has already claimed, and the number minted so far against the supply limit, are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
