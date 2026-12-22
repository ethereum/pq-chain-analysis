---
id: auctionhouse-d40eeefd-rotate-signer-before-migrating
format: 2
title: 'AuctionHouse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The allowlist window closed in 2023. If it reopens, a signer with real code breaks the mint; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  name: AuctionHouse
  code: verified
  code_url: https://etherscan.io/address/0xd40eeefde1832016d6c9cf9f4568d1abdb356e75#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
value:
  usd: 72
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Reopen the allowlist window with setTimes and rotate the signer with setAllowlistSigner first.
evidence_level: source
checks:
- id: recover
  source: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  file: contracts/artist/common/AuctionHouse.sol
  line: 519
  has: address signerAddress = ECDSA.recover(message, _signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  file: contracts/artist/common/AuctionHouse.sol
  line: 521
  has: return (signerAddress != address(0) && signerAddress == allowlistSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: window-past
  call: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  fn: allowListEndDateTime()(uint256)
  is: '1687478400'
  says: the allowlist window ended at 1687478400 (2023-06-23), before the block
  for:
  - evidence-1
  - evidence-3
  - justification
  - notes
  - what
- id: window-check
  source: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  file: contracts/artist/common/AuctionHouse.sol
  line: 622
  has: require(block.timestamp >= allowListStartDateTime && block.timestamp <= allowListEndDateTime, 'Outside allowlist window');
  says: the signed allowlist branch requires the caller inside the window
  for:
  - evidence-1
  - notes
  - what
- id: setter
  source: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  file: contracts/artist/common/AuctionHouse.sol
  line: 379
  has: function setAllowlistSigner(address _signer) public onlyAdmin {
  says: setAllowlistSigner changes the signer
  for:
  - action
  - evidence-2
  - what
- id: window-setter
  source: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  file: contracts/artist/common/AuctionHouse.sol
  line: 365
  has: function setTimes(uint256 allowListStart, uint256 _duration) public onlyOwner {
  says: setTimes rewrites the allowlist window; only the owner can call it
  for:
  - action
  - evidence-2
  - notes
- id: signer
  call: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  fn: allowlistSigner()(address)
  is: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  says: the signer it keeps in storage is 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code-account
  code: '0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-role
  call: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  fn: owner()(address)
  is: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  says: the owner is 0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9 at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
- id: admin-role
  call: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  fn: admin()(address)
  is: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  says: the admin is the same account as the owner
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - notes
- id: owner-nonce
  nonce: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
  - what
- id: supply-not-gate
  call: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  fn: allowlistSupply()(uint256)
  is: '52'
  says: allowlist supply is not what closes the mint
  for:
  - evidence-3
  - notes
- id: nft-supply
  call: '0x487ee3b741c9d2ca743506d1b49a515c8ccc5797'
  fn: totalSupply()(uint256)
  is: '167'
  says: the collection stands at 167 tokens of a 200 cap
  for:
  - evidence-3
  - notes
- id: max-check
  call: '0xd40eeefde1832016d6c9cf9f4568d1abdb356e75'
  fn: maxSupply()(uint256)
  is: '200'
  says: the collection cap leaves room, so supply is not the gate
  for:
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: the window closed at 1687478400, supply is not the gate, and the owner-admin account can reopen it and rotate the signer."
  claims: "160b8f5a28c1a6c04126916168e67a7d05ebae4144776e2b2c20874a26394ba2"
related: []
---

## What happens

The signed allowlist mint is closed: its window ended in 2023, so calls revert Outside allowlist window. The owner can reopen it with setTimes; then mints need the stored signer's ECDSA signature, which fails if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- The signed allowlist mint checks the caller against [the allowlist window](https://etherscan.io/address/0xd40eeefde1832016d6c9cf9f4568d1abdb356e75#code) and reverts Outside allowlist window; the window ended in 2023 (allowListEndDateTime 1687478400 at the block).
- [setTimes](https://etherscan.io/address/0xd40eeefde1832016d6c9cf9f4568d1abdb356e75#code) rewrites the window and [setAllowlistSigner](https://etherscan.io/address/0xd40eeefde1832016d6c9cf9f4568d1abdb356e75#code) replaces the signer; the same account holds owner and admin.
- The owner and admin are [0x9daf…b7f9](https://etherscan.io/address/0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9), an account without code; allowlist supply 52 and the collection at 167 of 200 are not the gate.

## Reviewer notes

### Mechanism

verifySignature (contracts/artist/common/AuctionHouse.sol, line 513) recovers a signer on line 519 and tests it on line 521 against the signer it keeps in storage (allowlistSigner() returns 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91). Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigner (line 379) writes it. The signed path is the signature-checked allowlist branch (_allowlistMint line 559): after the supply checks it requires the window on line 622, and allowListEndDateTime is 1687478400 (2023-06-23), so every call that reaches it reverts Outside allowlist window. Supply is not the gate: allowlistSupply is 52, the collection stands at 167 of maxSupply 200, and raffleSupply is 2. The owner (the same account holds admin) can rewrite the window with setTimes (line 365) or setAllowListStartDateTime and setAllowListEndDateTime (lines 438, 442). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the allowlist branch's window (line 622) closed at 1687478400 (2023-06-23); supply is not the gate (allowlistSupply 52, collection 167 of 200, raffleSupply 2). The owner and admin are the same account, without code, that has sent transactions; it can rewrite the window with setTimes (line 365, onlyOwner) or the two window setters (lines 438, 442, onlyAdmin). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed window and the owner's way to reopen it; migration notice and rating stand.
