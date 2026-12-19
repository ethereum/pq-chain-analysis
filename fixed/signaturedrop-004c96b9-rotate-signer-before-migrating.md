---
id: signaturedrop-004c96b9-rotate-signer-before-migrating
format: 2
title: 'SignatureDrop: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every listed token is minted. If the minter lists more, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x004c96b9456170b403cc2076941e869708dbf8f9'
  name: SignatureDrop
  code: verified
  code_url: https://etherscan.io/address/0xbd9fdebd651733e7eeab8a83536d57023c3d3225#code
  proxy_of: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  copies: 67
  family: 82075b4cd03516367595439fca018807
  admin: '0x550e970e31a45b06df01a00b1c89a478d4d5e00a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  file: contracts/extension/SignatureMintERC721Upgradeable.sol
  line: 33
  has: signer = _recoverAddress(_req, _signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  file: contracts/extension/SignatureMintERC721Upgradeable.sol
  line: 34
  has: success = !minted[_req.uid] && _isAuthorizedSigner(signer);
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  file: contracts/signature-drop/SignatureDrop.sol
  lines:
  - 185
  - 187
  has: if (tokenIdToMint + _req.quantity > nextTokenIdToLazyMint) {
  says: mintWithSignature, the signed entry, reverts before the signature check when no lazy-minted token is left
  for:
  - what
  - justification
  - notes
- id: guard-start
  source: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  file: erc721a-upgradeable/contracts/ERC721AUpgradeable.sol
  lines:
  - 67
  - 68
  has: return 0;
  says: token ids start at 0, so totalMinted() equals the next token id to mint
  for:
  - notes
- id: guard-state
  call: '0x004c96b9456170b403cc2076941e869708dbf8f9'
  fn: totalMinted()(uint256)
  is: 2569
  says: At the block 2,569 tokens are minted
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-2
  call: '0x004c96b9456170b403cc2076941e869708dbf8f9'
  fn: nextTokenIdToMint()(uint256)
  is: 2569
  says: At the block 2,569 tokens are lazy-minted, all of them minted, so the guard fails for any quantity
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  file: contracts/signature-drop/SignatureDrop.sol
  lines:
  - 141
  - 145
  has: ) public override onlyRole(minterRole) returns (uint256 batchId) {
  says: lazyMint, which adds tokens to mint, needs the minter role
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter-2
  source: '0xbd9fdebd651733e7eeab8a83536d57023c3d3225'
  file: contracts/signature-drop/SignatureDrop.sol
  lines:
  - 305
  - 306
  has: return hasRole(DEFAULT_ADMIN_ROLE, _msgSender());
  says: lazyMint also needs the admin role
  for:
  - what
  - evidence-2
  - notes
- id: minter
  call: '0x004c96b9456170b403cc2076941e869708dbf8f9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x550e970e31a45b06df01a00b1c89a478d4d5e00a'
  says: The minter role is held by 0x550e…e00a
  for:
  - what
  - evidence-2
  - notes
- id: minter-count
  call: '0x004c96b9456170b403cc2076941e869708dbf8f9'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: One account holds the minter role
  for:
  - notes
- id: admin-role
  call: '0x004c96b9456170b403cc2076941e869708dbf8f9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x550e970e31a45b06df01a00b1c89a478d4d5e00a'
  is: true
  says: The same account holds the admin role, so it can call lazyMint
  for:
  - what
  - evidence-2
  - notes
- id: reopener-code
  code: '0x550e970e31a45b06df01a00b1c89a478d4d5e00a'
  is: delegation
  says: The role holder is an account with an EIP-7702 delegation, not a contract
  for:
  - notes
- id: reopener-nonce
  nonce: '0x550e970e31a45b06df01a00b1c89a478d4d5e00a'
  min: 5232
  says: The role holder has sent transactions and is live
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
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature rejects qty 0 and reverts at SignatureDrop.sol:185-187 before _processRequest when _currentIndex = nextTokenIdToLazyMint = 2,569; 0x550e\u2026 holds minter and admin roles to lazyMint"
  claims: "b5cadc62d4935f2aed270add79cd90699338a636bc1940626ea7eae696f2d86d"
related: []
---

## What happens

SignatureDrop's signed mint is off: every listed token is minted. The minter can list more; then a signer that takes real code has its signatures refused and signed mints break. An EIP-7702 delegation keeps working. grantRole changes who may sign.

## Evidence

- [verify](https://etherscan.io/address/0xbd9fdebd651733e7eeab8a83536d57023c3d3225#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole and lazyMint](https://etherscan.io/address/0xbd9fdebd651733e7eeab8a83536d57023c3d3225#code) change who may sign and list new tokens; the signed mint is off until the minter lists more.

## Reviewer notes

### Mechanism

verify (contracts/extension/SignatureMintERC721Upgradeable.sol, line 27) recovers a signer on line 33 and tests it on line 34 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 67 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalMinted() and nextTokenIdToMint() are both 2,569 (token ids start at 0), so mintWithSignature, the signed entry, reverts at SignatureDrop.sol line 186 before the signature check. lazyMint (line 145, minter role; line 306, admin role) lists more tokens. One account, 0x550e…e00a, holds both roles; it carries an EIP-7702 delegation and has sent transactions, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
