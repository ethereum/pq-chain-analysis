---
id: tbone-51c8d18d-rotate-signer-before-migrating
format: 2
title: 'TBone: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both claim phases are off. If the owner opens one, a signer with real code breaks TBONE claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  name: TBone
  code: verified
  code_url: https://etherscan.io/address/0x51c8d18d3b164659c200ae06980da8f5dd4990ec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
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
  source: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  file: contracts/TBone.sol
  line: 83
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  file: contracts/TBone.sol
  line: 78
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  file: 'contracts/TBone.sol'
  line: 36
  has: 'require(phaseOneOpen, "Phase 1 not active");'
  says: 'claimTbonePhaseOne, a signed entry, reverts in isSecured unless phase one is open'
  for:
  - what
  - justification
  - notes
- id: guard-condition-2
  source: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  file: 'contracts/TBone.sol'
  line: 39
  has: 'require(phaseTwoOpen, "Phase 2 not active");'
  says: 'claimTbonePhaseTwo, the other signed entry, reverts in isSecured unless phase two is open'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  fn: 'phaseOneOpen()(bool)'
  is: false
  says: 'At the block phase one is off'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-2
  call: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  fn: 'phaseTwoOpen()(bool)'
  is: false
  says: 'At the block phase two is off'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter
  source: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  file: 'contracts/TBone.sol'
  line: 44
  has: 'function togglePhaseOne() external onlyOwner {'
  says: 'The owner can open phase one with togglePhaseOne'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter-2
  source: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  file: 'contracts/TBone.sol'
  line: 48
  has: 'function togglePhaseTwo() external onlyOwner {'
  says: 'The owner can open phase two with togglePhaseTwo'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x51c8d18d3b164659c200ae06980da8f5dd4990ec'
  fn: 'owner()(address)'
  is: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
  says: 'The owner, who can reopen the claims, is this account'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
  is: empty
  says: 'The owner is an account without code'
  for:
  - notes
- id: owner-nonce
  nonce: '0x614483a30e0de7417b0cd9e3b66d9ef83c65a520'
  min: 540
  says: 'The owner has sent transactions'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: TBone.sol:83 compares ECDSA.recover only to the stored signer, no 1271 selector is in the code, and setSigner (line 78, onlyOwner) lets the live owner 0x6144\u2026a520 rotate it."
  claims: "3e36e7a401d953229494eb6039ff32cfab50c73fd5eb21ef2a2a7016a8a76a2f"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isSecured (TBone.sol:36,39) runs before isAuthorized on both claims; phaseOneOpen and phaseTwoOpen are false; togglePhaseOne/Two (lines 44,48) are onlyOwner, owner a live EOA"
  claims: "7dc89f291c9d9359ce615db9882a3a33fddd93e622af26974008efbcfd7a0add"
related: []
---

## What happens

TBone checks the signer's ECDSA signature for TBONE claims, but both claim phases are off. The owner can open a phase; then a signer that takes real code breaks the claims. EIP-7702 delegations still work. setSigner changes the signer.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x51c8d18d3b164659c200ae06980da8f5dd4990ec#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner, togglePhaseOne and togglePhaseTwo](https://etherscan.io/address/0x51c8d18d3b164659c200ae06980da8f5dd4990ec#code) change the signer and open the claim phases, which are off; only the owner can call them.

## Reviewer notes

### Mechanism

isAuthorized (contracts/TBone.sol, line 82) recovers a signer on line 83 and tests it on line 83 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/TBone.sol, line 78) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phaseOneOpen() and phaseTwoOpen() are false, so claimTbonePhaseOne and claimTbonePhaseTwo, the signed entries, revert in isSecured (lines 36 and 39). The owner, an account without code that has sent transactions, can open them with togglePhaseOne (line 44) and togglePhaseTwo (line 48); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
