---
id: crazy-sale-8de59dc1-rotate-signer-before-migrating
format: 2
title: 'crazy_sale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale window ended in 2022. The owner can set a new one; then a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  name: crazy_sale
  code: verified
  code_url: https://etherscan.io/address/0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52f1a7477fa6a1f213e376181af5ab45d8baeada'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPresigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  file: contracts/sale/crazy_sale.sol
  line: 186
  has: address recovered = ecrecover(
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  file: contracts/sale/crazy_sale.sol
  line: 194
  has: _presigner == recovered;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  file: contracts/sale/crazy_sale.sol
  line: 161
  has: function setPresigner
  says: setPresigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window-call
  source: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  file: contracts/sale/crazy_sale.sol
  line: 134
  has: (price,tier,maxQuantity) = PresalePrice();
  says: mintPresale prices the mint through PresalePrice
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-condition
  source: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  file: contracts/sale/crazy_sale.sol
  line: 105
  has: require(hoursSinceStart < prices.length,"Presale over");
  says: PresalePrice admits only the 12 hours after _presaleStart (six 2-hour tiers)
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-shut
  call: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  fn: PresalePrice()(uint256,uint16,uint16)
  reverts_with: Presale over
  says: PresalePrice reverts "Presale over" at the block, so every mintPresale call reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-start
  call: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  fn: _presaleStart()(uint256)
  is: 1671231600
  says: The presale window opened at 1671231600 (2022-12-16 23:00 UTC) and its 12 hours ended on 2022-12-17
  for:
  - what
  - notes
- id: window-setter
  source: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  file: contracts/sale/crazy_sale.sol
  lines:
  - 157
  - 158
  has: function setPresaleDate(uint256 start) external onlyOwner {
  says: The owner can set a new presale start and reopen the window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d'
  fn: owner()(address)
  is: '0x52f1a7477fa6a1f213e376181af5ab45d8baeada'
  says: The owner is 0x52f1a7477fa6a1f213e376181af5ab45d8baeada at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x52f1a7477fa6a1f213e376181af5ab45d8baeada'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x52f1a7477fa6a1f213e376181af5ab45d8baeada'
  min: 1
  says: The owner's account has sent transactions, so it can reopen the window
  for:
  - what
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (crazy_sale.sol:186-194) accepts only the stored _presigner and has no 1271 path; setPresigner (line 161) replaces it under onlyOwner, and the owner has no code."
  claims: "676499892caf64699d1aaeebfc4010630c0c87941ce8d64aefe0282748b3df21"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PresalePrice (line 105) reverts \"Presale over\" at the block: _presaleStart (1671231600) plus six 2-hour tiers ended 2022-12-17; setPresaleDate (line 157) can reopen it, setPresigner (line 161) replaces the signer."
  claims: "8b2a33cdd7c3f8753634fd6c2380aa8817d6f27349fbb99ba813b3fadebc7989"
related: []
---

## What happens

crazy_sale checks the stored signer's ECDSA signature for presale mints, but the presale window ended in 2022. The owner can set a new presale date; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d#code) recovers the signature with ECDSA against the stored signer; mintPresale prices through PresalePrice, which reverts "Presale over" outside the 12 hours after _presaleStart.
- [setPresigner and setPresaleDate](https://etherscan.io/address/0x8de59dc1ddf74a6a75e5df3fd9e6c65d225c627d#code) replace the signer and set a new presale start; only the owner can call them.
- The presale opened at 1671231600 (2022-12-16 23:00 UTC), so its 12 hours ended on 2022-12-17. The owner is [0x52f1…aeda](https://etherscan.io/address/0x52f1a7477fa6a1f213e376181af5ab45d8baeada), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/sale/crazy_sale.sol, line 165) recovers a signer on line 186 and tests it on line 194 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setPresigner (contracts/sale/crazy_sale.sol, line 161) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: PresalePrice (line 105) reverts "Presale over" at the block because the 12 hours after _presaleStart (1671231600) ended, and every mintPresale call prices through it. The owner, an account without code that has sent transactions, can set a new start with setPresaleDate (line 157); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended presale window and the owner's way to reopen it; migration notice and rating stand.
