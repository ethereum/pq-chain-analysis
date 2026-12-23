---
id: loomisidekicks-ceaf911f-rotate-signer-before-migrating
format: 2
title: 'LoomiSidekicks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Sales are off. If the owner turns the holder sale on, a signer with real code breaks holder mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xceaf911fc2c989e7a65685af2e9fd491babba917'
  name: LoomiSidekicks
  code: verified
  code_url: https://etherscan.io/address/0xceaf911fc2c989e7a65685af2e9fd491babba917#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8053272e9236f65c57bd7eb5cee11186db10c101'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xceaf911fc2c989e7a65685af2e9fd491babba917'
  file: Loomi Sidekicks.sol
  line: 66
  has: if(hash.toEthSignedMessageHash().recover(signature)!=signer) revert NotWhitelisted();
  says: holderMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xceaf911fc2c989e7a65685af2e9fd491babba917'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xceaf911fc2c989e7a65685af2e9fd491babba917'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xceaf911fc2c989e7a65685af2e9fd491babba917'
  file: Loomi Sidekicks.sol
  line: 126
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6884efd53b2650679996d3ea206d116356da08a9'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xceaf911fc2c989e7a65685af2e9fd491babba917'
  file: 'Loomi Sidekicks.sol'
  line: 63
  has: 'if(saleStatus != SaleStatus.HOLDER) revert SaleNotStarted();'
  says: 'holderMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xceaf911fc2c989e7a65685af2e9fd491babba917'
  fn: 'saleStatus()(uint8)'
  is: 0
  says: 'At the block saleStatus() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xceaf911fc2c989e7a65685af2e9fd491babba917'
  file: 'Loomi Sidekicks.sol'
  lines:
  - 106
  - 107
  has: 'function setHolderMintOn() external onlyOwner {'
  says: 'The owner can turn the holder sale on with setHolderMintOn'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xceaf911fc2c989e7a65685af2e9fd491babba917'
  fn: 'owner()(address)'
  is: '0x8053272e9236f65c57bd7eb5cee11186db10c101'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if(saleStatus != SaleStatus.HOLDER) revert SaleNotStarted();') that fails at the block ( fn: 'saleStatus()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setHolderMintOn() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "50bebf5e7481fbd2a5751cbffef2a0dbf1a1f6e3e77a5364b96e8c73cb604c7c"
related: []
---

## What happens

LoomiSidekicks checks the signer's ECDSA signature for holder mints, but sales are off. The owner can turn the holder sale on; then a signer that takes real code breaks holder mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [holderMint](https://etherscan.io/address/0xceaf911fc2c989e7a65685af2e9fd491babba917#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setHolderMintOn](https://etherscan.io/address/0xceaf911fc2c989e7a65685af2e9fd491babba917#code) change the signer and turn the holder sale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x6884…08a9](https://etherscan.io/address/0x6884efd53b2650679996d3ea206d116356da08a9), an account without code.

## Reviewer notes

### Mechanism

holderMint (Loomi Sidekicks.sol, line 62) recovers a signer on line 66 and tests it on line 66 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Loomi Sidekicks.sol, line 126) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 0, INACTIVE, so holderMint, the signed entry, reverts at line 63. The owner, an account without code that has sent transactions, can turn the holder sale on with setHolderMintOn (line 106); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
