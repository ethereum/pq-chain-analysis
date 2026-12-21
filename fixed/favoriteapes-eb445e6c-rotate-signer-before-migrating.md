---
id: favoriteapes-eb445e6c-rotate-signer-before-migrating
format: 2
title: 'FavoriteApes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The shop is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  name: FavoriteApes
  code: verified
  code_url: https://etherscan.io/address/0xeb445e6c4897b89686138c2366221b5f29d6300f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0301a9703b493c1dc12fa938613333480c0613aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifySigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  file: FavoriteApes.sol
  line: 3254
  has: return _messageHash.toEthSignedMessageHash().recover(_signature) == verifySigner;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  file: FavoriteApes.sol
  line: 3243
  has: function setVerifySigner
  says: setVerifySigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  fn: verifySigner()(address)
  is: '0x9441ac38201d9249ae2568b5fa4dddd8f6850df7'
  says: The signer it keeps in storage is 0x9441ac38201d9249ae2568b5fa4dddd8f6850df7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9441ac38201d9249ae2568b5fa4dddd8f6850df7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  file: 'FavoriteApes.sol'
  line: 3100
  has: 'require(!isClosed, "closed");'
  says: 'shop reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  fn: 'isClosed()(bool)'
  is: true
  says: 'isClosed at the block: shop is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  file: 'FavoriteApes.sol'
  lines: [3195, 3196]
  has: 'function setIsClosed(bool _closed) external onlyOwner { isClosed = _closed;'
  says: 'the owner can open it with setIsClosed'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  fn: 'owner()(address)'
  is: '0x0301a9703b493c1dc12fa938613333480c0613aa'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xeb445e6c4897b89686138c2366221b5f29d6300f'
  file: 'FavoriteApes.sol'
  line: 3127
  has: 'require(!isClosed, "closed");'
  says: 'shopToken, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (FavoriteApes.sol:3254) compares an ECDSA recovery with the stored verifySigner, which the owner (a live account) can replace with setVerifySigner; the signer has no code."
  claims: "923c3371016be432a2303092e4798f61eb9d4252d9a4913539196722dde8d636"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: shop is shut at the block (isClosed() read; FavoriteApes.sol:3100); the owner can reopen it with setIsClosed (line 3195); recovery against the signer, no 1271 selector."
  claims: "d64907daa1c94824bbd1275816a61994026fc5b5dce3cf3c308d9f1aa3e804bc"
related: []
---

## What happens

FavoriteApes's shop checks the stored signer's ECDSA signature, and at the block shop is shut: the shop is closed. The owner can open it; then a signer that takes real code breaks shop. The signer can be replaced first. Its other signed function, shopToken, is shut too.

## Evidence

- [verifySignature](https://etherscan.io/address/0xeb445e6c4897b89686138c2366221b5f29d6300f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifySigner and setIsClosed](https://etherscan.io/address/0xeb445e6c4897b89686138c2366221b5f29d6300f#code) change the signer and reopen shop, which is shut at the block.
- The signer at the block is [0x9441…0df7](https://etherscan.io/address/0x9441ac38201d9249ae2568b5fa4dddd8f6850df7), an account without code.

## Reviewer notes

### Mechanism

verifySignature (FavoriteApes.sol, line 3249) recovers a signer on line 3254 and tests it on line 3254 against the signer it keeps in storage (verifySigner() returns 0x9441ac38201d9249ae2568b5fa4dddd8f6850df7). Neither isValidSignature selector is in the code, so that account is never asked. setVerifySigner (FavoriteApes.sol, line 3243) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isClosed() is true, so shop and shopToken revert at lines 3100 and 3127. The owner, an account without code that has sent transactions, can open it with setIsClosed (line 3195); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
