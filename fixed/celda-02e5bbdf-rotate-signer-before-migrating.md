---
id: celda-02e5bbdf-rotate-signer-before-migrating
format: 2
title: 'Celda: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are off. If the owner turns them on, a signer with real code breaks signed claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  name: Celda
  code: verified
  code_url: https://etherscan.io/address/0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa9e1216baab7ba9b57dce55a3d67e391c0778566'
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
  source: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  file: Celda.sol
  line: 1714
  has: address signer = messageHash.recover(signature);
  says: claimCelda recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  file: Celda.sol
  line: 1715
  has: require(signer == signerAddress, "Signers don't match");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  file: Celda.sol
  line: 1739
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  file: 'Celda.sol'
  line: 1707
  has: 'require(claimActive, "Claim is not active");'
  says: claimCelda, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  fn: 'claimActive()(bool)'
  is: false
  says: At the block claimActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  file: 'Celda.sol'
  lines:
  - 1731
  - 1732
  has: 'function toggleClaim() public virtual onlyOwner {'
  says: The owner can turn them on with toggleClaim
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a'
  fn: 'owner()(address)'
  is: '0xa9e1216baab7ba9b57dce55a3d67e391c0778566'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimCelda recovers ECDSA and requires the stored signerAddress (Celda.sol:1714-1715), no 1271 selector; onlyOwner setSignerAddress (1739) rotates it and the owner is a live EOA"
  claims: "2684454e4a62c7bba2e2b17293ca76f96e09a23aa34b049f94bbfa9e2c1045c8"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(claimActive, \"Claim is not active\");') that fails at the block ( fn: 'claimActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleClaim() public virtual onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "0df77ea7b28c78e14cc40790911a83ba9a29c748dd2019e4eb1e33a7f190418e"
related: []
---

## What happens

Celda checks the signer's ECDSA signature for signed claims, but claims are off. The owner can turn them on; then a signer that takes real code breaks signed claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claimCelda](https://etherscan.io/address/0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleClaim](https://etherscan.io/address/0x02e5bbdf753a2e8603a0e332e31a1a2397263e7a#code) change the signer and turn claims on, which are off; only the owner can call them.

## Reviewer notes

### Mechanism

claimCelda (Celda.sol, line 1701) recovers a signer on line 1714 and tests it on line 1715 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (Celda.sol, line 1739) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimActive() is false, so claimCelda, the signed entry, reverts at line 1707. The owner, an account without code that has sent transactions, can turn them on with toggleClaim (line 1731); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
