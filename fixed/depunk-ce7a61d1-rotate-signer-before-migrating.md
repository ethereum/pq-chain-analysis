---
id: depunk-ce7a61d1-rotate-signer-before-migrating
format: 2
title: 'DePunk: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The lifetime mint count has reached its cap. The owner can upgrade the contract."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  name: DePunk
  code: verified
  code_url: https://etherscan.io/address/0x18a2c00163140cb8c04ce0a948f9ec64165792d4#code
  proxy_of: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  copies: 2
  family: cdf2aab3fd2a52c5f4c9b13c8d1ba2b4
  upgradeable: 'yes'
  admin: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 2497
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  line: 361
  has: address recoveredSigner = _recoverSigner(ethSignedMessageHash, signature);
  says: mintDePunksWithSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  line: 362
  has: 'require(recoveredSigner == signerAddress, "DePunk: Invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  lines: [530, 532]
  has: signerAddress = _signerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  fn: signerAddress()(address)
  is: '0x1d19b2f358cf27eb0b7adb9d924db47addfd7197'
  says: The signer it keeps in storage is 0x1d19b2f358cf27eb0b7adb9d924db47addfd7197 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x1d19b2f358cf27eb0b7adb9d924db47addfd7197'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: guard-1
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  line: 352
  has: _currentTokenId + numberOfTokens > maxSupply
  says: 'Verified guard or reopening control: _currentTokenId + numberOfTokens > maxSupply'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  line: 369
  has: _currentTokenId++
  says: 'Verified guard or reopening control: _currentTokenId++'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  line: 1159
  has: _authorizeUpgrade(address newImplementation) internal override onlyOwner
  says: 'Verified guard or reopening control: _authorizeUpgrade(address newImplementation) internal override onlyOwner'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  fn: maxSupply()(uint256)
  is: 10000
  says: maxSupply at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  storage: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  slot: 1
  is: 10000
  says: The last issued ID is 10,000
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  fn: owner()(address)
  is: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lifetime mint count has reached its cap. The owner can upgrade the contract."
  claims: "cee178092962007fcc1bee9764d43427aaab1e5a92659ede27fde7a5b2f23a39"
related: []
---

## What happens

DePunk cannot mint another token with a signed ticket. It has issued all 10,000 token IDs. Burns do not reset the counter. The owner can upgrade the contract. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- The [signed mint](https://etherscan.io/address/0x18a2c00163140cb8c04ce0a948f9ec64165792d4#code) checks the last issued ID against the cap.
- [setSignerAddress](https://etherscan.io/address/0x18a2c00163140cb8c04ce0a948f9ec64165792d4#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1d19…7197](https://etherscan.io/address/0x1d19b2f358cf27eb0b7adb9d924db47addfd7197), an account without code.

## Reviewer notes

### Mechanism

mintDePunksWithSignature (src/DePunk.sol, line 340) recovers a signer on line 361 and tests it on line 362 against the signer it keeps in storage (signerAddress() returns 0x1d19b2f358cf27eb0b7adb9d924db47addfd7197). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (src/DePunk.sol, line 532) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The monotonic counter is full even though fewer tokens are in circulation.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
