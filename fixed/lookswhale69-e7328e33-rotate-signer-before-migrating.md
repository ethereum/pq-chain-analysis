---
id: lookswhale69-e7328e33-rotate-signer-before-migrating
format: 2
title: 'LooksWhale69: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'CantBelieveYoureWastingGasLmao is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7328e3332f478c004e6eaf701c640399e4be92e'
  name: LooksWhale69
  code: verified
  code_url: https://etherscan.io/address/0xe7328e3332f478c004e6eaf701c640399e4be92e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec19af89f554b66c1ff80d353cdb2919b784bb41'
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
  source: '0xe7328e3332f478c004e6eaf701c640399e4be92e'
  file: contracts/LooksWhale.sol
  line: 75
  has: if(hash.toEthSignedMessageHash().recover(signature)!=captain) revert LookAtMeIAmTheCaptainNow();
  says: cantBelieveYoureWastingGasLmao recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe7328e3332f478c004e6eaf701c640399e4be92e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe7328e3332f478c004e6eaf701c640399e4be92e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe7328e3332f478c004e6eaf701c640399e4be92e'
  file: contracts/LooksWhale.sol
  line: 134
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xe7328e3332f478c004e6eaf701c640399e4be92e'
  file: 'LooksWhale.sol'
  line: 72
  has: 'if(saleStatus != SaleStatus.WHALE_OR_DEGEN) revert SaleNotStarted();'
  says: 'cantBelieveYoureWastingGasLmao reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe7328e3332f478c004e6eaf701c640399e4be92e'
  fn: 'saleStatus()(uint8)'
  is: 0
  says: 'saleStatus at the block: cantBelieveYoureWastingGasLmao is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xe7328e3332f478c004e6eaf701c640399e4be92e'
  file: 'LooksWhale.sol'
  lines: [117, 118]
  has: 'function setWhaleOrDegenOn() external onlyOwner { saleStatus = SaleStatus.WHALE_OR_DEGEN;'
  says: 'the owner can set the state it needs with setWhaleOrDegenOn'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xe7328e3332f478c004e6eaf701c640399e4be92e'
  fn: 'owner()(address)'
  is: '0xec19af89f554b66c1ff80d353cdb2919b784bb41'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: LooksWhale.sol:75 compares an ECDSA recovery with stored captain, no 1271 selector in code; onlyOwner setSigner (line 134) rotates it and the owner is a live EOA"
  claims: "eee1bcf9ddb5d1817e2ced884ab428231d18cb4479cc77c210e89d42b9357dad"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cantBelieveYoureWastingGasLmao is shut at the block (saleStatus() read; LooksWhale.sol:72); the owner can reopen it with setWhaleOrDegenOn (line 117); recovery against the signer, no 1271 selector."
  claims: "37c03b681cdeeee4ed6e295d15f0a88c278db97d391afb88fbd83cadf852bea6"
related: []
---

## What happens

LooksWhale69's cantBelieveYoureWastingGasLmao checks the stored signer's ECDSA signature and is shut at the block: saleStatus is not in the state cantBelieveYoureWastingGasLmao needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [cantBelieveYoureWastingGasLmao](https://etherscan.io/address/0xe7328e3332f478c004e6eaf701c640399e4be92e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xe7328e3332f478c004e6eaf701c640399e4be92e#code) changes the signer; only the owner can call it.
- At the block cantBelieveYoureWastingGasLmao is shut; the owner can reopen it with [setWhaleOrDegenOn](https://etherscan.io/address/0xe7328e3332f478c004e6eaf701c640399e4be92e#code).

## Reviewer notes

### Mechanism

cantBelieveYoureWastingGasLmao (contracts/LooksWhale.sol, line 71) recovers a signer on line 75 and tests it on line 75 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/LooksWhale.sol, line 134) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 0 at the block, so cantBelieveYoureWastingGasLmao reverts (line 72). The owner, an account without code that has sent transactions, can set the state it needs with setWhaleOrDegenOn (line 117); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
