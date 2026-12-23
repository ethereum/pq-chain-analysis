---
id: ledgerstaxnft-d3214ef2-rotate-signer-before-migrating
format: 2
title: 'LedgerStaxNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Presale is shut and its cap reached. If the owner reopens it, a signer with real code breaks it; replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  name: LedgerStaxNFT
  code: verified
  code_url: https://etherscan.io/address/0xd3214ef2ae5327468521be8d567e587b38e8ad79#code
  copies: 1
  upgradeable: 'no'
  admin: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 107
impact: liveness
action: Replace the signer with transferSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  file: src/stax/main/LedgerStaxNFT.sol
  line: 237
  has: return signer == ECDSA.recover(hash, signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  file: src/stax/main/Signable.sol
  line: 23
  has: function transferSigner
  says: transferSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  fn: signer()(address)
  is: '0x99ba3c8c82f235419fdd9dc156c405a79167e451'
  says: The signer it keeps in storage is 0x99ba3c8c82f235419fdd9dc156c405a79167e451 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x99ba3c8c82f235419fdd9dc156c405a79167e451'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: phase-condition
  source: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  file: src/stax/main/LedgerStaxNFT.sol
  line: 103
  has: 'phaseRequired(Phase.PRE_SALE)'
  says: preSaleMint runs only in the PRE_SALE phase, checked before the signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-none
  call: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  fn: phase()(uint8)
  is: '0'
  says: The phase is NONE (0) at the block, not PRE_SALE (1)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-condition
  source: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  file: src/stax/main/LedgerStaxNFT.sol
  lines:
  - 217
  - 218
  has: 'revert Errors.SupplyLimitReached();'
  says: A mint must stay within maxSupply
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: max-supply
  call: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  fn: maxSupply()(uint256)
  is: '4780'
  says: maxSupply is 4,780 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: total-supply
  call: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  fn: totalSupply()(uint256)
  is: '4780'
  says: 4,780 tokens have been minted, so no mint fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: original-max
  call: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  fn: orginalMaxSupply()(uint256)
  is: '10000'
  says: The cap can be set back up to 10,000
  for:
  - evidence-2
  - notes
- id: phase-setter
  source: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  file: src/stax/main/LedgerStaxNFT.sol
  line: 172
  has: 'function setPhase(Phase phase_) external onlyOwner {'
  says: The owner can set the phase
  for:
  - what
  - action
  - evidence-2
  - notes
- id: supply-setter
  source: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  file: src/stax/main/LedgerStaxNFT.sol
  lines:
  - 145
  - 152
  has: 'if (newMaxSupply > orginalMaxSupply)'
  says: The owner can set maxSupply to any value from the minted count up to the original cap
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xd3214ef2ae5327468521be8d567e587b38e8ad79'
  fn: owner()(address)
  is: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
  says: The owner can reopen the presale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xadf49b9f133fb137e82b24f06d23e49c51f586c7'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (LedgerStaxNFT.sol:237) used only by preSaleMint; phase 0 and 4780/4780 (node); setPhase, reduceMaxSupply (up to 10000), transferSigner onlyOwner"
  claims: "45ec55b6adc5f85c94b6c477f36b99257936e256e5dd0e441f82e2b420e609b9"
related: []
---

## What happens

LedgerStaxNFT's presale mint, its only function that recovers a signature, is dormant: the phase is not presale and 4,780 of a 4,780 cap are minted. The owner can reopen both; then mints need the stored signer's ECDSA signature and fail if it takes real code. The owner can replace the signer first.

## Evidence

- [preSaleMint](https://etherscan.io/address/0xd3214ef2ae5327468521be8d567e587b38e8ad79#code) runs only in the presale phase and within maxSupply, after an ECDSA signature of the stored signer.
- [setPhase, reduceMaxSupply and transferSigner](https://etherscan.io/address/0xd3214ef2ae5327468521be8d567e587b38e8ad79#code) set the phase, the cap (up to 10,000) and the signer; only the owner can call them.
- The phase is none and the cap of 4,780 is minted; the owner is [0xadf4…86c7](https://etherscan.io/address/0xadf49b9f133fb137e82b24f06d23e49c51f586c7), an account without code.

## Reviewer notes

### Mechanism

_verify (src/stax/main/LedgerStaxNFT.sol, line 232) recovers a signer on line 237 and tests it on line 237 against the signer it keeps in storage (signer() returns 0x99ba3c8c82f235419fdd9dc156c405a79167e451). Neither isValidSignature selector is in the code, so that account is never asked. transferSigner (src/stax/main/Signable.sol, line 23) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleMint (line 99) needs phase PRE_SALE (1), but phase() is 0, and _mintLogic (line 217) needs room under maxSupply, which equals the 4,780 minted. The owner, an account without code that has sent transactions, can call setPhase (line 172) and reduceMaxSupply (line 145, up to orginalMaxSupply 10,000); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed presale phase and the reached supply cap, and the owner's setPhase and reduceMaxSupply that reopen them; migration notice and rating stand.
