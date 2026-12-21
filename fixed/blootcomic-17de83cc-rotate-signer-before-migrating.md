---
id: blootcomic-17de83cc-rotate-signer-before-migrating
format: 2
title: 'BlootComic: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The mint window is closed. If the owner reopens it, a signer with real code breaks mints; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17de83ccdce5baa4cffdf0dc9546779392cdbb56'
  name: BlootComic
  code: verified
  code_url: https://etherscan.io/address/0x17de83ccdce5baa4cffdf0dc9546779392cdbb56#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfd64b63d4a54e6b1a0aa88e6623046c54f960d00'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x17de83ccdce5baa4cffdf0dc9546779392cdbb56'
  file: '@pixelvault/contracts/PvSignedAllowlist.sol'
  line: 21
  has: require(hash.toEthSignedMessageHash().recover(_signature) == signer, "signature invalid");
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x17de83ccdce5baa4cffdf0dc9546779392cdbb56'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x17de83ccdce5baa4cffdf0dc9546779392cdbb56'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x17de83ccdce5baa4cffdf0dc9546779392cdbb56'
  file: contracts/BlootComic.sol
  line: 62
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window-condition
  source: '0x17de83ccdce5baa4cffdf0dc9546779392cdbb56'
  file: BlootComic.sol
  line: 46
  has: require (block.timestamp > windowOpens && block.timestamp < windowCloses, "Window closed");
  says: mint, the caller of _verify, runs only inside its time window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-closed
  call: '0x17de83ccdce5baa4cffdf0dc9546779392cdbb56'
  fn: windowCloses()(uint256)
  is: 0
  says: The window closes at time zero, so mint reverts at the block
  for:
  - what
  - evidence-3
  - notes
- id: window-setter
  source: '0x17de83ccdce5baa4cffdf0dc9546779392cdbb56'
  file: BlootComic.sol
  lines:
  - 30
  - 33
  has: ) external onlyOwner {
  says: The owner can set a new window with editWindows
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x17de83ccdce5baa4cffdf0dc9546779392cdbb56'
  fn: owner()(address)
  is: '0xfd64b63d4a54e6b1a0aa88e6623046c54f960d00'
  says: The owner is an account without code that can reopen the window and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (PvSignedAllowlist.sol:21) compares the ECDSA-recovered address with the stored signer and has no 1271 path; setSigner (BlootComic.sol:62) is onlyOwner, and the owner is a live account with no code."
  claims: "b1b694f18c858ed367b365cf2a1f2c1392e36b6535eb04c76145ba78b784e6d1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs its window (BlootComic.sol:46) and windowCloses() is 0; the owner can set one with editWindows (line 30)."
  claims: "6410ae7f78ab42253261247dcec57e994630944025c76ead5a7ce5716fa2e4da"
related: []
---

## What happens

BlootComic's mint, its only signed function, is outside its window: both window times are zero. The owner can set a new window; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x17de83ccdce5baa4cffdf0dc9546779392cdbb56#code) runs only inside its time window, then recovers the signature with ECDSA against the stored signer.
- [setSigner and editWindows](https://etherscan.io/address/0x17de83ccdce5baa4cffdf0dc9546779392cdbb56#code) replace the signer and set a new window; only the owner can call them.
- The window closes at time zero; the owner is [0xfd64…0d00](https://etherscan.io/address/0xfd64b63d4a54e6b1a0aa88e6623046c54f960d00), an account without code.

## Reviewer notes

### Mechanism

_verify (@pixelvault/contracts/PvSignedAllowlist.sol, line 14) recovers a signer on line 21 and tests it on line 21 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (@pixelvault/contracts/PvSignedAllowlist.sol, line 57) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: windowOpens() and windowCloses() are 0, so the check on line 46 fails. The owner, an account without code that has sent transactions, can set a new window with editWindows (line 30); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed mint window and the owner's way to reopen it; migration notice and rating stand.
