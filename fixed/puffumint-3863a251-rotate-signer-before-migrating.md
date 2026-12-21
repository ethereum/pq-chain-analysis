---
id: puffumint-3863a251-rotate-signer-before-migrating
format: 2
title: 'PuffuMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale window has ended. If the owner sets a new one, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  name: PuffuMint
  code: verified
  code_url: https://etherscan.io/address/0x3863a251ffc8b744b1a834dda124865afcd9aede#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc945afab256de39df42143262aa9c4b91dc3238a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAllowlistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  line: 87
  has: (address recovered, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, signature);
  says: _verifyAllowlist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  line: 88
  has: return err == ECDSA.RecoverError.NoError && recovered == allowlistSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  line: 138
  has: function setAllowlistSigner
  says: setAllowlistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  fn: allowlistSigner()(address)
  is: '0xa0a4a05f3511d730632815fe8d7281ad96a5c048'
  says: The signer it keeps in storage is 0xa0a4a05f3511d730632815fe8d7281ad96a5c048 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa0a4a05f3511d730632815fe8d7281ad96a5c048'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  line: 77
  has: 'require(saleActive(), "sale not active");'
  says: mint, the signed entry, reverts unless the sale is active
  for:
  - what
  - justification
  - notes
- id: guard-window
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  lines:
  - 93
  - 94
  has: '&& block.timestamp <= saleEnd;'
  says: The sale is active only up to saleEnd
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  fn: saleActive()(bool)
  is: false
  says: At the block the sale is not active, so the guard fails
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-end
  call: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  fn: saleEnd()(uint64)
  is: 1782410400
  says: The sale window ended at 1782410400 (2026-06-25), before the block
  for:
  - what
  - justification
  - notes
- id: guard-setter
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  line: 127
  has: 'function setSaleWindow(uint64 start, uint64 end) external onlyOwner {'
  says: The owner can set a new sale window with setSaleWindow
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  fn: owner()(address)
  is: '0xc945afab256de39df42143262aa9c4b91dc3238a'
  says: The owner, who can reopen it, is 0xc945…238a
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xc945afab256de39df42143262aa9c4b91dc3238a'
  is: empty
  says: The owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xc945afab256de39df42143262aa9c4b91dc3238a'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
- id: view-recovers
  source: '0x3863a251ffc8b744b1a834dda124865afcd9aede'
  file: src/PuffuMint.sol
  line: 98
  has: 'function isAllowlisted(address wallet, bytes calldata signature) external view returns (bool) {'
  says: isAllowlisted, a view that changes nothing, also runs the recovery
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyAllowlist checks ECDSA against the stored allowlistSigner (lines 87-88), with no 1271 path; the owner's setAllowlistSigner (line 138) rotates it; the signer has no code."
  claims: "89008b76fd8b5a78aa831c9e757590b83c857fc46279b071618e90d7d31d1d6f"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint calls _mintChecked, whose require(saleActive()) (line 77) fails since saleEnd 1782410400 is past; onlyOwner setSaleWindow (127) reopens it; recover/match at 87-88 vs stored allowlistSigner"
  claims: "dc21cf99466a45686bd21380b343eaf41368f12ddc1e4f281b0387fe87fb0418"
related: []
---

## What happens

PuffuMint checks the signer's ECDSA signature for allowlist mints, but its sale window has ended. The owner can set a new window; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyAllowlist](https://etherscan.io/address/0x3863a251ffc8b744b1a834dda124865afcd9aede#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowlistSigner and setSaleWindow](https://etherscan.io/address/0x3863a251ffc8b744b1a834dda124865afcd9aede#code) change the signer and open a new sale window for the signed mint, which is off; only the owner can call them.
- The signer at the block is [0xa0a4…c048](https://etherscan.io/address/0xa0a4a05f3511d730632815fe8d7281ad96a5c048), an account without code.

## Reviewer notes

### Mechanism

_verifyAllowlist (src/PuffuMint.sol, line 85) recovers a signer on line 87 and tests it on line 88 against the signer it keeps in storage (allowlistSigner() returns 0xa0a4a05f3511d730632815fe8d7281ad96a5c048). Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigner (src/PuffuMint.sol, line 138) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleActive() is false because saleEnd (1782410400, 2026-06-25) is past (lines 93-94), so mint, the signed entry, reverts at line 77 in _mintChecked. The owner, an account without code that has sent transactions, can set a new window with setSaleWindow (line 127); the path is not closed for good. isAllowlisted (line 98), a view, still runs the recovery but changes nothing.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
