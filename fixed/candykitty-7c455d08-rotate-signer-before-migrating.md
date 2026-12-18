---
id: candykitty-7c455d08-rotate-signer-before-migrating
format: 2
title: 'CandyKitty: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale has not started. If the owner reopens it, a signer with real code breaks presale, free and whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  name: CandyKitty
  code: verified
  code_url: https://etherscan.io/address/0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9#code
  copies: 2
  family: 8eba8ac4d09362bb1f3c32a94c982ab6
  upgradeable: 'no'
  admin: '0x3548eade80c5ed029a1cd19c8cd515977eed9e57'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  file: CandyKitty.sol
  line: 1979
  has: address signer = ECDSA.recover(message, _sig);
  says: requireValidSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  file: CandyKitty.sol
  line: 1980
  has: require(signer != address(0x00), "signer cannot be zero address");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  file: CandyKitty.sol
  line: 1969
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  fn: signerAddress()(address)
  is: '0xcc5db83bafde59b276a9b3bf7fd2b4dc847265ec'
  says: The signer it keeps in storage is 0xcc5db83bafde59b276a9b3bf7fd2b4dc847265ec at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xcc5db83bafde59b276a9b3bf7fd2b4dc847265ec'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  file: 'CandyKitty.sol'
  line: 1907
  has: 'require(status == Status.PreSale, "not in presale mint period");'
  says: preSaleMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  fn: 'status()(uint8)'
  is: 0
  says: At the block status() is 0, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  file: 'CandyKitty.sol'
  lines:
  - 2063
  - 2064
  has: 'function setStatus(Status _status) external onlyOwner {'
  says: The owner can set a sale stage with setStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9'
  fn: 'owner()(address)'
  is: '0x3548eade80c5ed029a1cd19c8cd515977eed9e57'
  says: The owner is an account without code that can reopen it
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(status == Status.PreSale, \"not in presale mint period\");') that fails at the block ( fn: 'status()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setStatus(Status _status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "7189451a624719a3bb72e2258ef59a5c31a76c6c9e34373f1dbbf05ec1057cba"
related: []
---

## What happens

CandyKitty checks the signer's ECDSA signature for presale, free and whitelist mints, but the sale is pending. The owner can set a sale stage; then a signer that takes real code breaks presale, free and whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [requireValidSignature](https://etherscan.io/address/0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setStatus](https://etherscan.io/address/0x7c455d0829f1132ba6fa8b70683b6717eaf2aac9#code) change the signer and set a sale stage, which is pending; only the owner can call them.
- The signer at the block is [0xcc5d…65ec](https://etherscan.io/address/0xcc5db83bafde59b276a9b3bf7fd2b4dc847265ec), an account without code.

## Reviewer notes

### Mechanism

requireValidSignature (CandyKitty.sol, line 1974) recovers a signer on line 1979 and tests it on line 1980 against the signer it keeps in storage (signerAddress() returns 0xcc5db83bafde59b276a9b3bf7fd2b4dc847265ec). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (CandyKitty.sol, line 1969) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 0, Pending, so preSaleMint, the signed entry, reverts at line 1907. The owner, an account without code that has sent transactions, can set a sale stage with setStatus (line 2063); the path is not closed for good. freeMint and whitelistMint, the other signed entries, need the FreeMint and Whitelist stages (lines 1924, 1938).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
