---
id: pass-e0e19aa0-rotate-signer-before-migrating
format: 2
title: 'Pass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The claim period has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0e19aa07cb819664001adffea6a176a75897899'
  name: Pass
  code: verified
  code_url: https://etherscan.io/address/0xe0e19aa07cb819664001adffea6a176a75897899#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae1b0edfd2bed6be0abd7e9377f3a85b19225b1f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe0e19aa07cb819664001adffea6a176a75897899'
  file: contracts/Pass.sol
  line: 89
  has: address signer = ecrecover(digest, vSig, rSig, sSig);
  says: claimPass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe0e19aa07cb819664001adffea6a176a75897899'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe0e19aa07cb819664001adffea6a176a75897899'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe0e19aa07cb819664001adffea6a176a75897899'
  file: contracts/Pass.sol
  line: 90
  has: require(signer == owner(), "Signature is not from the owner");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xe0e19aa07cb819664001adffea6a176a75897899'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe0e19aa07cb819664001adffea6a176a75897899'
  fn: owner()(address)
  is: '0xae1b0edfd2bed6be0abd7e9377f3a85b19225b1f'
  says: Its owner is 0xae1b0edfd2bed6be0abd7e9377f3a85b19225b1f at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xae1b0edfd2bed6be0abd7e9377f3a85b19225b1f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe0e19aa07cb819664001adffea6a176a75897899'
  file: 'Pass.sol'
  line: 80
  has: 'require(block.timestamp < claimUntil, "Claim period has been ended");'
  says: 'claimPass reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe0e19aa07cb819664001adffea6a176a75897899'
  fn: 'claimUntil()(uint256)'
  is: 1631282400
  says: 'claimUntil at the block: claimPass is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe0e19aa07cb819664001adffea6a176a75897899'
  file: 'Pass.sol'
  lines: [39, 40]
  has: 'function setClaimUntil(uint256 _claimUntil) external onlyOwner { claimUntil = _claimUntil;'
  says: 'the owner can extend it with setClaimUntil'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe0e19aa07cb819664001adffea6a176a75897899'
  fn: 'owner()(address)'
  is: '0xae1b0edfd2bed6be0abd7e9377f3a85b19225b1f'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimPass is shut at the block (claimUntil() read; Pass.sol:80); the owner can reopen it with setClaimUntil (line 39); recovery against the signer, no 1271 selector."
  claims: "632fd9538f409f9be24c8c32dff99b852bb6c456948ad3ae8be30ccfc0631ec3"
related: []
---

## What happens

Pass's claimPass checks its owner's ECDSA signature, and at the block claimPass is shut: the claim period ended in September 2021. The owner can extend it; then a signer that takes real code breaks claimPass. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [claimPass](https://etherscan.io/address/0xe0e19aa07cb819664001adffea6a176a75897899#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setClaimUntil](https://etherscan.io/address/0xe0e19aa07cb819664001adffea6a176a75897899#code) change the signer and reopen claimPass, which is shut at the block.
- The signer at the block is [0xae1b…5b1f](https://etherscan.io/address/0xae1b0edfd2bed6be0abd7e9377f3a85b19225b1f), an account without code.

## Reviewer notes

### Mechanism

claimPass (contracts/Pass.sol, line 74) recovers a signer on line 89 and tests it on line 90 against its owner (owner() returns 0xae1b0edfd2bed6be0abd7e9377f3a85b19225b1f). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimUntil() is 1631282400 (September 2021), so claimPass reverts at line 80. The owner, an account without code that has sent transactions, can extend it with setClaimUntil (line 39); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
