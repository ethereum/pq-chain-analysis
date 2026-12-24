---
id: erc721lendingpool02-b81d17a1-fixed-signer
format: 2
title: Rich Baby loans stop if the pool's fixed valuation signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed valuation key's account takes real code, borrowing stops; borrower and lender cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  name: ERC721LendingPool02
  code: verified
  code_url: https://etherscan.io/address/0xbc7ebb061235994f360ad3e3ca9de0264443ed6a#code
  proxy_of: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  copies: 1
  upgradeable: 'no'
  admin: '0xe1ea82ef81a6d7db87a8eb1108dc1754997c5a99'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Open a new pool with a replaceable valuation signer before the signer's account takes real code; this pool
  cannot replace it.
evidence_level: source
checks:
- id: clone
  code: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal proxy clone
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: clone-target
  bytecode: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  has: bc7ebb061235994f360ad3e3ca9de0264443ed6a
  says: the implementation address is fixed in the clone's code
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: signer
  call: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  fn: _valuationSigner()(address)
  is: '0x6C42f568a9D8A42f0672C6B01021c8aEC8981C5F'
  says: the valuation signer the pool trusts at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f'
  is: empty
  says: the valuation signer's account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f'
  is: 0
  says: the valuation signer has sent no transactions
  for:
  - notes
- id: verify
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  line: 1340
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: verify compares the recovered address with the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  line: 1350
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: borrow-verify
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  lines:
  - 1560
  - 1570
  has: _valuationSigner,
  says: borrow requires a signature that recovers to _valuationSigner
  for:
  - evidence-1
  - justification
  - what
- id: borrow-caller
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  lines:
  - 1571
  - 1576
  has: msg.sender == tx.origin
  says: borrow accepts a direct call from an ordinary account
  for:
  - notes
- id: borrow-context
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  line: 1577
  has: 'address contextUser = proxy ? tx.origin : msg.sender;'
  says: the caller of borrow is the borrower
  for:
  - notes
- id: owner-check
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  lines:
  - 1589
  - 1593
  has: IERC721(_supportedCollection).ownerOf(x[1]) == contextUser,
  says: the borrower must own the NFT being pledged
  for:
  - notes
