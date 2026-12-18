---
id: nft721a-87937af7-rotate-signer-before-migrating
format: 2
title: 'NFT721A: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The supply is full. If the owner raises the cap, a signer with real code breaks mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  name: NFT721A
  code: verified
  code_url: https://etherscan.io/address/0x87937af71fb58217a7aad3674b69c60795cec4bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdcdce122475376927f82f2b3d2cc43fca271a6a1'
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
  source: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  file: contracts/NFT721A.sol
  line: 110
  has: return signer == recoverSigner(hash, signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  file: contracts/NFT721A.sol
  line: 31
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  fn: signer()(address)
  is: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  says: The signer it keeps in storage is 0x956e09208c07caacab72f2cca39b3ed0769fecc8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  file: contracts/NFT721A.sol
  line: 58
  has: _currentIndex + quantity <= maxCount,
  says: mint needs the next tokens within maxCount
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap
  call: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  fn: maxCount()(uint256)
  is: '1960'
  says: The cap is 1,960 tokens
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: minted
  storage: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  slot: 0
  is: '0x00000000000000000000000000000000000000000000000000000000000007a8'
  says: _currentIndex (slot 0) is 1,960, so no quantity fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  file: contracts/NFT721A.sol
  lines:
  - 21
  - 23
  has: 'function setMaxCount(uint256 _maxCount) public onlyOwner {'
  says: The owner can raise the cap
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x87937af71fb58217a7aad3674b69c60795cec4bc'
  fn: owner()(address)
  is: '0xdcdce122475376927f82f2b3d2cc43fca271a6a1'
  says: The owner can raise the cap and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xdcdce122475376927f82f2b3d2cc43fca271a6a1'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xdcdce122475376927f82f2b3d2cc43fca271a6a1'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint checks ecrecover against stored signer (NFT721A.sol:110,118) with no 1271 path; owner-only setSigner (line 31) rotates it; signer 0x956e\u2026ecc8 has no code and the owner is live"
  claims: "11c210263a3341df710ed1c2a3dde13a217070ba3367bb44d3e8b6e05e857602"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint's matchAddressSigner (NFT721A.sol:110) is the only recover; _currentIndex 1960 = maxCount; live EOA owner can setMaxCount and setSigner"
  claims: "25e37ca2d0e56b0ac981586ee380244e435db755c80099f4e685d33da3654bc6"
related: []
---

## What happens

NFT721A's mint, its only signed function, is dormant: all 1,960 tokens of the cap exist. The owner can raise the cap; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x87937af71fb58217a7aad3674b69c60795cec4bc#code) needs the new tokens within the cap, then checks an ECDSA signature against the stored signer.
- [setMaxCount and setSigner](https://etherscan.io/address/0x87937af71fb58217a7aad3674b69c60795cec4bc#code) raise the cap and replace the signer; only the owner can call them.
- The cap is 1,960 and 1,960 tokens exist; the owner is [0xdcdc…a6a1](https://etherscan.io/address/0xdcdce122475376927f82f2b3d2cc43fca271a6a1), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/NFT721A.sol, line 105) recovers a signer on line 110 and tests it on line 110 against the signer it keeps in storage (signer() returns 0x956e09208c07caacab72f2cca39b3ed0769fecc8). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/NFT721A.sol, line 31) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint (line 58) needs _currentIndex + quantity <= maxCount; both are 1,960 at the block, and _currentIndex never falls. matchAddressSigner is called only from mint. The owner (no code, has sent transactions) can raise the cap with setMaxCount (lines 21 to 23).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the full supply (1,960 of a 1,960 cap) and how it reopens; migration notice and rating stand.
