---
id: doglinsnft-cc590e71-rotate-signer-before-migrating
format: 2
title: 'DoglinsNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed waves are closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  name: DoglinsNFT
  code: verified
  code_url: https://etherscan.io/address/0xcc590e715a0d01e0b612709a083bc65982d1731e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc72ac10a366c8424cc5d1d419703adace7534907'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  file: contracts/DoglinsNFT.sol
  line: 58
  has: return ECDSA.recover(
  says: isAllowed recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  file: contracts/DoglinsNFT.sol
  line: 61
  has: ) == _signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  file: contracts/DoglinsNFT.sol
  line: 192
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  file: 'DoglinsNFT.sol'
  line: 73
  has: 'require(firstWave, "This wave is closed");'
  says: 'mintWaveOne reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  fn: 'firstWave()(bool)'
  is: false
  says: 'firstWave at the block: mintWaveOne is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  file: 'DoglinsNFT.sol'
  lines: [156, 157]
  has: 'function toggleFirstWave() external onlyOwner { firstWave = !firstWave;'
  says: 'the owner can open a wave with toggleFirstWave'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  fn: 'owner()(address)'
  is: '0xc72ac10a366c8424cc5d1d419703adace7534907'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-also-1
  source: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  file: 'DoglinsNFT.sol'
  line: 88
  has: 'require(thirdWave, "This wave is closed");'
  says: 'mintWaveThree, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  fn: 'thirdWave()(bool)'
  is: false
  says: 'the switch mintWaveThree needs is off at the block'
  for: [what, notes]
- id: shut-also-1-setter
  source: '0xcc590e715a0d01e0b612709a083bc65982d1731e'
  file: 'DoglinsNFT.sol'
  lines: [164, 165]
  has: 'function toggleThirdWave() external onlyOwner { thirdWave = !thirdWave;'
  says: 'the owner can reopen mintWaveThree'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isAllowed (DoglinsNFT.sol:58-61) compares ECDSA.recover with stored _signer, no 1271 selector; setSigner (line 192) is onlyOwner and owner 0xc72a\u2026 is a live EOA."
  claims: "fcacffb3e4bb069c984934445abc15ed3e98b9b9d609bf30bb34b6dad3a1294a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWaveOne is shut at the block (firstWave() read; DoglinsNFT.sol:73); the owner can reopen it with toggleFirstWave (line 156); recovery against the signer, no 1271 selector."
  claims: "cefb563b1f6bf324a5cede6b8dc714284dd38f3c9a2f3f0db665f98564c019c9"
related: []
---

## What happens

DoglinsNFT's mintWaveOne checks the stored signer's ECDSA signature, and at the block mintWaveOne is shut: waves one and three are closed. The owner can open a wave; then a signer that takes real code breaks mintWaveOne. The signer can be replaced first.

## Evidence

- [isAllowed](https://etherscan.io/address/0xcc590e715a0d01e0b612709a083bc65982d1731e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xcc590e715a0d01e0b612709a083bc65982d1731e#code) changes the signer; only the owner can call it.
- At the block waves one and three are closed; the owner can open a wave with [toggleFirstWave](https://etherscan.io/address/0xcc590e715a0d01e0b612709a083bc65982d1731e#code).

## Reviewer notes

### Mechanism

isAllowed (contracts/DoglinsNFT.sol, line 57) recovers a signer on line 58 and tests it on line 61 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/DoglinsNFT.sol, line 192) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: firstWave() and thirdWave() are false, so mintWaveOne reverts at line 73 and mintWaveThree at line 88. The owner, an account without code that has sent transactions, can open them with toggleFirstWave (line 156) or toggleThirdWave (line 164); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
