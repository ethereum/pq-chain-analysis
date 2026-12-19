---
id: flipperthebird-a282d5ec-rotate-signer-before-migrating
format: 2
title: 'flipperthebird: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  name: flipperthebird
  code: verified
  code_url: https://etherscan.io/address/0xa282d5ec022cb37ceb136427b1200b48090841cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x555846782e506eb38112e5bdc4a36b3f8da8898e'
value:
  usd: 72
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  file: contracts/FlipperTheBird.sol
  line: 1578
  has: return signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  file: contracts/FlipperTheBird.sol
  line: 1687
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xed6f703c22cc4895e0464d1366f75169d90cf705'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  file: 'FlipperTheBird.sol'
  line: 1479
  has: 'require(presaleLive, "Presale not live");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleLive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  file: 'FlipperTheBird.sol'
  lines: [1632, 1633]
  has: 'function setPresaleLive(bool live) external onlyOwner { presaleLive = live;'
  says: 'the owner can turn it on with setPresaleLive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  fn: 'owner()(address)'
  is: '0x555846782e506eb38112e5bdc4a36b3f8da8898e'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xa282d5ec022cb37ceb136427b1200b48090841cf'
  file: 'FlipperTheBird.sol'
  line: 1517
  has: 'function presaleMintTokenfy('
  says: 'presaleMintTokenfy, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleLive() read; FlipperTheBird.sol:1479); the owner can reopen it with setPresaleLive (line 1632); recovery against the signer, no 1271 selector."
  claims: "f880c3664dd5f439f984e6be5820537673f46edfd5cd7e12a94a8265eaa433a5"
related: []
---

## What happens

flipperthebird's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: the presale is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xa282d5ec022cb37ceb136427b1200b48090841cf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPresaleLive](https://etherscan.io/address/0xa282d5ec022cb37ceb136427b1200b48090841cf#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xed6f…f705](https://etherscan.io/address/0xed6f703c22cc4895e0464d1366f75169d90cf705), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/FlipperTheBird.sol, line 1577) recovers a signer on line 1578 and tests it on line 1578 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/FlipperTheBird.sol, line 1687) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleLive() is false, so the presaleValid modifier, which guards both signed mints, reverts at line 1479. The owner, an account without code that has sent transactions, can turn it on with setPresaleLive (line 1632); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
