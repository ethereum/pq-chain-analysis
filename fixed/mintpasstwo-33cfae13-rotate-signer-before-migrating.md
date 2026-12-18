---
id: mintpasstwo-33cfae13-rotate-signer-before-migrating
format: 2
title: 'MintPassTwo: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The mint window has closed. If the owner sets a new window, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  name: MintPassTwo
  code: verified
  code_url: https://etherscan.io/address/0x33cfae13a9486c29cd3b11391cc7eca53822e8c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x79a20cf7331f37432e078d923074e42512e3585a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 171
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  file: contracts/PvSignedAllowlist.sol
  line: 21
  has: require(hash.toEthSignedMessageHash().recover(_signature) == signer, "signature invalid");
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  file: contracts/MintPassTwo.sol
  line: 123
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xfd64b63d4a54e6b1a0aa88e6623046c54f960d00'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  file: 'contracts/MintPassTwo.sol'
  line: 50
  has: 'require (block.timestamp > windowOpens && block.timestamp < windowCloses, "Window closed");'
  says: 'mint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  fn: 'windowCloses()(uint256)'
  is: 1649624400
  says: 'At the block windowCloses() is 1649624400, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  file: 'contracts/MintPassTwo.sol'
  lines:
  - 82
  - 89
  has: 'function editWindows('
  says: 'The owner can set a new window with editWindows'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  fn: 'owner()(address)'
  is: '0x79a20cf7331f37432e078d923074e42512e3585a'
  says: 'The owner is a Safe multisig that can set a new window'
  for:
  - what
  - evidence-2
  - notes
- id: owner-safe
  bytecode: '0x79a20cf7331f37432e078d923074e42512e3585a'
  has: 'a619486e'
  says: 'The owner''s code is a Safe proxy: it answers masterCopy()'
  for:
  - what
  - evidence-2
  - notes
- id: not-closed-forever
  storage: '0x33cfae13a9486c29cd3b11391cc7eca53822e8c7'
  slot: '0xb'
  is: '0x000000000000000000000101d07597b64b4878add0965bb1727247ced90c6ce8'
  says: 'mintingClosed, the byte after the two redeem flags packed above redeemContract in slot 11, is 0: closeMintingForever was never called'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs the window (line 50) and windowCloses is April 2022; mintingClosed in slot 11 is 0; editWindows (line 82) is onlyOwner and the owner is a Safe proxy. Every claim is backed."
  claims: "d07282caf9165cc529707f184ee282c0cf35b7867e33246da01475affe6ea313"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require (block.timestamp > windowOpens && block.timestamp < windowCloses, \"Window ) that fails at the block ( fn: 'windowCloses()(uint256)'  says: 'At the block windowCloses() is 1649624400, so the guard fails' ); the owner, a Safe proxy (its code answers masterCopy), can reopen it ('function editWindows('). Every claim is backed by a check that passed on the node."
  claims: "b51c497bd0714517d733ebd28a82beb1c48111921cf8f366a033a2a6237b99c9"
related: []
---

## What happens

MintPassTwo checks the signer's ECDSA signature for signed mints, but the mint window closed in April 2022. The owner can set a new window; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x33cfae13a9486c29cd3b11391cc7eca53822e8c7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and editWindows](https://etherscan.io/address/0x33cfae13a9486c29cd3b11391cc7eca53822e8c7#code) change the signer and set a new mint window, which closed in April 2022; only the owner can call them.
- The address recovered in its latest signature check on record is [0xfd64…0d00](https://etherscan.io/address/0xfd64b63d4a54e6b1a0aa88e6623046c54f960d00), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/PvSignedAllowlist.sol, line 14) recovers a signer on line 21 and tests it on line 21 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/PvSignedAllowlist.sol, line 51) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: windowCloses() is 1649624400, a time in April 2022, so mint, the signed entry, reverts at line 50. The owner, a Safe multisig, can set a new window with editWindows (line 82); the path is not closed for good. mintingClosed is still false (slot 11), so closeMintingForever has not been called.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
