---
id: lookswhale69-c46608d8-rotate-signer-before-migrating
format: 2
title: 'LooksWhale69: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Sales are off. If the owner turns the signed sale on, a signer with real code breaks whale and degen mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc46608d8281a974905a6bdec48f671b76d5f22be'
  name: LooksWhale69
  code: verified
  code_url: https://etherscan.io/address/0xc46608d8281a974905a6bdec48f671b76d5f22be#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec19af89f554b66c1ff80d353cdb2919b784bb41'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 72
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc46608d8281a974905a6bdec48f671b76d5f22be'
  file: contracts/LooksWhale.sol
  line: 76
  has: if(hash.toEthSignedMessageHash().recover(signature)!=captain) revert LookAtMeIAmTheCaptainNow();
  says: cantBelieveYoureWastingGasLmao recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc46608d8281a974905a6bdec48f671b76d5f22be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc46608d8281a974905a6bdec48f671b76d5f22be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc46608d8281a974905a6bdec48f671b76d5f22be'
  file: contracts/LooksWhale.sol
  line: 135
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xc46608d8281a974905a6bdec48f671b76d5f22be'
  file: 'contracts/LooksWhale.sol'
  line: 72
  has: 'if(saleStatus != SaleStatus.WHALE_OR_DEGEN) revert SaleNotStarted();'
  says: 'cantBelieveYoureWastingGasLmao, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xc46608d8281a974905a6bdec48f671b76d5f22be'
  fn: 'saleStatus()(uint8)'
  is: 0
  says: 'At the block saleStatus() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xc46608d8281a974905a6bdec48f671b76d5f22be'
  file: 'contracts/LooksWhale.sol'
  lines:
  - 118
  - 119
  has: 'function setWhaleOrDegenOn() external onlyOwner {'
  says: 'The owner can turn the signed sale on with setWhaleOrDegenOn'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xc46608d8281a974905a6bdec48f671b76d5f22be'
  fn: 'owner()(address)'
  is: '0xec19af89f554b66c1ff80d353cdb2919b784bb41'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if(saleStatus != SaleStatus.WHALE_OR_DEGEN) revert SaleNotStarted();') that fails at the block ( fn: 'saleStatus()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setWhaleOrDegenOn() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "3d81dafa581316a8229a9b7bd2d251f61b75ba02b9bc9231cfa45bc09568156c"
related: []
---

## What happens

LooksWhale69 checks the signer's ECDSA signature for whale and degen mints, but sales are off. The owner can turn the signed sale on; then a signer that takes real code breaks whale and degen mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [cantBelieveYoureWastingGasLmao](https://etherscan.io/address/0xc46608d8281a974905a6bdec48f671b76d5f22be#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setWhaleOrDegenOn](https://etherscan.io/address/0xc46608d8281a974905a6bdec48f671b76d5f22be#code) change the signer and turn the signed sale on, which is off; only the owner can call them.

## Reviewer notes

### Mechanism

cantBelieveYoureWastingGasLmao (contracts/LooksWhale.sol, line 71) recovers a signer on line 76 and tests it on line 76 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/LooksWhale.sol, line 135) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 0, INACTIVE, so cantBelieveYoureWastingGasLmao, the signed entry, reverts at line 72. The owner, an account without code that has sent transactions, can turn the signed sale on with setWhaleOrDegenOn (line 118); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
