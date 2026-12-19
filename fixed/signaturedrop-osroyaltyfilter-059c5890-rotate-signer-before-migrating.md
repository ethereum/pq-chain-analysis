---
id: signaturedrop-osroyaltyfilter-059c5890-rotate-signer-before-migrating
format: 2
title: 'This contract: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed mints are off. If a minter adds tokens, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x059c5890a39fbd83f0c9b19180fb3f4edc187802'
  name: SignatureDrop_OSRoyaltyFilter
  code: verified
  code_url: https://etherscan.io/address/0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c#code
  proxy_of: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  copies: 38
  family: f931c5894e5571e98a8ac11e1bd8fa6b
value:
  usd: 0
  basis: held
activity:
  txs_90d: 114
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  file: contracts/extension/SignatureMintERC721Upgradeable.sol
  line: 33
  has: signer = _recoverAddress(_req, _signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  file: contracts/extension/SignatureMintERC721Upgradeable.sol
  line: 34
  has: success = !minted[_req.uid] && _isAuthorizedSigner(signer);
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-entry
  source: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  file: 'contracts/signature-drop/SignatureDrop_OSRoyaltyFilter.sol'
  line: 180
  has: 'signer = _processRequest(_req, _signature);'
  says: 'mintWithSignature, the signed entry, reaches the signature check only after the guard above it'
  for:
  - what
  - notes
- id: guard-condition
  source: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  file: 'contracts/signature-drop/SignatureDrop_OSRoyaltyFilter.sol'
  lines:
  - 175
  - 176
  has: 'if (tokenIdToMint + _req.quantity > nextTokenIdToLazyMint) { revert("!Tokens");'
  says: 'mintWithSignature reverts unless the mint stays within the lazy-minted tokens'
  for:
  - what
  - justification
  - notes
- id: guard-minted-source
  source: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  file: 'contracts/signature-drop/SignatureDrop_OSRoyaltyFilter.sol'
  line: 297
  has: 'return _currentIndex - _startTokenId();'
  says: 'totalMinted() is the next token id to mint less the start id'
  for:
  - notes
- id: guard-start-id
  source: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  file: 'erc721a-upgradeable/contracts/ERC721AUpgradeable.sol'
  lines:
  - 67
  - 68
  has: 'function _startTokenId() internal view virtual returns (uint256) { return 0;'
  says: 'The start id is 0, so totalMinted() is the next token id to mint'
  for:
  - notes
- id: guard-state
  call: '0x059c5890a39fbd83f0c9b19180fb3f4edc187802'
  fn: 'totalMinted()(uint256)'
  is: 10300
  says: 'At the block the next token id to mint is 10,300'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-limit
  call: '0x059c5890a39fbd83f0c9b19180fb3f4edc187802'
  fn: 'nextTokenIdToMint()(uint256)'
  is: 10300
  says: 'Lazy-minted tokens end at 10,300, so every one is minted and the guard fails for any nonzero quantity'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-zero-quantity
  source: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  file: 'contracts/extension/SignatureMintERC721Upgradeable.sol'
  line: 53
  has: 'require(_req.quantity > 0, "0 qty");'
  says: 'A zero quantity passes the lazy-mint guard but reverts here, after the signature check, so no signed mint completes'
  for:
  - what
  - notes
- id: guard-setter
  source: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  file: 'contracts/extension/LazyMint.sol'
  lines:
  - 26
  - 31
  has: 'function lazyMint( uint256 _amount, string calldata _baseURIForTokens, bytes calldata _data ) public virtual override returns (uint256 batchId) { if (!_canLazyMint()) {'
  says: 'lazyMint adds lazy-minted tokens, which reopens signed mints'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter-role
  source: '0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c'
  file: 'contracts/signature-drop/SignatureDrop_OSRoyaltyFilter.sol'
  lines:
  - 284
  - 285
  has: 'function _canLazyMint() internal view virtual override returns (bool) { return hasRole(minterRole, _msgSender());'
  says: 'Only a holder of the minter role may call lazyMint'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: minter
  call: '0x059c5890a39fbd83f0c9b19180fb3f4edc187802'
  fn: 'getRoleMember(bytes32,uint256)(address)'
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x5ad190d59e1a7a9ed400b37e37c729ee11965f53'
  says: 'This account holds the minter role and can reopen signed mints'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: minter-code
  code: '0x5ad190d59e1a7a9ed400b37e37c729ee11965f53'
  is: empty
  says: 'The minter is an account without code'
  for:
  - notes
- id: minter-nonce
  nonce: '0x5ad190d59e1a7a9ed400b37e37c729ee11965f53'
  min: 1
  says: 'The minter has sent transactions'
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
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature line 175 reverts for nonzero qty (_currentIndex = nextTokenIdToLazyMint = 10,300); SignatureMintERC721Upgradeable.sol:53 has require(_req.quantity > 0) after verify; minter can lazyMint"
  claims: "bf9ab9c99d9d2c696ad91df1a44dd36210b9c53dd417eb0951790979ed83850c"
related: []
---

## What happens

This contract checks an ECDSA signature of a signing-role holder for signed mints, but signed mints are off: every lazy-minted token is minted. A minter can lazy-mint more; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. grantRole changes who may sign.

## Evidence

- [verify](https://etherscan.io/address/0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole and lazyMint](https://etherscan.io/address/0xd11c97dd5f5546b5bbd630d7d1d7327481b0b92c#code) change who may sign and add tokens to mint; signed mints are off because every lazy-minted token is minted.

## Reviewer notes

### Mechanism

verify (contracts/extension/SignatureMintERC721Upgradeable.sol, line 27) recovers a signer on line 33 and tests it on line 34 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalMinted() and nextTokenIdToMint() are both 10,300 (the start id is 0), so mintWithSignature, the signed entry, reverts at contracts/signature-drop/SignatureDrop_OSRoyaltyFilter.sol line 175 for any nonzero quantity, before it calls the check on line 180; a zero quantity passes line 175 and reaches the signature check, then reverts at the zero-quantity test (contracts/extension/SignatureMintERC721Upgradeable.sol line 53), so no signed mint completes. lazyMint (contracts/extension/LazyMint.sol line 26, allowed by _canLazyMint on line 284 only to the minter role) adds tokens; 0x5ad190d59e1a7a9ed400b37e37c729ee11965f53, an account without code that has sent transactions, holds the minter role and can call it; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
