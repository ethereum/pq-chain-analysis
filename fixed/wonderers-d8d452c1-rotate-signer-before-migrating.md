---
id: wonderers-d8d452c1-rotate-signer-before-migrating
format: 2
title: 'Wonderers: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut at the block (public sale off). The owner can reopen it; then a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  name: Wonderers
  code: verified
  code_url: https://etherscan.io/address/0xd8d452c15dea0301734f892d486c4928104e8cfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fb102049379e557975203344d0f6f9119b7d84d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 41
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  file: contracts/Wonderers.sol
  line: 218
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  file: contracts/Wonderers.sol
  line: 209
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale-condition
  source: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  file: contracts/Wonderers.sol
  lines:
  - 57
  - 58
  has: if (mintType == 1) { require(isPublicSaleActive, "PUBLIC_MINT_IS_NOT_YET_ACTIVE");
  says: the signed mint (isSecured(1)) reverts unless the public sale is active
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-modifier
  source: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  file: contracts/Wonderers.sol
  line: 92
  has: ') external payable isSecured(1) supplyMintLimit(numberOfTokens) {'
  says: mint, the only function that calls isAuthorized, runs the public-sale check
  for:
  - what
  - evidence-1
  - notes
- id: sale-now
  call: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  fn: isPublicSaleActive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-setter
  source: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  file: contracts/Wonderers.sol
  lines:
  - 165
  - 166
  has: function setPublicSaleStatus() external onlyOwner { isPublicSaleActive = !isPublicSaleActive;
  says: the owner can switch the public sale back on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xd8d452c15dea0301734f892d486c4928104e8cfe'
  fn: owner()(address)
  is: '0x7fb102049379e557975203344d0f6f9119b7d84d'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x7fb102049379e557975203344d0f6f9119b7d84d'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x7fb102049379e557975203344d0f6f9119b7d84d'
  min: 1
  says: the owner's account has sent transactions, so it can reopen the sale
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (Wonderers.sol:92) needs isPublicSaleActive (false at block, owner toggles via setPublicSaleStatus:165) then ECDSA.recover == signer (:218); no 1271; setSigner (:209) rotates"
  claims: "9a08eccb5802f640c29dc00f9825062d4aad4356ca57c59bd0877ee8d94b44a1"
related: []
---

## What happens

Wonderers checks the stored signer's ECDSA signature for mints, but mint is shut at the block: the public sale is off. The owner can switch it on with setPublicSaleStatus; then a signer that takes real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xd8d452c15dea0301734f892d486c4928104e8cfe#code) requires the public sale to be active, then recovers the signature with ECDSA against the stored signer.
- [setPublicSaleStatus and setSigner](https://etherscan.io/address/0xd8d452c15dea0301734f892d486c4928104e8cfe#code) switch the public sale and replace the signer; only the owner can call them.
- The public sale is off at the block; the owner is [0x7fb1…d84d](https://etherscan.io/address/0x7fb102049379e557975203344d0f6f9119b7d84d), an account without code.

## Reviewer notes

### Mechanism

isAuthorized (contracts/Wonderers.sol, line 213) recovers a signer on line 218 and tests it on line 218 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Wonderers.sol, line 209) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint runs isSecured(1), which requires isPublicSaleActive (line 58), and isPublicSaleActive() is false at the block. The owner, an account without code that has sent transactions, can switch it on with setPublicSaleStatus (line 165); the path is not closed for good. No signature recovery by this address is on record; 41 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the public sale that is off and the owner's way to switch it on; migration notice and rating stand.