- id: collateral
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  lines:
  - 1644
  - 1656
  has: IERC721(_supportedCollection).transferFrom(
  says: borrow takes the NFT as collateral
  for:
  - what
- id: init-assign
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  lines:
  - 1449
  - 1465
  has: _valuationSigner = valuationSigner;
  says: initialize sets the valuation signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-once
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  line: 1455
  has: ) public initializer {
  says: initialize carries the initializer modifier, so it runs once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-reverts
  call: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  fn: initialize(address,address,address,address,address)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize has already run and cannot run again
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-upgrade
  selector: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: no-setter
  selector: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  fn: setValuationSigner(address)
  absent: true
  says: the implementation has no valuation signer setter; no direct call replaces the key
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: no-1271
  selector: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - notes
- id: no-1271-legacy
  selector: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - notes
- id: not-paused
  call: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  fn: paused()(bool)
  is: 'false'
  says: the pool is not paused at the block
  for:
  - notes
- id: owner
  call: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  fn: owner()(address)
  is: '0xE1ea82Ef81A6D7dB87A8eb1108DC1754997C5a99'
  says: the pool's owner at the block
  for:
  - action
  - evidence-3
  - what
  - whose
- id: fund-source
  call: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  fn: _fundSource()(address)
  is: '0xE1ea82Ef81A6D7dB87A8eb1108DC1754997C5a99'
  says: loans are paid from the owner's own account
  for:
  - evidence-3
  - what
  - whose
- id: fund-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xE1ea82Ef81A6D7dB87A8eb1108DC1754997C5a99'
  is: '0'
  says: the owner, the fund source, holds no WETH at the block
  for:
  - evidence-3
  - whose
- id: money
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  lines:
  - 1612
  - 1615
  has: x[4] < IERC20(_supportedCurrency).balanceOf(_fundSource),
  says: borrow requires the loan to be below the fund source's WETH balance
  for:
  - notes
- id: fund-pull
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  lines:
  - 1622
  - 1626
  has: _fundSource,
  says: borrow pays the loan from the fund source to the borrower
  for:
  - what
  - whose
- id: collection
  call: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  fn: _supportedCollection()(address)
  is: '0x78fD3FA3cE045f59eb8C4DC7C21906295a8e3Ab4'
  says: the collateral collection
  for:
  - what
- id: collection-name
  call: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  fn: name()(string)
  is: Rich Baby
  says: the collateral collection is Rich Baby
  for:
  - what
- id: currency
  call: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  fn: _supportedCurrency()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool lends WETH
  for:
  - what
- id: duration
  call: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  fn: durationSeconds_poolParam(uint256)(uint32,uint32)
  args:
  - 1209600
  is:
  - 600
  - 3000
  says: a 14-day loan at 30% LTV is configured
  for:
  - notes
- id: babies-held
  call: '0x78fd3fa3ce045f59eb8c4dc7c21906295a8e3ab4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  is: '0'
  says: the pool holds no collateral NFTs at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xe1ea82ef81a6d7db87a8eb1108dc1754997c5a99'
  is: 221
  says: the owner is a live account with 221 transactions
  for:
  - action
- id: owner-code
  code: '0xe1ea82ef81a6d7db87a8eb1108dc1754997c5a99'
  is: empty
  says: the owner is an ordinary account
  for:
  - notes
- id: withdraw-erc20
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  lines:
  - 1771
  - 1776
  has: IERC20(currency).transfer(owner(), amount);
  says: tokens in the pool leave to the owner
  for:
  - whose
- id: borrow-bad-sig
  call: '0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c'
  fn: borrow(uint256[5],bytes,bool,address)
  args:
  - - 1000000000000000000
    - 1
    - 1209600
    - 999999999
    - 100000000000000000
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - false
  - '0x0000000000000000000000000000000000000000'
  reverts_with: 'SignatureVerifier: fake valuation provided!'
  says: borrow refuses a call whose signature does not recover to the signer
  for:
  - what
- id: who-sends
  source: '0xbc7ebb061235994f360ad3e3ca9de0264443ed6a'
  file: ERC721LendingPool02.sol
  lines:
  - 1549
  - 1554
  has: ') external nonReentrant whenNotPaused returns (bool) {'
  says: borrow is external; the borrower sends it with the valuation signature
  for:
  - what
  - justification
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b81d17a1, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 is marked Fixed by: vouch and the card has no unfixed; its own sentences show
    borrowers submit the fixed valuation signer''s signature and lose the loan while the signer loses nothing, so
    under patterns.md''s PQ-17 ruling (#3442, #3437) the card must say unfixed: third-party (and stay in findings/),
    not claim the amended text covers it.; what-2/justification: they say borrowing fails if the signer takes real
    code but never say who loses (borrowers, who send borrow and cannot make th (the card was edited after this
    answer)'
- who: reader-198, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC721LendingPool02 clone (45-byte minimal proxy, initialized): borrow requires a valuation signature
    from _valuationSigner, set only in initialize, with no setter or upgrade. PQ-17 INFORMATIONAL, impact liveness,
    covered (no unfixed), whose operator: the loaned WETH is the pool owner''s own (fund source = owner, holds no
    WETH at the block; pool not paused, owner live). If the signer''s account takes real code, borrowing fails and
    the owner loses the lending; borrowers keep their NFT. Refuter objected that borrowers lose the loan while the
    signer loses nothing and asked for unfixed: third-party; reader resolved it: the money at stake is the owner''s
    own WETH and the same code''s sibling clone 0xc06fec2c is settled covered on main, so the owner''s ruling counts
    it covered; reader also added who loses to what-2 and justification. Corrected draft accepted.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: borrow needs the fixed valuation signer's ECDSA signature, set only in initialize; the pool lends its owner's own WETH, so the owner's own-money case covers it."
  claims: "fa1e5feceaa2190635fe05541f6772c66861b10400682bccd29c271ce7eee7d4"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrow (ERC721LendingPool02.sol:1560-1570) requires the fixed _valuationSigner's ecrecover signature, set only in initialize; the clone has no upgrade or setter, so borrower and owner lose."
  claims: "db2728e1cacb370a3f1ddd122bd6c1a908f5f16acf6b1743ef4d6ff8bf486b6b"
related: []
---

## What happens

This pool lends its owner's WETH against a Rich Baby NFT only when a fixed valuation key has signed the NFT's price. If the key's account takes real code, borrowers lose the loan and the owner the lending; neither can make the key vouch or replace it. The owner holds no WETH now, so no loan passes.

## Evidence

- [borrow](https://etherscan.io/address/0xbc7ebb061235994f360ad3e3ca9de0264443ed6a#code) recovers the valuation signature with ecrecover and requires it to equal _valuationSigner, set only in initialize.
- [The pool](https://etherscan.io/address/0xb81d17a19c570e60ea25a7a7bae2aa8b27c5db5c#code) is a 45-byte clone whose implementation is fixed in its code; it has no upgrade or signer-setter function.
- [The owner](https://etherscan.io/address/0xe1ea82ef81a6d7db87a8eb1108dc1754997c5a99) is the fund source and holds no WETH at the block; the [signer](https://etherscan.io/address/0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f) has no code.

## Reviewer notes

### Mechanism

This 45-byte EIP-1167 clone delegates to 0xbc7ebb061235994f360ad3e3ca9de0264443ed6a. borrow (1549-1665) calls VerifySignaturePool02.verify with the collection, x[1], x[0], x[3], _valuationSigner and signature (1560-1570); verify (1329-1341) hashes abi.encodePacked(nft, tokenID, valuation, expireAtBlock) and requires recoverSigner(...) == _signer (1340); recoverSigner calls ecrecover directly (1350). _valuationSigner is written only in initialize at line 1460, which already ran (init-reverts). No function writes it again; the implementation has no setter or upgrade selector and the clone's target is fixed in its code. borrow requires msg.sender == tx.origin or a whitelisted intermediary (1571-1576); the caller is the borrower (1577) and must own the NFT (1589-1593). It transfers WETH from _fundSource (the owner) to msg.sender (1622-1626) and takes the NFT as collateral (1644-1656). At the block _valuationSigner is 0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f (no code, nonce 0); owner and _fundSource are 0xe1ea82ef81a6d7db87a8eb1108dc1754997c5a99 (no code, nonce 221); its WETH balance is 0, paused is false, the pool holds 0 BABY, and 14-day 30% LTV is configured. Amended text: the borrower sends borrow with the key's signature; the pool's owner lends its own WETH, but the key is another account and nothing shows one party holds both, so neither borrower nor owner is shown able to make it vouch: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify calls only ecrecover (1350); neither ERC-1271 selector is in the code.
- Ruled out: a setter, upgrade or direct call replacing the key: _valuationSigner is written only at line 1460 in initialize (already run); no setter or upgrade selector.
- Ruled out: the signer being zero or a contract: it is 0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f, no code and nonce 0, presumed live.
- Ruled out: a closed path: the pool is not paused, the owner is live (nonce 221) and can fund it; today the fund source holds no WETH.
- Ruled out: a direct path without a signature: only borrow uses the signer; repay, flashLoan and the withdraw functions check no signature.
- Ruled out: an EIP-7702 delegation at the signer: it still recovers; only an account that takes real code breaks the check.
- Ruled out: fixed gas: ecrecover is a Solidity call (1350) with all remaining gas; the dossier has no replay.
- Ruled out: a signature checked later: the check runs in the same call that lends; no dependents.
- Ruled out: a copy or unused implementation: one address, no copies; the row address is the initialized clone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4942: unfixed third-party: the borrower sends borrow and loses the loan; the fixed valuation key is set only in initialize and no direct call replaces it.
