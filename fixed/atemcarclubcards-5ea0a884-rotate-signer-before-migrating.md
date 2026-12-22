---
id: atemcarclubcards-5ea0a884-rotate-signer-before-migrating
format: 2
title: 'ATEMCarClubCards: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is closed. If the owner reopens it, a signer with real code breaks signed public mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ea0a884970a8623be00aef2575fe669c808606b'
  name: ATEMCarClubCards
  code: verified
  code_url: https://etherscan.io/address/0x5ea0a884970a8623be00aef2575fe669c808606b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6caf6fa6452b2cc8e5c50168a9aeda27e3328a0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5ea0a884970a8623be00aef2575fe669c808606b'
  file: contracts/ATEM.sol
  line: 138
  has: return (_recover(hash, token) == signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5ea0a884970a8623be00aef2575fe669c808606b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5ea0a884970a8623be00aef2575fe669c808606b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5ea0a884970a8623be00aef2575fe669c808606b'
  file: contracts/ATEM.sol
  line: 105
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x5ea0a884970a8623be00aef2575fe669c808606b'
  file: 'contracts/ATEM.sol'
  line: 232
  has: 'require(_state == State.PublicMint, "not open yet");'
  says: publicMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x5ea0a884970a8623be00aef2575fe669c808606b'
  fn: '_state()(uint8)'
  is: 2
  says: At the block _state() is 2, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x5ea0a884970a8623be00aef2575fe669c808606b'
  file: 'contracts/ATEM.sol'
  lines:
  - 75
  - 76
  has: 'function setPublicMint() external onlyOwner {'
  says: The owner can reopen it with setPublicMint
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x5ea0a884970a8623be00aef2575fe669c808606b'
  fn: 'owner()(address)'
  is: '0xf6caf6fa6452b2cc8e5c50168a9aeda27e3328a0'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (ATEM.sol:138) compares an ECDSA recovery with stored signer, no 1271 selector in code; updateSigner (line 105) is onlyOwner and the owner is a live EOA (nonce 17)."
  claims: "4bf0d374afe8482bccf8df43e8b1e138386e306a2b68d3bc7c9be8c36138a76f"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(_state == State.PublicMint, \"not open yet\");') that fails at the block ( fn: '_state()(uint8)'  is: 2 ); the owner, an account without code, can reopen it ('function setPublicMint() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "88027a8115f8642514299f80c92db1d9102df0220484fd0d8b753ebf61499f39"
related: []
---

## What happens

ATEMCarClubCards checks the signer's ECDSA signature for signed public mints, but minting is closed. The owner can reopen it; then a signer that takes real code breaks signed public mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x5ea0a884970a8623be00aef2575fe669c808606b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner and setPublicMint](https://etherscan.io/address/0x5ea0a884970a8623be00aef2575fe669c808606b#code) change the signer and reopen the public mint, which is closed; only the owner can call them.

## Reviewer notes

### Mechanism

_verify (contracts/ATEM.sol, line 133) recovers a signer on line 138 and tests it on line 138 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/ATEM.sol, line 105) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _state() is 2, Closed, so publicMint, the signed entry, reverts at line 232. The owner, an account without code that has sent transactions, can reopen it with setPublicMint (line 75); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
