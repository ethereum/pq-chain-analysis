---
id: bullionenumerablenft-67dcc9c3-rotate-signer-before-migrating
format: 2
title: 'Matrixdock Gold NFT: replace the signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the operator can replace the
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67dcc9c33363cc0e650738528fe4fef1d658c7ee'
  name: BullionEnumerableNFT
  code: verified
  code_url: https://etherscan.io/address/0xe9e9431b1135a06850997288bd0323047cc0da51#code
  proxy_of: '0xe9e9431b1135a06850997288bd0323047cc0da51'
  copies: 3
  family: 3e1513020c35faa70065d8627c722138
  upgradeable: 'yes'
  admin: '0xb573c94260582f0715fc477928b04a2708dd36d7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setPackSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x67dcc9c33363cc0e650738528fe4fef1d658c7ee'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e9e9431b1135a06850997288bd0323047cc0da51'
  says: this address is a proxy of the implementation whose code is checked
  for:
  - notes
- id: recover
  source: '0xe9e9431b1135a06850997288bd0323047cc0da51'
  file: contracts/BullionNFTEnum.sol
  line: 262
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: packWithSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe9e9431b1135a06850997288bd0323047cc0da51'
  file: contracts/BullionNFTEnum.sol
  line: 263
  has: if (signer != packSigner) {
  says: the recovered address must be the signer kept in storage
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xe9e9431b1135a06850997288bd0323047cc0da51'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe9e9431b1135a06850997288bd0323047cc0da51'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe9e9431b1135a06850997288bd0323047cc0da51'
  file: contracts/BullionNFTEnum.sol
  line: 132
  has: function setPackSigner(address addr) public onlyOperator {
  says: setPackSigner changes the signer and only the operator can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyop
  source: '0xe9e9431b1135a06850997288bd0323047cc0da51'
  file: contracts/BullionNFTEnum.sol
  line: 56
  has: if (msg.sender != IMToken(mtokenContract).operator()) {
  says: the operator is the one the mtoken contract names
  for:
  - evidence-2
  - what
- id: operator
  call: '0x2103e845c5e135493bb6c2a4f0b8651956ea8682'
  fn: operator()(address)
  is: '0x89Bb23E4a82E04a253d9f11767feDf321C127799'
  says: the mtoken contract names a live key as operator at the block
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x67dcc9c33363cc0e650738528fe4fef1d658c7ee'
  fn: packSigner()(address)
  is: '0x89Bb23E4a82E04a253d9f11767feDf321C127799'
  says: the signer kept in storage at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x89bb23e4a82e04a253d9f11767fedf321c127799'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: packWithSig (BullionNFTEnum.sol:262-263) compares ECDSA.recover with stored packSigner; no isValidSignature; setPackSigner (line 132, delayed via mtoken delay) rotates it."
  claims: "828474f9550f3e9c715f333155e5e2285de7f1e4fc2cc76b654572780ac03a5d"
related: []
---

## What happens

Matrixdock Gold NFT accepts packWithSig only with an ECDSA signature by the signer in its storage. If that account takes real code, its signatures are refused; an EIP-7702 delegation keeps working. The operator replaces the signer after a delay.

## Evidence

- [packWithSig](https://etherscan.io/address/0xe9e9431b1135a06850997288bd0323047cc0da51#code) recovers the signature with ECDSA and accepts only the signer in storage; the code never asks that account.
- [setPackSigner](https://etherscan.io/address/0xe9e9431b1135a06850997288bd0323047cc0da51#code) changes the signer, called by the operator the token contract names.
- The signer at the block is [0x89Bb…7799](https://etherscan.io/address/0x89Bb23E4a82E04a253d9f11767feDf321C127799), an account without code.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy of the implementation. packWithSig (BullionNFTEnum.sol, lines 247-263) recovers a signer with ECDSA and compares it with the stored packSigner; neither isValidSignature selector is in the code. setPackSigner (line 132) is onlyOperator, where the operator is read from the mtoken contract, and installs a new signer after the mtoken's delay.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the implementation.
- Ruled out: the proxy admin is a separate account that can upgrade the code; not read as a way around the signer.
- Ruled out: whether packWithSig is still called was not read; the signer's transaction count rose from 299 to 390 between block 25,000,000 and the pinned block, and the supply is 1 at both.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
