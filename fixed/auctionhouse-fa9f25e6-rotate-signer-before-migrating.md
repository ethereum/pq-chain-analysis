---
id: auctionhouse-fa9f25e6-rotate-signer-before-migrating
format: 2
title: 'AuctionHouse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist window ended in May 2023. If the owner sets a new window, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  name: AuctionHouse
  code: verified
  code_url: https://etherscan.io/address/0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAllowlistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  file: contracts/artist/10_jon_waltz/AuctionHouse.sol
  line: 487
  has: address signerAddress = ECDSA.recover(message, _signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  file: contracts/artist/10_jon_waltz/AuctionHouse.sol
  line: 489
  has: return (signerAddress != address(0) && signerAddress == allowlistSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  file: contracts/artist/10_jon_waltz/AuctionHouse.sol
  line: 351
  has: function setAllowlistSigner
  says: setAllowlistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  fn: allowlistSigner()(address)
  is: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  says: The signer it keeps in storage is 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  file: 'contracts/artist/10_jon_waltz/AuctionHouse.sol'
  lines:
  - 586
  - 588
  has: 'block.timestamp >= allowListStartDateTime &&'
  says: 'allowlistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  fn: 'allowListEndDateTime()(uint256)'
  is: 1683743400
  says: 'At the block allowListEndDateTime() is 1683743400, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  file: 'contracts/artist/10_jon_waltz/AuctionHouse.sol'
  lines:
  - 336
  - 339
  has: 'function setTimes(uint256 allowListStart, uint256 _duration) public onlyOwner{'
  says: 'The owner can set a new window with setTimes'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a'
  fn: 'owner()(address)'
  is: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (AuctionHouse.sol:487-489) accepts only the stored allowlistSigner, a codeless account; no 1271 selector; setAllowlistSigner (351) is onlyAdmin, held by a live EOA."
  claims: "763400f021131f3bce0556a5f2205c26d6a43f0012057b979aa4efcb0b05253e"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: allowlistMint, the signed entry, reverts unless this guard holds; At the block allowListEndDateTime() is 1683743400, so the guard fails; The owner can set a new window with setTimes; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "83f051c7cfec44103e2c166a0ce7cd3ca2532bb2b28eb9b86d1dbeab273b484d"
related: []
---

## What happens

AuctionHouse checks the signer's ECDSA signature for allowlist mints, but the allowlist window ended in May 2023. The owner can set a new window; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowlistSigner and setTimes](https://etherscan.io/address/0xfa9f25e6e7065ae49705cc1a1e5a261462c2295a#code) change the signer and set a new allowlist window, which ended in May 2023; a role holder and the owner can call them.
- The signer at the block is [0xa8ea…fb91](https://etherscan.io/address/0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/artist/10_jon_waltz/AuctionHouse.sol, line 483) recovers a signer on line 487 and tests it on line 489 against the signer it keeps in storage (allowlistSigner() returns 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91). Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigner (contracts/artist/10_jon_waltz/AuctionHouse.sol, line 351) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowListEndDateTime() is 1683743400, in May 2023, so allowlistMint, the signed entry, reverts at lines 586-588. The owner, an account without code that has sent transactions, can set a new window with setTimes (line 336); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
