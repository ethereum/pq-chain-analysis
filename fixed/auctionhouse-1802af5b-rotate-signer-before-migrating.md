---
id: auctionhouse-1802af5b-rotate-signer-before-migrating
format: 2
title: 'AuctionHouse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist window has ended. If its owners reopen it, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  name: AuctionHouse
  code: verified
  code_url: https://etherscan.io/address/0x1802af5b824c6942fc9a55ef53885d963509cca4#code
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
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: contracts/artist/common/AuctionHouse.sol
  line: 496
  has: address signerAddress = ECDSA.recover(message, _signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: contracts/artist/common/AuctionHouse.sol
  line: 498
  has: return (signerAddress != address(0) && signerAddress == allowlistSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: contracts/artist/common/AuctionHouse.sol
  line: 330
  has: function setAllowlistSigner
  says: setAllowlistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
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
- id: window-condition
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: AuctionHouse.sol
  line: 596
  has: require(block.timestamp >= allowListStartDateTime && block.timestamp <= allowListEndDateTime, 'Outside allowlist window');
  says: An allowlist mint admitted by signature must fall inside the allowlist window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-ended
  call: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  fn: allowListEndDateTime()(uint256)
  is: 0
  says: The allowlist window ends at time zero, so signed allowlist mints revert at the block
  for:
  - what
  - evidence-3
  - notes
- id: window-setter
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: AuctionHouse.sol
  lines:
  - 315
  - 319
  has: function setTimes(uint256 allowListStart, uint256 _duration) public onlyOwner {
  says: The owner can set new allowlist times
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  fn: owner()(address)
  is: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  says: The owner is an account without code that can reopen the window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: allowlist-mints-nft
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: AuctionHouse.sol
  line: 599
  has: 'uint256 tokenId = nft.mint(receiver);'
  says: an allowlist mint mints through the NFT contract
  for: [what, justification, evidence-2, notes]
- id: nft-address
  call: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  fn: 'nft()(address)'
  is: '0xfa8c82d1acfd714aaa54640adbbe733abb2f7875'
  says: the NFT contract is WildNFT 0xfa8c…7875
  for: [what, evidence-2, notes]
- id: nft-only-minter
  source: '0xfa8c82d1acfd714aaa54640adbbe733abb2f7875'
  file: WildNFT.sol
  line: 77
  has: 'require(msg.sender == minter, ''Sender is not the minter'');'
  says: WildNFT mints only for its minter
  for: [what, evidence-2, notes]
- id: nft-mint-only-minter
  source: '0xfa8c82d1acfd714aaa54640adbbe733abb2f7875'
  file: WildNFT.sol
  line: 163
  has: 'function mint(address _to) public override onlyMinter returns (uint256) {'
  says: WildNFT's mint is minter-only
  for: [what, evidence-2, notes]
- id: nft-minter
  call: '0xfa8c82d1acfd714aaa54640adbbe733abb2f7875'
  fn: 'minter()(address)'
  is: '0x9daf56fb5d08b1dad7e6a46e0d5e814f41d1b7f9'
  says: the minter is the AuctionHouse owner's account, not AuctionHouse
  for: [what, evidence-2, notes]
- id: nft-set-minter
  source: '0xfa8c82d1acfd714aaa54640adbbe733abb2f7875'
  file: WildNFT.sol
  lines: [144, 145]
  has: 'function setMinter(address _minter) external onlyOwner { minter = _minter;'
  says: the WildNFT owner can name AuctionHouse minter again
  for: [what, evidence-2, notes]
- id: nft-owner
  call: '0xfa8c82d1acfd714aaa54640adbbe733abb2f7875'
  fn: 'owner()(address)'
  is: '0xabc9943f4d40d1b0837a04483a9a0939b319cdb9'
  says: WildNFT's owner is a separate account
  for: [what, evidence-2, notes]
- id: nft-owner-code
  code: '0xabc9943f4d40d1b0837a04483a9a0939b319cdb9'
  is: empty
  says: WildNFT's owner is an account without code
  for: [notes]
- id: allowlist-supply-zero
  call: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  fn: 'allowlistSupply()(uint256)'
  is: 0
  says: the allowlist supply is zero
  for: [what, notes]
- id: allowlist-max-zero
  call: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  fn: 'allowlistMintMax()(uint256)'
  is: 0
  says: the per-wallet allowlist cap is zero
  for: [what, notes]
- id: allowlist-supply-setter
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: AuctionHouse.sol
  lines: [339, 340]
  has: 'function setAllowlistSupply(uint256 _allowlistSupply) public onlyAdmin { allowlistSupply = _allowlistSupply;'
  says: the admin can restore the allowlist supply
  for: [what, notes]
- id: allowlist-cap-setter
  source: '0x1802af5b824c6942fc9a55ef53885d963509cca4'
  file: AuctionHouse.sol
  lines: [373, 374]
  has: 'function setAllowlistMintMax(uint256 _newAllowlistMintMax) public onlyAdmin { allowlistMintMax = _newAllowlistMintMax;'
  says: the admin can restore the per-wallet cap
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature recovers via ECDSA (line 496) and compares to stored allowlistSigner (line 498), no 1271 selector; setAllowlistSigner is onlyAdmin, admin a live EOA; signer has no code"
  claims: "b62ea75c8b0e89fbfb18ccb4d253283e4448a4d3ff1ff4642af451e4a707cfd0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed allowlist mints need the allowlist window (AuctionHouse.sol:596) and allowListEndDateTime() is 0; the owner can reopen it with setTimes (line 315)."
  claims: "22cfbe9498dcd40e0233abd5dccbe3e920581933ad234f1eeb4941d87d9423fd"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Allowlist window 0 and limits 0 (lines 596, 339, 373); mints go through nft.mint (599) and WildNFT's minter is not AuctionHouse; its owner can setMinter (WildNFT.sol:144)."
  claims: "0068e09e2a81d4a92c3e964c91fbaea067bce6d63c02267839d34326927d5d42"
related: []
---

## What happens

AuctionHouse checks the stored signer's ECDSA signature for allowlist mints, but the window has ended. Reopening needs new times and limits from its owner and admin, and the NFT's owner naming it minter again. Then a signer with real code breaks allowlist mints; EIP-7702 delegations still work.

## Evidence

- [verifySignature](https://etherscan.io/address/0x1802af5b824c6942fc9a55ef53885d963509cca4#code) recovers the signature with ECDSA against the stored signer; allowlist mints that use it must fall inside the allowlist window.
- [setAllowlistSigner and setTimes](https://etherscan.io/address/0x1802af5b824c6942fc9a55ef53885d963509cca4#code) replace the signer and set times; the [NFT](https://etherscan.io/address/0xfa8c82d1acfd714aaa54640adbbe733abb2f7875#code)'s owner must make it minter again.
- The allowlist window ends at time zero. The signer is [0xa8ea…fb91](https://etherscan.io/address/0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/artist/common/AuctionHouse.sol, line 490) recovers a signer on line 496 and tests it on line 498 against the signer it keeps in storage (allowlistSigner() returns 0xa8eaa9dc2d49624d0ca0bdefa30a6e2a957efb91). Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigner (contracts/artist/common/AuctionHouse.sol, line 330) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowListEndDateTime() is 0, so the window checks on lines 560 and 596 fail, and allowlistSupply() and allowlistMintMax() are 0. Reopening takes the owner's setTimes (line 315), the admin's setAllowlistSupply (339) and setAllowlistMintMax (373), and, since allowlist mints call nft.mint (line 599) and WildNFT mints only for its minter (lines 77, 163), WildNFT's owner 0xabc9…cdb9, an account without code, naming AuctionHouse minter with setMinter (line 144): its minter() is the AuctionHouse owner's account. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended allowlist window and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: a second reading (#371) adds what reopening also needs: the allowlist limits and the NFT owner restoring AuctionHouse as minter; migration notice and rating stand.
