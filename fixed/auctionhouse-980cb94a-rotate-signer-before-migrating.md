---
id: auctionhouse-980cb94a-rotate-signer-before-migrating
format: 2
title: 'AuctionHouse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The allowlist window closed and the collection is full. If the owner reopens both, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  name: AuctionHouse
  code: verified
  code_url: https://etherscan.io/address/0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Raise maxSupply and reopen the allowlist window, then rotate the signer with setAllowlistSigner before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  file: contracts/artist/common/AuctionHouse.sol
  line: 498
  has: address signerAddress = ECDSA.recover(message, _signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  file: contracts/artist/common/AuctionHouse.sol
  line: 500
  has: return (signerAddress != address(0) && signerAddress == allowlistSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: window-past
  call: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  fn: allowListEndDateTime()(uint256)
  is: '1686700800'
  says: the allowlist window ended at 1686700800 (2023-06-14), before the block
  for:
  - evidence-1
  - evidence-3
  - justification
  - notes
  - what
- id: window-check
  source: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  file: contracts/artist/common/AuctionHouse.sol
  line: 598
  has: require(block.timestamp >= allowListStartDateTime && block.timestamp <= allowListEndDateTime, 'Outside allowlist window');
  says: the signed allowlist branch requires the caller inside the window
  for:
  - evidence-1
  - notes
  - what
- id: full-check
  source: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  file: contracts/artist/common/AuctionHouse.sol
  line: 550
  has: require((maxSupply - nft.totalSupply() - _qty) >= raffleSupply, 'Not enough supply remaining for raffle');
  says: the branch also needs collection room, and none is left
  for:
  - evidence-1
  - notes
  - what
- id: setter
  source: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  file: contracts/artist/common/AuctionHouse.sol
  line: 364
  has: function setAllowlistSigner(address _signer) public onlyAdmin {
  says: setAllowlistSigner changes the signer
  for:
  - action
  - evidence-2
  - what
- id: window-setter
  source: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  file: contracts/artist/common/AuctionHouse.sol
  line: 350
  has: function setTimes(uint256 allowListStart, uint256 _duration) public onlyOwner {
  says: setTimes rewrites the allowlist window; only the owner can call it
  for:
  - action
  - evidence-2
  - notes
- id: max-setter
  source: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  file: contracts/artist/common/AuctionHouse.sol
  line: 439
  has: function setMaxSupply(uint256 _newMaxSupply) public onlyAdmin {
  says: setMaxSupply raises the collection cap; only the admin can call it
  for:
  - action
  - evidence-2
  - notes
- id: signer
  call: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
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
  call: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  fn: owner()(address)
  is: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  says: the owner is 0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9 at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
- id: admin-role
  call: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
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
- id: nft-supply
  call: '0x9f4f40e945aef49a4f32205951df2cfcde3572b5'
  fn: totalSupply()(uint256)
  is: '250'
  says: the collection is fully minted at the block
  for:
  - evidence-1
  - evidence-3
  - notes
- id: max-check
  call: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  fn: maxSupply()(uint256)
  is: '250'
  says: the collection cap equals the minted supply
  for:
  - evidence-3
  - notes
- id: supply-not-gate
  call: '0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d'
  fn: allowlistSupply()(uint256)
  is: '13'
  says: allowlist supply would not stop a reopened mint on its own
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
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: the window closed at 1686700800, the collection is full at 250 of 250, and the owner-admin account can raise the cap and rewrite the window."
  claims: "33037a6cb9cf256c1dbdd2ce216636128002e84b85934b47aa47f02d1ccd6a71"
related: []
---

## What happens

The signed allowlist mint is closed twice: the window ended in 2023 and the 250-token collection is fully minted. The owner can raise the cap and rewrite the window; then mints need the stored signer's ECDSA signature, which fails if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- The signed allowlist mint checks the caller against [the allowlist window](https://etherscan.io/address/0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d#code) and the remaining collection; the window ended in 2023 (1686700800) and the collection is full.
- [setTimes](https://etherscan.io/address/0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d#code) rewrites the window and [setMaxSupply](https://etherscan.io/address/0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d#code) raises the cap; [setAllowlistSigner](https://etherscan.io/address/0x980cb94ac61d2e7ab2e571b58ae2f9540b4b871d#code) replaces the signer.
- The owner and admin are [0x9daf…b7f9](https://etherscan.io/address/0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9), an account without code; the collection stands at 250 of a 250 cap.

## Reviewer notes

### Mechanism

verifySignature (contracts/artist/common/AuctionHouse.sol, line 496) recovers a signer on line 498 and tests it on line 500 against the signer it keeps in storage (allowlistSigner() returns 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91). Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigner (line 364) writes it. The signed path is the signature-checked allowlist branch (_allowlistMint line 552): it needs allowlist room (line 539, allowlistSupply 13), collection room (line 550) and the window (line 598). Two gates are closed: allowListEndDateTime is 1686700800 (2023-06-14), and the collection is full (nft totalSupply 250 = maxSupply 250), so line 550 underflows for any positive quantity. The owner (the same account holds admin) reopens both: setMaxSupply (line 439) raises the cap and setTimes (line 350) or the window setters (line 423, 427) rewrite the window. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant, behind two gates: the window (line 598) closed at 1686700800 (2023-06-14) and the collection is full (250 of 250), so the room check (line 550) cannot pass. The owner and admin are the same account, without code, that has sent transactions; it can raise the cap (setMaxSupply, line 439) and rewrite the window (setTimes, line 350, or the window setters, lines 423 and 427). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed window, the full collection and the owner's way to reopen both; migration notice and rating stand.
