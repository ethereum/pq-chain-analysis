---
id: bitmapregistryminter-1f34fa21-rotate-signer-before-migrating
format: 2
title: 'BitmapRegistryMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintDay is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  name: BitmapRegistryMinter
  code: verified
  code_url: https://etherscan.io/address/0x1f34fa2149aa7f785723215028bfc50e90fd7bcf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a21be2964180254724a3a48b68608463175bde1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  file: BitmapRegistryMinter.sol
  line: 3261
  has: return ethSignedMessageHash.recover(signature) == signerAddress;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  file: BitmapRegistryMinter.sol
  line: 3391
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  fn: signerAddress()(address)
  is: '0xbc152a059586d4cd2cd13261ac79ee08b06603f2'
  says: The signer it keeps in storage is 0xbc152a059586d4cd2cd13261ac79ee08b06603f2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbc152a059586d4cd2cd13261ac79ee08b06603f2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-condition
  source: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  file: BitmapRegistryMinter.sol
  line: 3191
  has: if (!isMintActive) revert MintingPaused();
  says: mintDay, the caller of _verifySignature, reverts while minting is paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-paused
  call: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  fn: isMintActive()(bool)
  is: false
  says: Minting is paused at the block
  for:
  - what
  - evidence-3
  - notes
- id: mint-setter
  source: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  file: BitmapRegistryMinter.sol
  lines:
  - 3382
  - 3383
  has: function setMintActive(bool _active) external onlyOwner { isMintActive = _active;
  says: The owner can resume minting
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  fn: owner()(address)
  is: '0x9a21be2964180254724a3a48b68608463175bde1'
  says: The owner is an account without code that can resume minting and replace the signer
  for:
  - what
  - action
  - evidence-2
  - notes
- id: shut-condition
  source: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  file: 'BitmapRegistryMinter.sol'
  line: 3191
  has: 'if (!isMintActive) revert MintingPaused();'
  says: 'mintDay reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  fn: 'isMintActive()(bool)'
  is: false
  says: 'isMintActive at the block: mintDay is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  file: 'BitmapRegistryMinter.sol'
  lines: [3382, 3383]
  has: 'function setMintActive(bool _active) external onlyOwner { isMintActive = _active;'
  says: 'the owner can turn it on with setMintActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x1f34fa2149aa7f785723215028bfc50e90fd7bcf'
  fn: 'owner()(address)'
  is: '0x9a21be2964180254724a3a48b68608463175bde1'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 3261 recovers with ECDSA against stored signerAddress, no 1271 selector; owner-only setSignerAddress (3391) rotates it; signer 0xbc15\u202603f2 has no code; owner is a live account."
  claims: "8f651b93584bcd9ed52e4e96bf533b8d2b464377037ba463f3a7759119773729"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintDay reverts while isMintActive() is false (BitmapRegistryMinter.sol:3191); the owner can resume it with setMintActive (line 3382)."
  claims: "f422aaa7e602e775018c740f0e2e303cfa7e0c1713f1948db48e1c2f07fe6f56"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintDay is shut at the block (isMintActive() read; BitmapRegistryMinter.sol:3191); the owner can reopen it with setMintActive (line 3382); recovery against the signer, no 1271 selector."
  claims: "13682b246f6f25a4a1c329621fd2673c5cd7bee3e8c1bb6ae4d546baac101437"
related: []
---

## What happens

BitmapRegistryMinter's mintDay checks the stored signer's ECDSA signature, and at the block mintDay is shut: isMintActive is off. The owner can turn it on; then a signer that takes real code breaks mintDay. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintDay](https://etherscan.io/address/0x1f34fa2149aa7f785723215028bfc50e90fd7bcf#code) reverts while minting is paused, then recovers the signature with ECDSA against the stored signer.
- At the block isMintActive is off; the owner can turn it on with [setMintActive](https://etherscan.io/address/0x1f34fa2149aa7f785723215028bfc50e90fd7bcf#code).
- Minting is paused. The signer is [0xbc15…03f2](https://etherscan.io/address/0xbc152a059586d4cd2cd13261ac79ee08b06603f2), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (BitmapRegistryMinter.sol, line 3246) recovers a signer on line 3261 and tests it on line 3261 against the signer it keeps in storage (signerAddress() returns 0xbc152a059586d4cd2cd13261ac79ee08b06603f2). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (BitmapRegistryMinter.sol, line 3391) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isMintActive() is false and mintDay reverts on line 3191. The owner, an account without code that has sent transactions, can resume it with setMintActive (line 3382); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: isMintActive() is false at the block, so mintDay reverts (line 3191). The owner, an account without code that has sent transactions, can turn it on with setMintActive (line 3382); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused mint and the owner's way to resume it; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
