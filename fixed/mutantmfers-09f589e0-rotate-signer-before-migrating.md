---
id: mutantmfers-09f589e0-rotate-signer-before-migrating
format: 2
title: 'MutantMfers: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is off. If the owner turns it on, a signer with real code breaks free claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  name: MutantMfers
  code: verified
  code_url: https://etherscan.io/address/0x09f589e03381b767939ce118a209d474cc6d52fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x307ead9d76b49390f9bfa9293bd5c6367798033b'
value:
  usd: 52
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  file: MutantMfers.sol
  line: 1398
  has: return ECDSA.recover(hash, signature) == signerAddress;
  says: verifySender recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  file: MutantMfers.sol
  line: 1532
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  fn: signerAddress()(address)
  is: '0x3d38ded5bc03df67f189448417ffc4734078ae38'
  says: The signer it keeps in storage is 0x3d38ded5bc03df67f189448417ffc4734078ae38 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3d38ded5bc03df67f189448417ffc4734078ae38'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  file: 'MutantMfers.sol'
  line: 1365
  has: 'require( isActive,                            "Sale must be active to mint 3DMutantMfers" );'
  says: 'freeClaimMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  fn: 'isActive()(bool)'
  is: false
  says: 'At the block isActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  file: 'MutantMfers.sol'
  lines:
  - 1498
  - 1500
  has: 'function setActive(bool isActive_) external onlyOwner {'
  says: 'The owner can turn it on with setActive'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x09f589e03381b767939ce118a209d474cc6d52fc'
  fn: 'owner()(address)'
  is: '0x307ead9d76b49390f9bfa9293bd5c6367798033b'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require( isActive,                            \"Sale must be active to mint 3DMutan) that fails at the block ( fn: 'isActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setActive(bool isActive_) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "e3fce9f4198e5c86e8795c83a40b458f9b92c5bc468112645a777710500e0f1a"
related: []
---

## What happens

MutantMfers checks the signer's ECDSA signature for free claims, but the sale is off. The owner can turn it on; then a signer that takes real code breaks free claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySender](https://etherscan.io/address/0x09f589e03381b767939ce118a209d474cc6d52fc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setActive](https://etherscan.io/address/0x09f589e03381b767939ce118a209d474cc6d52fc#code) change the signer and turn the sale on, which is off; only the owner can call them.
- The signer at the block is [0x3d38…ae38](https://etherscan.io/address/0x3d38ded5bc03df67f189448417ffc4734078ae38), an account without code.

## Reviewer notes

### Mechanism

verifySender (MutantMfers.sol, line 1384) recovers a signer on line 1398 and tests it on line 1398 against the signer it keeps in storage (signerAddress() returns 0x3d38ded5bc03df67f189448417ffc4734078ae38). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (MutantMfers.sol, line 1532) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isActive() is false, so freeClaimMint, the signed entry, reverts at line 1365. The owner, an account without code that has sent transactions, can turn it on with setActive (line 1498); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
