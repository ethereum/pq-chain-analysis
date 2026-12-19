---
id: fancygirlsweb3-cb564414-rotate-signer-before-migrating
format: 2
title: 'fancyGirlsWeb3: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The private sale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  name: fancyGirlsWeb3
  code: verified
  code_url: https://etherscan.io/address/0xcb56441411d989026a4952c57eaa9f4887f4d094#code
  copies: 1
  upgradeable: 'no'
  admin: '0x674e9933f9e813ca6d68766716c3516049153d63'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  file: fancyGirlsWeb3.sol
  line: 1477
  has: return recoverSigner(
  says: isOwnersSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  file: fancyGirlsWeb3.sol
  line: 1483
  has: ) == _contractOwner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  file: fancyGirlsWeb3.sol
  line: 767
  has: function transferOwnership
  says: transferOwnership changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  fn: owner()(address)
  is: '0x674e9933f9e813ca6d68766716c3516049153d63'
  says: The signer it keeps in storage is 0x674e9933f9e813ca6d68766716c3516049153d63 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x674e9933f9e813ca6d68766716c3516049153d63'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  file: 'fancyGirlsWeb3.sol'
  lines: [1021, 1024]
  has: 'require( _privateSaleStarted, "Private sale has not yet started" );'
  says: 'mintWithSignature reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  fn: 'privateSaleStarted()(bool)'
  is: false
  says: 'privateSaleStarted at the block: mintWithSignature is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  file: 'fancyGirlsWeb3.sol'
  lines: [807, 817]
  has: 'function setPrivateSaleStarted('
  says: 'the owner can start it with setPrivateSaleStarted'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  fn: 'owner()(address)'
  is: '0x674e9933f9e813ca6d68766716c3516049153d63'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xcb56441411d989026a4952c57eaa9f4887f4d094'
  file: 'fancyGirlsWeb3.sol'
  lines: [1044, 1047]
  has: 'require( _privateSaleStarted, "Private sale has not yet started" );'
  says: 'safeMintWithSignature, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isOwnersSignature (lines 1477-1483) checks ecrecover against _contractOwner with no 1271 path; transferOwnership (767) replaces it; owner 0x674e\u20263d63 has no code"
  claims: "d389a0dfe80dde822610846e8f1475b0e28781958dfac08104b63531c3940b11"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature is shut at the block (fancyGirlsWeb3.sol:1021); the owner can reopen it with setPrivateSaleStarted (line 807)."
  claims: "e756b5604c7f44abe08e4cb2fdbc3077d9603c29d4c72de3a253f64840cc24d6"
related: []
---

## What happens

fancyGirlsWeb3's mintWithSignature checks the stored signer's ECDSA signature, and at the block mintWithSignature is shut: the private sale has not started. The owner can start it; then a signer that takes real code breaks mintWithSignature. The signer can be replaced first.

## Evidence

- [isOwnersSignature](https://etherscan.io/address/0xcb56441411d989026a4952c57eaa9f4887f4d094#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [transferOwnership and setPrivateSaleStarted](https://etherscan.io/address/0xcb56441411d989026a4952c57eaa9f4887f4d094#code) change the signer and reopen mintWithSignature, which is shut at the block.
- The signer at the block is [0x674e…3d63](https://etherscan.io/address/0x674e9933f9e813ca6d68766716c3516049153d63), an account without code.

## Reviewer notes

### Mechanism

isOwnersSignature (fancyGirlsWeb3.sol, line 1469) recovers a signer on line 1477 and tests it on line 1483 against the signer it keeps in storage (owner() returns 0x674e9933f9e813ca6d68766716c3516049153d63). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership (fancyGirlsWeb3.sol, line 767) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateSaleStarted() is false, so mintWithSignature and safeMintWithSignature revert at lines 1021 and 1044. The owner, an account without code that has sent no transaction and is presumed live, can start it with setPrivateSaleStarted (line 807); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
