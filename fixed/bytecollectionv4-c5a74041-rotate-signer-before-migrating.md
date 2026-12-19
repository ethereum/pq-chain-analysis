---
id: bytecollectionv4-c5a74041-rotate-signer-before-migrating
format: 2
title: 'ByteCollectionV4: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop at the token cap, reached at 2,500. If the admin raises it, a signer with real code breaks them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5a7404135cb39d9280303bb23420d0545152972'
  name: ByteCollectionV4
  code: verified
  code_url: https://etherscan.io/address/0xc5a7404135cb39d9280303bb23420d0545152972#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xc5a7404135cb39d9280303bb23420d0545152972'
  file: contracts/token/ByteCollectionV4.sol
  line: 364
  has: signer = ECDSA.recover(_hashTypedDataV4(keccak256(_encodeMintRequest(req))), signature);
  says: _processRequest recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc5a7404135cb39d9280303bb23420d0545152972'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc5a7404135cb39d9280303bb23420d0545152972'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc5a7404135cb39d9280303bb23420d0545152972'
  file: contracts/token/ByteCollectionV4.sol
  line: 366
  has: if (!hasRole(MINTER_ROLE, signer)) {
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xc5a7404135cb39d9280303bb23420d0545152972'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cap-condition
  source: '0xc5a7404135cb39d9280303bb23420d0545152972'
  file: contracts/token/ByteCollectionV4.sol
  line: 134
  has: if (_nextTokenId + _req.quantity > _maxTokenId) revert MaxTokenIdReached();
  says: mintWithSignature stops at the token cap before it checks the signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-reached
  call: '0xc5a7404135cb39d9280303bb23420d0545152972'
  data: '0x1f7507dd000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xbd6cd4b1'
  says: A signed mint of one token reverts MaxTokenIdReached at the block, before any signature is read
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply
  call: '0xc5a7404135cb39d9280303bb23420d0545152972'
  fn: totalSupply()(uint256)
  is: 2500
  says: 2,500 tokens exist at the block
  for:
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0xc5a7404135cb39d9280303bb23420d0545152972'
  file: contracts/token/ByteCollectionV4.sol
  line: 109
  has: function setMaxTokenId(uint256 value) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: The admin can raise the token cap
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: admin
  call: '0xc5a7404135cb39d9280303bb23420d0545152972'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x23262a5e3128b86a5c7a99c6f990d9e641600901'
  is: true
  says: The admin is a Safe
  for:
  - evidence-2
  - notes
- id: admin-count
  call: '0xc5a7404135cb39d9280303bb23420d0545152972'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: It is the only admin
  for:
  - notes
- id: admin-threshold
  call: '0x23262a5e3128b86a5c7a99c6f990d9e641600901'
  fn: getThreshold()(uint256)
  is: 2
  says: The Safe needs two owners' signatures
  for:
  - evidence-2
  - notes
- id: admin-owner-1
  call: '0x23262a5e3128b86a5c7a99c6f990d9e641600901'
  fn: isOwner(address)(bool)
  args:
  - '0xbb3f6b806794c927e00b7f21c02c080dd1d21022'
  is: true
  says: An owner of the Safe
  for:
  - notes
- id: admin-owner-1-live
  nonce: '0xbb3f6b806794c927e00b7f21c02c080dd1d21022'
  min: 1
  says: That owner has sent transactions
  for:
  - notes
- id: admin-owner-2
  call: '0x23262a5e3128b86a5c7a99c6f990d9e641600901'
  fn: isOwner(address)(bool)
  args:
  - '0xfc42c8faec0607c97d2ddcdf94f86f6fede1573a'
  is: true
  says: A second owner of the Safe
  for:
  - notes
- id: admin-owner-2-live
  nonce: '0xfc42c8faec0607c97d2ddcdf94f86f6fede1573a'
  min: 1
  says: That owner has sent transactions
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint of one token reverts MaxTokenIdReached at the block (line 134); live 2-of-2 Safe admin can setMaxTokenId (line 109); grantRole changes MINTER_ROLE"
  claims: "2899d5f4bb85c942f661a28233643e7a5ef4888170393d55d22d0951b3934f44"
related: []
---

## What happens

ByteCollectionV4 checks an ECDSA signature in mintWithSignature against holders of its signing role, but signed mints are shut: the token cap is reached. The admin, a Safe, can raise it; then a signer with real code breaks them. EIP-7702 delegations still work. grantRole changes who may sign.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xc5a7404135cb39d9280303bb23420d0545152972#code) stops at the token cap, then recovers the signature with ECDSA and accepts only a holder of its signing role.
- [setMaxTokenId](https://etherscan.io/address/0xc5a7404135cb39d9280303bb23420d0545152972#code) raises the cap; only the admin, [Safe 0x2326…0901](https://etherscan.io/address/0x23262a5e3128b86a5c7a99c6f990d9e641600901) (two of its owners sign), can call it.
- At the block 2,500 tokens exist and a [signed mint](https://etherscan.io/address/0xc5a7404135cb39d9280303bb23420d0545152972#code) of one token reverts MaxTokenIdReached.

## Reviewer notes

### Mechanism

_processRequest (contracts/token/ByteCollectionV4.sol, line 359) recovers a signer on line 364 and tests it on line 366 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintWithSignature reverts MaxTokenIdReached (ByteCollectionV4.sol:134) before reading a signature: a simulated one-token mint reverts with it at the block, and totalSupply() is 2500. Only the admin can raise the cap with setMaxTokenId (line 109); the admin, alone in DEFAULT_ADMIN_ROLE, is a Safe 1.4.1 needing 2 signatures whose owners include 0xbb3f6b806794c927e00b7f21c02c080dd1d21022 and 0xfc42c8faec0607c97d2ddcdf94f86f6fede1573a, accounts that have sent transactions. The path is not closed for good. 24 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the token cap reached (2,500 tokens) and how its admin Safe can raise it; migration notice and rating stand.
