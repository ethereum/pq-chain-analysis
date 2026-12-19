---
id: xenialand-801f1802-rotate-signer-before-migrating
format: 2
title: 'XeniaLand: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The allowlist sale is off. If the owner turns it on, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  name: XeniaLand
  code: verified
  code_url: https://etherscan.io/address/0x801f18022d555ab62c8da6dbffec70f811c7308d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe2f5c8dd7df94a8d3886dd626212307c32bf1570'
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
  source: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  file: contracts/XeniaLand.sol
  line: 340
  has: return signer == _payload.recover(_signature);
  says: matchSignerAdmin recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  file: contracts/XeniaLand.sol
  line: 288
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  fn: signer()(address)
  is: '0x69d1233747a6cdde4ba700799954ecb3b8a48340'
  says: The signer it keeps in storage is 0x69d1233747a6cdde4ba700799954ecb3b8a48340 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x69d1233747a6cdde4ba700799954ecb3b8a48340'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: allow-guard
  source: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  file: 'contracts/XeniaLand.sol'
  line: 36
  has: 'require(allowSaleIsActive, "Not active");'
  says: 'allowMint needs allowSaleIsActive, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: allow-off
  call: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  fn: 'allowSaleIsActive()(bool)'
  is: 'false'
  says: 'allowSaleIsActive is false at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: allow-setter
  source: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  file: 'contracts/XeniaLand.sol'
  lines:
  - 300
  - 301
  has: 'function toggleAllowSale() external onlyOwner { allowSaleIsActive = !allowSaleIsActive;'
  says: 'The owner can turn the allowlist sale on'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x801f18022d555ab62c8da6dbffec70f811c7308d'
  fn: 'owner()(address)'
  is: '0xe2f5c8dd7df94a8d3886dd626212307c32bf1570'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - notes
  - evidence-3
- id: owner-code
  code: '0xe2f5c8dd7df94a8d3886dd626212307c32bf1570'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - notes
  - evidence-3
- id: owner-nonce
  nonce: '0xe2f5c8dd7df94a8d3886dd626212307c32bf1570'
  min: 1
  says: 'The owner''s transaction count at the block'
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchSignerAdmin (XeniaLand.sol:340) compares ECDSA recover with stored signer 0x69d1\u20268340, which has no code; there is no 1271 path, and the owner-only setSigner (line 288) can replace it."
  claims: "dcb64cb9dbab5e0fbd40ccea887e6f0cdf3ecfbecb5c85347c00bbf89c3cde4d"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowSaleIsActive false; owner EOA can toggleAllowSale and setSigner; recover vs stored signer, no 1271"
  claims: "38f89c5b7d1f6241d869f64aea5f19975afcf84d6ee677886c4f3e93245f6b06"
related: []
---

## What happens

XeniaLand's allowlist mint is dormant: allowSaleIsActive is false. The owner can turn it on; then allowlist mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [allowMint](https://etherscan.io/address/0x801f18022d555ab62c8da6dbffec70f811c7308d#code) needs allowSaleIsActive, then checks an ECDSA signature against the stored signer.
- [toggleAllowSale](https://etherscan.io/address/0x801f18022d555ab62c8da6dbffec70f811c7308d#code) turns the allowlist sale on; only the owner can call it, and setSigner replaces the signer.
- The allowlist sale is off; the owner is [0xe2f5…1570](https://etherscan.io/address/0xe2f5c8dd7df94a8d3886dd626212307c32bf1570), an account without code.

## Reviewer notes

### Mechanism

matchSignerAdmin (contracts/XeniaLand.sol, line 335) recovers a signer on line 340 and tests it on line 340 against the signer it keeps in storage (signer() returns 0x69d1233747a6cdde4ba700799954ecb3b8a48340). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/XeniaLand.sol, line 288) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowSaleIsActive is false and allowMint (line 36) needs it. The owner, an account without code that has sent transactions, can turn it on with toggleAllowSale (line 300); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states allowSaleIsActive off and the owner's toggleAllowSale that reopens it; migration notice and rating stand.
