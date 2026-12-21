---
id: samurise-5ab4a300-rotate-signer-before-migrating
format: 2
title: 'SamuRise: no signer is set; replace a later one before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Every mint is inactive at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  name: SamuRise
  code: verified
  code_url: https://etherscan.io/address/0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc#code
  copies: 2
  family: 7db26b53be185ad97024875b1ff01e5e
  admin: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: If a signer is set again, replace it with setSignatureVerifier before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  file: contracts/Samurise.sol
  line: 175
  has: if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizeableHash();
  says: _samuriseMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  file: contracts/Samurise.sol
  line: 285
  has: function setSignatureVerifier
  says: setSignatureVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  fn: signatureVerifier()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  file: 'Samurise.sol'
  line: 94
  has: 'if(saleState != MintType.PRESALE_MINT) revert PreSaleIsNotActive();'
  says: 'freeMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  fn: 'saleState()(uint8)'
  is: 0
  says: 'saleState at the block: freeMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  file: 'Samurise.sol'
  lines: [296, 297]
  has: 'function setPreSaleActive() external onlyOwner { saleState = MintType.PRESALE_MINT;'
  says: 'the owner can open a sale state with setPreSaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  fn: 'owner()(address)'
  is: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
  says: 'the owner is an account with an EIP-7702 delegation'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  file: 'Samurise.sol'
  line: 138
  has: 'validatePreSaleActive'
  says: 'preSaleMint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-2
  source: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  file: 'Samurise.sol'
  line: 99
  has: 'if(saleState != MintType.PRESALE_ROUND_2_MINT) revert PreSaleRound2IsNotActive();'
  says: 'preSaleMintRound2, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-2-setter
  source: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  file: 'Samurise.sol'
  lines: [300, 301]
  has: 'function setPreSaleRound2Active() external onlyOwner { saleState = MintType.PRESALE_ROUND_2_MINT;'
  says: 'the owner can reopen preSaleMintRound2'
  for: [what, notes]
- id: shut-also-3
  source: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  file: 'Samurise.sol'
  line: 104
  has: 'if(saleState != MintType.PUBLIC_MINT) revert PublicSaleIsNotActive();'
  says: 'publicMint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-3-setter
  source: '0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc'
  file: 'Samurise.sol'
  lines: [292, 293]
  has: 'function setPublicSaleActive() external onlyOwner { saleState = MintType.PUBLIC_MINT;'
  says: 'the owner can reopen publicMint'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: freeMint is shut at the block (saleState() read; Samurise.sol:94); the owner can reopen it with setPreSaleActive (line 296); recovery against the signer, no 1271 selector."
  claims: "b75de1b36112ecda78c5dee61d1853b5f7b93581a8ec497d41609a84a9ca4993"
related: []
---

## What happens

SamuRise's freeMint checks the stored signer's ECDSA signature, and at the block freeMint is shut: the sale state is inactive. The owner can open a sale state; then a signer that takes real code breaks freeMint. The signer can be replaced first.

## Evidence

- [_samuriseMint](https://etherscan.io/address/0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureVerifier and setPreSaleActive](https://etherscan.io/address/0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc#code) change the signer and reopen freeMint, which is shut at the block.
- No signer is set at the block: [signatureVerifier()](https://etherscan.io/address/0x5ab4a3008e33d8b349ff7fd219f75c01d34ce0dc#readContract) returns the zero address.

## Reviewer notes

### Mechanism

_samuriseMint (contracts/Samurise.sol, line 168) recovers a signer on line 175 and tests it on line 175 against the signer it keeps in storage (signatureVerifier() returns 0x0000000000000000000000000000000000000000). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureVerifier (contracts/Samurise.sol, line 285) writes it. No signer is set at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 0, INACTIVE, so freeMint and preSaleMint revert at line 94, preSaleMintRound2 at line 99 and publicMint at line 104. The owner, an account with an EIP-7702 delegation, can open a state with setPreSaleActive (line 296) or its siblings; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
