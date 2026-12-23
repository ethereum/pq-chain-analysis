---
id: exenobridgenode-fcc4c4d2-rotate-signer-before-migrating
format: 2
title: 'ExenoBridgeNode: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The bridge is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  name: ExenoBridgeNode
  code: verified
  code_url: https://etherscan.io/address/0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa190d367c57f35eb50327803599e5d139b98a045'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRouter before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 1950
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(payload)), signature);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 1951
  has: require(signer == router,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 2341
  has: function setRouter
  says: setRouter changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  fn: router()(address)
  is: '0xba136f7c09a8803d65a141ac023ce5a9ffa43f4a'
  says: The signer it keeps in storage is 0xba136f7c09a8803d65a141ac023ce5a9ffa43f4a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xba136f7c09a8803d65a141ac023ce5a9ffa43f4a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: 'ExenoBridgeNode.sol'
  line: 1762
  has: 'external payable nonReentrant whenNotPaused'
  says: 'deposit reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: deposit is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: 'ExenoBridgeNode.sol'
  lines: [2388, 2391]
  has: 'function unpause() external onlyOwner { _unpause();'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  fn: 'owner()(address)'
  is: '0xa190d367c57f35eb50327803599e5d139b98a045'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: 'ExenoBridgeNode.sol'
  line: 1776
  has: 'external payable nonReentrant whenNotPaused'
  says: 'deposit(bytes), another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-2
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: 'ExenoBridgeNode.sol'
  line: 1802
  has: 'external payable nonReentrant whenNotPaused'
  says: 'withdraw, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-3
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: 'ExenoBridgeNode.sol'
  line: 1816
  has: 'external payable nonReentrant whenNotPaused'
  says: 'withdraw(bytes), another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-4
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: 'ExenoBridgeNode.sol'
  line: 1924
  has: 'internal override nonReentrant whenNotPaused'
  says: 'onTransferReceived, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySignature recovers via ECDSA and requires signer == router (lines 1950-1951), no 1271 selector; owner-only setRouter (2341) rotates; router() 0xba13\u20263f4a has no code."
  claims: "eec6bf78feeb67add9babd5d997b422b89ba6d6ca928c1a0d08e69e818a3422a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit is shut at the block (paused() read; ExenoBridgeNode.sol:1762); the owner can reopen it with unpause (line 2388); recovery against the signer, no 1271 selector."
  claims: "fe7aa7304db7ce06624c9e15b3eb0157efb0ac275b10af43948782dbe5eddcce"
related: []
---

## What happens

ExenoBridgeNode's deposit, withdraw and onTransferReceived check the stored signer's ECDSA signature, and all are shut at the block: the bridge is paused. The owner can unpause it; then a signer that takes real code breaks them. The signer can be replaced first.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setRouter and unpause](https://etherscan.io/address/0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016#code) change the signer and unpause deposit, which is shut at the block; only the owner can call them.
- The signer at the block is [0xba13…3f4a](https://etherscan.io/address/0xba136f7c09a8803d65a141ac023ce5a9ffa43f4a), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (ExenoBridgeNode.sol, line 1941) recovers a signer on line 1950 and tests it on line 1951 against the signer it keeps in storage (router() returns 0xba136f7c09a8803d65a141ac023ce5a9ffa43f4a). Neither isValidSignature selector is in the code, so that account is never asked. setRouter (ExenoBridgeNode.sol, line 2341) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so both deposit and both withdraw functions (whenNotPaused, lines 1762, 1776, 1802 and 1816) and onTransferReceived, through _transferReceived (line 1924), revert. The owner, an account without code that has sent transactions, can unpause it (line 2388); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
