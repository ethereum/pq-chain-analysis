---
id: metropass-dfe07170-rotate-signer-before-migrating
format: 2
title: 'MetroPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is off. If the owner starts it, a signer with real code breaks pass mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  name: MetroPass
  code: verified
  code_url: https://etherscan.io/address/0xdfe071702852081a82818f404f1e745cbf6ac527#code
  copies: 1
  admin: '0x2f6c47459a02cde6c331505db2194db6af68c332'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  file: contracts/nfts/metro-pass/MetroPass.sol
  line: 59
  has: address signer = verifyHash(addressHash, signatureR, signatureVS);
  says: mintPass recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  file: contracts/nfts/metro-pass/MetroPass.sol
  line: 60
  has: require(signer == signerAddress, "Not whitelisted");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  file: contracts/nfts/metro-pass/MetroPass.sol
  line: 29
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  fn: signerAddress()(address)
  is: '0x5e12ca601e60ace7376453c4c434665b33541fe0'
  says: The signer it keeps in storage is 0x5e12ca601e60ace7376453c4c434665b33541fe0 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5e12ca601e60ace7376453c4c434665b33541fe0'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  file: 'contracts/nfts/metro-pass/MetroPass.sol'
  line: 54
  has: 'require(saleActive, "Sale is not active");'
  says: 'mintPass, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  fn: 'saleActive()(bool)'
  is: false
  says: 'At the block saleActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  file: 'contracts/nfts/metro-pass/MetroPass.sol'
  lines:
  - 45
  - 46
  has: 'function startSale() public onlyOwner {'
  says: 'The owner can start it with startSale'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xdfe071702852081a82818f404f1e745cbf6ac527'
  fn: 'owner()(address)'
  is: '0x2f6c47459a02cde6c331505db2194db6af68c332'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(saleActive, \"Sale is not active\");') that fails at the block ( fn: 'saleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function startSale() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "72e3954cafe66b22990beb4ff233e10f95c4b0e698fce23ddf457526b7208186"
related: []
---

## What happens

MetroPass checks the signer's ECDSA signature for pass mints, but the sale is off. The owner can start it; then a signer that takes real code breaks pass mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintPass](https://etherscan.io/address/0xdfe071702852081a82818f404f1e745cbf6ac527#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and startSale](https://etherscan.io/address/0xdfe071702852081a82818f404f1e745cbf6ac527#code) change the signer and start the sale, which is off; only the owner can call them.
- The signer at the block is [0x5e12…1fe0](https://etherscan.io/address/0x5e12ca601e60ace7376453c4c434665b33541fe0), an account without code.

## Reviewer notes

### Mechanism

mintPass (contracts/nfts/metro-pass/MetroPass.sol, line 53) recovers a signer on line 59 and tests it on line 60 against the signer it keeps in storage (signerAddress() returns 0x5e12ca601e60ace7376453c4c434665b33541fe0). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/nfts/metro-pass/MetroPass.sol, line 29) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleActive() is false, so mintPass, the signed entry, reverts at line 54. The owner, an account without code that has sent transactions, can start it with startSale (line 45); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
