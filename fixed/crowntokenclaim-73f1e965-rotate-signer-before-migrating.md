---
id: crowntokenclaim-73f1e965-rotate-signer-before-migrating
format: 2
title: 'CrownTokenClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The claim window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  name: CrownTokenClaim
  code: verified
  code_url: https://etherscan.io/address/0x73f1e965b99d99cd2094dee746bb3c09180e0de9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b77f6d5542f6351dda3869c2b269553fb4d0734'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  file: contracts/CrownTokenClaim.sol
  line: 94
  has: return ecrecover(ethSignedMessageHash, v, r, s) == verifier;
  says: validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  file: contracts/CrownTokenClaim.sol
  line: 43
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  fn: verifier()(address)
  is: '0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d'
  says: The signer it keeps in storage is 0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  file: 'CrownTokenClaim.sol'
  line: 27
  has: 'require(startTime <= block.timestamp && block.timestamp <= endTime, "Inactive");'
  says: 'claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  fn: 'endTime()(uint256)'
  is: 1684933200
  says: 'endTime at the block: claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  file: 'CrownTokenClaim.sol'
  lines: [48, 51]
  has: 'function setActiveTime(uint256 _startTime, uint256 _endTime) external onlyOwner { require(_endTime > _startTime, "Invalid input"); startTime = _startTime; endTime = _endTime;'
  says: 'the owner can set a new window with setActiveTime'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x73f1e965b99d99cd2094dee746bb3c09180e0de9'
  fn: 'owner()(address)'
  is: '0x6b77f6d5542f6351dda3869c2b269553fb4d0734'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 94 compares ecrecover with the stored verifier and no 1271 selector exists; setVerifier (line 43) is onlyOwner; verifier 0x9f6b\u2026b68d has no code; owner is a live EOA."
  claims: "7ea897c699bda832db5c2c141bb79c18c006602c8ed78e6f1bce889a4993f12a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is shut at the block (endTime() read; CrownTokenClaim.sol:27); the owner can reopen it with setActiveTime (line 48); recovery against the signer, no 1271 selector."
  claims: "b9a79cb6abc561495446c3038a4d0ee46610afe80d18c1a2a5cb5aacae24ac00"
related: []
---

## What happens

CrownTokenClaim's claim checks the stored signer's ECDSA signature, and at the block claim is shut: the claim window ended in May 2023. The owner can set a new window; then a signer that takes real code breaks claim. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validSignature](https://etherscan.io/address/0x73f1e965b99d99cd2094dee746bb3c09180e0de9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier and setActiveTime](https://etherscan.io/address/0x73f1e965b99d99cd2094dee746bb3c09180e0de9#code) change the signer and reopen claim, which is shut at the block.
- The signer at the block is [0x9f6b…b68d](https://etherscan.io/address/0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d), an account without code.

## Reviewer notes

### Mechanism

validSignature (contracts/CrownTokenClaim.sol, line 91) recovers a signer on line 94 and tests it on line 94 against the signer it keeps in storage (verifier() returns 0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/CrownTokenClaim.sol, line 43) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: endTime() is 1684933200 (May 2023), so claim reverts at line 27. The owner, an account without code that has sent transactions, can set a new window with setActiveTime (line 48); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
