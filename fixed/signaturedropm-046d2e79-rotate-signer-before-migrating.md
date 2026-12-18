---
id: signaturedropm-046d2e79-rotate-signer-before-migrating
format: 2
title: 'SignatureDropM: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed mints are off. If a minter adds tokens, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x046d2e7983105981071e9bb8345d75a598ef3a65'
  name: SignatureDropM
  code: verified
  code_url: https://etherscan.io/address/0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda#code
  proxy_of: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  copies: 21
  family: 14cbe9b3d3284369cce5d3f2b528e39e
  admin: '0xb998e0830c027d51eb1b5f70793b411223f1d68f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  file: contracts/extension/SignatureMintERC721Upgradeable.sol
  line: 48
  has: signer = _recoverAddress(_req, _signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  file: contracts/extension/SignatureMintERC721Upgradeable.sol
  line: 49
  has: success = !minted[_req.uid] && _isAuthorizedSigner(signer);
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-entry
  source: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  file: 'contracts/prebuilts-migration/signature-drop/SignatureDropM.sol'
  line: 211
  has: 'signer = _processRequest(_req, _signature);'
  says: 'mintWithSignature, the signed entry, reaches the signature check only after the guard above it'
  for:
  - what
  - notes
- id: guard-condition
  source: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  file: 'contracts/prebuilts-migration/signature-drop/SignatureDropM.sol'
  lines:
  - 205
  - 207
  has: 'uint256 tokenIdToMint = nextTokenIdToClaim; if (tokenIdToMint + _req.quantity > nextTokenIdToLazyMint) { revert SignatureDropExceedMaxSupply('
  says: 'mintWithSignature reverts unless the mint stays within the lazy-minted tokens'
  for:
  - what
  - justification
  - notes
- id: guard-minted-source
  source: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  file: 'contracts/prebuilts-migration/signature-drop/SignatureDropM.sol'
  lines:
  - 358
  - 359
  has: 'function totalMinted() external view returns (uint256) { return nextTokenIdToClaim;'
  says: 'totalMinted() is the next token id to mint'
  for:
  - notes
- id: guard-state
  call: '0x046d2e7983105981071e9bb8345d75a598ef3a65'
  fn: 'totalMinted()(uint256)'
  is: 3800
  says: 'At the block the next token id to mint is 3,800'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-limit
  call: '0x046d2e7983105981071e9bb8345d75a598ef3a65'
  fn: 'nextTokenIdToMint()(uint256)'
  is: 3800
  says: 'Lazy-minted tokens end at 3,800, so every one is minted and the guard fails for any nonzero quantity'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-zero-quantity
  source: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  file: 'contracts/extension/SignatureMintERC721Upgradeable.sol'
  lines:
  - 72
  - 73
  has: 'if (_req.quantity == 0) { revert SignatureMintInvalidQuantity();'
  says: 'A zero quantity passes the lazy-mint guard but reverts here in _processRequest, after the signature check, so no signed mint completes'
  for:
  - what
  - notes
- id: guard-setter
  source: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  file: 'contracts/extension/LazyMint.sol'
  lines:
  - 32
  - 38
  has: 'function lazyMint( uint256 _amount, string calldata _baseURIForTokens, bytes calldata _data ) public virtual override returns (uint256 batchId) { if (!_canLazyMint()) {'
  says: 'lazyMint adds lazy-minted tokens, which reopens signed mints'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter-role
  source: '0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda'
  file: 'contracts/prebuilts-migration/signature-drop/SignatureDropM.sol'
  lines:
  - 337
  - 338
  has: 'function _canLazyMint() internal view virtual override returns (bool) { return hasRole(MINTER_ROLE, msg.sender);'
  says: 'Only a holder of MINTER_ROLE may call lazyMint'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: minter
  call: '0x046d2e7983105981071e9bb8345d75a598ef3a65'
  fn: 'getRoleMember(bytes32,uint256)(address)'
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xb998e0830c027d51eb1b5f70793b411223f1d68f'
  says: 'This account holds MINTER_ROLE and can reopen signed mints'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: minter-code
  code: '0xb998e0830c027d51eb1b5f70793b411223f1d68f'
  is: empty
  says: 'The minter is an account without code'
  for:
  - notes
- id: minter-nonce
  nonce: '0xb998e0830c027d51eb1b5f70793b411223f1d68f'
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
  note: "tools/verify_card.py, another model, from --prepare: SignatureDropM.sol:206 reverts for nonzero qty (nextTokenIdToClaim = nextTokenIdToLazyMint = 3,800); _processRequest lines 72-73 revert qty 0 after verify; MINTER_ROLE EOA can lazyMint"
  claims: "a33536d0bfd5539ee9184b8b15ee4f7b8c5bc37c46f313c6396fb776e0f2cc6f"
related: []
---

## What happens

SignatureDropM checks an ECDSA signature of a signing-role holder for signed mints, but signed mints are off: every lazy-minted token is minted. A minter can lazy-mint more; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. grantRole changes who may sign.

## Evidence

- [verify](https://etherscan.io/address/0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole and lazyMint](https://etherscan.io/address/0x1bce8e9c5adfb51cbfd35b54fb2013400b717cda#code) change who may sign and add tokens to mint; signed mints are off because every lazy-minted token is minted.

## Reviewer notes

### Mechanism

verify (contracts/extension/SignatureMintERC721Upgradeable.sol, line 44) recovers a signer on line 48 and tests it on line 49 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalMinted() (the next token id to claim) and nextTokenIdToMint() are both 3,800, so mintWithSignature, the signed entry, reverts at contracts/prebuilts-migration/signature-drop/SignatureDropM.sol line 206 for any nonzero quantity, before it calls the check on line 211; a zero quantity passes line 206 and reaches the signature check, then reverts at the zero-quantity test in _processRequest (contracts/extension/SignatureMintERC721Upgradeable.sol line 72), so no signed mint completes. lazyMint (contracts/extension/LazyMint.sol line 32, allowed by _canLazyMint on line 337 only to MINTER_ROLE) adds tokens; 0xb998e0830c027d51eb1b5f70793b411223f1d68f, an account without code that has sent transactions, holds MINTER_ROLE and can call it; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
