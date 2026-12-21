---
id: rockguycontract-9f405031-rotate-signer-before-migrating
format: 2
title: 'RockGuyContract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f4050314a4f39a62c13c1899a63141826c3c01e'
  name: RockGuyContract
  code: verified
  code_url: https://etherscan.io/address/0x9f4050314a4f39a62c13c1899a63141826c3c01e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa4507d2b9686beeccc75968301d6bf79e8dc7d17'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9f4050314a4f39a62c13c1899a63141826c3c01e'
  file: RockGuyContract.sol
  line: 1498
  has: require(recoverSigner(hash, signature) == _signer,
  says: Mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9f4050314a4f39a62c13c1899a63141826c3c01e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9f4050314a4f39a62c13c1899a63141826c3c01e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9f4050314a4f39a62c13c1899a63141826c3c01e'
  file: RockGuyContract.sol
  line: 1520
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xb69062d87fbafc150a77d92518f1e44537a4135c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x9f4050314a4f39a62c13c1899a63141826c3c01e'
  file: 'RockGuyContract.sol'
  line: 1497
  has: 'if (bWLMintStart) {'
  says: 'Mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x9f4050314a4f39a62c13c1899a63141826c3c01e'
  fn: 'bWLMintStart()(bool)'
  is: false
  says: 'bWLMintStart at the block: Mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x9f4050314a4f39a62c13c1899a63141826c3c01e'
  file: 'RockGuyContract.sol'
  lines: [1548, 1549]
  has: 'function SetWLSalesStart() public onlyOwner { bWLMintStart = !bWLMintStart;'
  says: 'the owner can turn it on with SetWLSalesStart'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x9f4050314a4f39a62c13c1899a63141826c3c01e'
  fn: 'owner()(address)'
  is: '0xa4507d2b9686beeccc75968301d6bf79e8dc7d17'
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
  note: "tools/verify_card.py, another model, from --prepare: Mint is shut at the block (bWLMintStart() read; RockGuyContract.sol:1497); the owner can reopen it with SetWLSalesStart (line 1548); recovery against the signer, no 1271 selector."
  claims: "7e4123348f03788569ddd3a6fd64a192af40f0f0ae6c5635498bbd6a43cd7d17"
related: []
---

## What happens

RockGuyContract's Mint checks the stored signer's ECDSA signature, and at the block Mint is shut: bWLMintStart is off. The owner can turn it on; then a signer that takes real code breaks Mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [Mint](https://etherscan.io/address/0x9f4050314a4f39a62c13c1899a63141826c3c01e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and SetWLSalesStart](https://etherscan.io/address/0x9f4050314a4f39a62c13c1899a63141826c3c01e#code) change the signer and reopen Mint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xb690…135c](https://etherscan.io/address/0xb69062d87fbafc150a77d92518f1e44537a4135c), an account without code.

## Reviewer notes

### Mechanism

Mint (RockGuyContract.sol, line 1489) recovers a signer on line 1498 and tests it on line 1498 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (RockGuyContract.sol, line 1520) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: bWLMintStart() is false at the block, so Mint reverts (line 1497). The owner, an account without code that has sent transactions, can turn it on with SetWLSalesStart (line 1548); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
