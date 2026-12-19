---
id: animapes-b9252199-rotate-signer-before-migrating
format: 2
title: 'AnimApes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The contract is paused. If the owner unpauses it, a signer with real code breaks voucher mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9252199a4c33399f5dcdca04d972b8c727b1cfe'
  name: AnimApes
  code: verified
  code_url: https://etherscan.io/address/0xb9252199a4c33399f5dcdca04d972b8c727b1cfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf0aac36a4852c33c1262f7343b9974c8537a1a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb9252199a4c33399f5dcdca04d972b8c727b1cfe'
  file: AnimApes.sol
  line: 1868
  has: require(_verify(v) == signer, "The vaucher is not valid");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb9252199a4c33399f5dcdca04d972b8c727b1cfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb9252199a4c33399f5dcdca04d972b8c727b1cfe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb9252199a4c33399f5dcdca04d972b8c727b1cfe'
  file: AnimApes.sol
  line: 2093
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xb9252199a4c33399f5dcdca04d972b8c727b1cfe'
  file: 'AnimApes.sol'
  line: 1839
  has: 'require(!paused, "The contract is paused!");'
  says: mint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xb9252199a4c33399f5dcdca04d972b8c727b1cfe'
  fn: 'paused()(bool)'
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb9252199a4c33399f5dcdca04d972b8c727b1cfe'
  file: 'AnimApes.sol'
  lines:
  - 2122
  - 2123
  has: 'function setPaused(bool _state) public onlyOwner {'
  says: The owner can unpause it with setPaused
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xb9252199a4c33399f5dcdca04d972b8c727b1cfe'
  fn: 'owner()(address)'
  is: '0xaf0aac36a4852c33c1262f7343b9974c8537a1a9'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!paused, \"The contract is paused!\");') that fails at the block ( fn: 'paused()(bool)'  is: true ); the owner, an account without code, can reopen it ('function setPaused(bool _state) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "c3c149889fc737bba9d34c5ed199c1bcf125d86c48df1e644e8287a36b3a60ff"
related: []
---

## What happens

AnimApes checks the signer's ECDSA signature for voucher mints, but the contract is paused. The owner can unpause it; then a signer that takes real code breaks voucher mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xb9252199a4c33399f5dcdca04d972b8c727b1cfe#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPaused](https://etherscan.io/address/0xb9252199a4c33399f5dcdca04d972b8c727b1cfe#code) change the signer and unpause the contract, which is paused; only the owner can call them.

## Reviewer notes

### Mechanism

mint (AnimApes.sol, line 1838) recovers a signer on line 1868 and tests it on line 1868 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (AnimApes.sol, line 2093) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so mint, the signed entry, reverts at line 1839. The owner, an account without code that has sent transactions, can unpause it with setPaused (line 2122); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
