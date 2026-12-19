---
id: kollection-7e9b7d59-rotate-signer-before-migrating
format: 2
title: 'KOLLECTION: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The contract is paused, so no signed mint completes. If the owner unpauses, a signer with real code breaks the mints."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  name: KOLLECTION
  code: verified
  code_url: https://etherscan.io/address/0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d357823677665ae28fc1ff7d0ab1ce06478dd60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  file: contracts/Kollection.sol
  line: 156
  has: return signingAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  file: contracts/Kollection.sol
  line: 164
  has: function setSigningAddress
  says: setSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  fn: signingAddress()(address)
  is: '0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d'
  says: The signer it keeps in storage is 0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  file: contracts/Kollection.sol
  line: 201
  has: internal whenNotPaused override(ERC1155, ERC1155Supply)
  says: Every mint passes _beforeTokenTransfer, which refuses while the contract is paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: paused
  call: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  fn: paused()(bool)
  is: 'true'
  says: The contract is paused at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: unpause-setter
  source: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  file: contracts/Kollection.sol
  lines:
  - 150
  - 151
  has: 'function unpause() public onlyOwner { _unpause();'
  says: The owner can unpause
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29'
  fn: owner()(address)
  is: '0x0d357823677665ae28fc1ff7d0ab1ce06478dd60'
  says: The owner can unpause and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x0d357823677665ae28fc1ff7d0ab1ce06478dd60'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x0d357823677665ae28fc1ff7d0ab1ce06478dd60'
  min: 1
  says: The owner's transaction count at the block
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySig compares the ECDSA recovery with stored signingAddress (Kollection.sol:156), no 1271 selector, owner-only setSigningAddress (line 164), signer 0x9a16\u2026cd0d has no code"
  claims: "6e41d1a56172cbb3432617c8e61e66fcf66e0f8f056779f5358963a486faace4"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (Kollection.sol:156,161) covers mint and privateMint; paused() is true, _beforeTokenTransfer is whenNotPaused, unpause/setSigningAddress are onlyOwner"
  claims: "61fe5e93451347b6169176c6d360de0dad71b95217b9892972444f4b34a806db"
related: []
---

## What happens

KOLLECTION's signed mints are dormant: the contract is paused and every mint passes the pause check. The owner can unpause; mints then need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint and privateMint](https://etherscan.io/address/0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29#code) check an ECDSA signature against the stored signer; every mint passes a pause check that refuses while paused.
- [unpause and setSigningAddress](https://etherscan.io/address/0x7e9b7d592c0aabd1695ddf8a6916a672d10b9b29#code) reopen the mints and replace the signer; only the owner can call them.
- The contract is paused at the block; the owner is [0x0d35…dd60](https://etherscan.io/address/0x0d357823677665ae28fc1ff7d0ab1ce06478dd60), an account without code.

## Reviewer notes

### Mechanism

verifySig (contracts/Kollection.sol, line 154) recovers a signer on line 156 and tests it on line 156 against the signer it keeps in storage (signingAddress() returns 0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d). Neither isValidSignature selector is in the code, so that account is never asked. setSigningAddress (contracts/Kollection.sol, line 164) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true and _beforeTokenTransfer (line 201), which every mint, privateMint, crossMint and privateCrossMint passes, is whenNotPaused. The owner, an account without code that has sent transactions, can unpause (line 150); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the pause that holds every signed mint and the owner's unpause that reopens it; migration notice and rating stand.
