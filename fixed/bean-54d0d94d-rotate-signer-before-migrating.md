---
id: bean-54d0d94d-rotate-signer-before-migrating
format: 2
title: 'Bean: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The contract is paused. If the owner unpauses it, a signer with real code breaks signed claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  name: Bean
  code: verified
  code_url: https://etherscan.io/address/0x54d0d94da2bb11426a8c671f07314bac24320498#code
  copies: 4
  family: be4bc372cc1a5aab88a09a631fbf41bf
  upgradeable: 'no'
  admin: '0xcfc4b2bcdffc9005a870963fae566054beb6ecd3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignatureManager before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  file: contracts/Bean.sol
  line: 73
  has: require(signatureManager == message.toEthSignedMessageHash().recover(_signature), "invalid signature");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  file: contracts/Bean.sol
  line: 103
  has: function setSignatureManager
  says: setSignatureManager changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  fn: signatureManager()(address)
  is: '0x706ddc29b3fc5ce86b78bf9aafd2b155c1772a4d'
  says: The signer it keeps in storage is 0x706ddc29b3fc5ce86b78bf9aafd2b155c1772a4d at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x706ddc29b3fc5ce86b78bf9aafd2b155c1772a4d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  file: '@openzeppelin/contracts/security/Pausable.sol'
  line: 72
  has: 'require(!paused(), "Pausable: paused");'
  says: claim, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  fn: 'paused()(bool)'
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  file: 'contracts/Bean.sol'
  lines:
  - 115
  - 116
  has: 'function unpause() external onlyOwner whenPaused {'
  says: The owner can unpause it with unpause
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  fn: 'owner()(address)'
  is: '0xcfc4b2bcdffc9005a870963fae566054beb6ecd3'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: claim-paused
  source: '0x54d0d94da2bb11426a8c671f07314bac24320498'
  file: 'contracts/Bean.sol'
  line: 56
  has: ') external whenNotPaused nonReentrant {'
  says: claim, the signed entry, runs only when the contract is not paused
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!paused(), \"Pausable: paused\");') that fails at the block ( fn: 'paused()(bool)'  is: true ); the owner, an account without code, can reopen it ('function unpause() external onlyOwner whenPaused {'). Every claim is backed by a check that passed on the node."
  claims: "f8748e06d76edcd46ea60e7abf6d1e2fca53354670492ccbc625890d1e30eec6"
related: []
---

## What happens

Bean checks the signer's ECDSA signature for signed claims, but the contract is paused. The owner can unpause it; then a signer that takes real code breaks signed claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claim](https://etherscan.io/address/0x54d0d94da2bb11426a8c671f07314bac24320498#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureManager and unpause](https://etherscan.io/address/0x54d0d94da2bb11426a8c671f07314bac24320498#code) change the signer and unpause the contract, which is paused; only the owner can call them.
- The signer at the block is [0x706d…2a4d](https://etherscan.io/address/0x706ddc29b3fc5ce86b78bf9aafd2b155c1772a4d), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/Bean.sol, line 49) recovers a signer on line 73 and tests it on line 73 against the signer it keeps in storage (signatureManager() returns 0x706ddc29b3fc5ce86b78bf9aafd2b155c1772a4d). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureManager (contracts/Bean.sol, line 103) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so claim, the signed entry, reverts at line 72. The owner, an account without code that has sent transactions, can unpause it with unpause (line 115); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
