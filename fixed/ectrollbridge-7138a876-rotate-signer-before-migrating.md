---
id: ectrollbridge-7138a876-rotate-signer-before-migrating
format: 2
title: 'ECTrollBridge: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Withdraw is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  name: ECTrollBridge
  code: verified
  code_url: https://etherscan.io/address/0x7138a87697d75e7014bcf9b6985f2ca053afeab4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f'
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
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  line: 179
  has: digest.recover(param.sign) == signer,
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  line: 197
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  fn: signer()(address)
  is: '0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f'
  says: The signer it keeps in storage is 0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: 'ECTrollBridge.sol'
  lines: [160, 163]
  has: 'require( status, "Error: status is not available" );'
  says: 'withdraw reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  fn: 'status()(bool)'
  is: false
  says: 'status at the block: withdraw is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: 'ECTrollBridge.sol'
  lines: [201, 202]
  has: 'function setStatus(bool status_) public onlyOwner { status = status_;'
  says: 'the owner can turn it on with setStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  fn: 'owner()(address)'
  is: '0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 179 compares digest.recover with the stored signer. setSigner (line 197) is onlyOwner, and the owner and signer is a code-less account with nonce 21. No 1271 selector is present."
  claims: "c909cb0b0b504b850a67497e5026a4266bdb9507f80d968b0480033a0e603b1e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw is shut at the block (status() read; ECTrollBridge.sol:160); the owner can reopen it with setStatus (line 201); recovery against the signer, no 1271 selector."
  claims: "9eb0138dc10e12591ee79ce82e42dea3eb95e763fa493c8e729e57e36875fd7c"
related: []
---

## What happens

ECTrollBridge's withdraw checks the stored signer's ECDSA signature, and at the block withdraw is shut: status is off. The owner can turn it on; then a signer that takes real code breaks withdraw. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [withdraw](https://etherscan.io/address/0x7138a87697d75e7014bcf9b6985f2ca053afeab4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStatus](https://etherscan.io/address/0x7138a87697d75e7014bcf9b6985f2ca053afeab4#code) change the signer and reopen withdraw, which is shut at the block.
- The signer at the block is [0xd4af…667f](https://etherscan.io/address/0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f), an account without code.

## Reviewer notes

### Mechanism

withdraw (ECTrollBridge.sol, line 159) recovers a signer on line 179 and tests it on line 179 against the signer it keeps in storage (signer() returns 0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (ECTrollBridge.sol, line 197) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is false at the block, so withdraw reverts (line 160). The owner, an account without code that has sent transactions, can turn it on with setStatus (line 201); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
