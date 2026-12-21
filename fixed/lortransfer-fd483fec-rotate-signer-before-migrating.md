---
id: lortransfer-fd483fec-rotate-signer-before-migrating
format: 2
title: 'LORTransfer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd483fec6113ebd2a8cd4a83255c6e14c1843089'
  name: LORTransfer
  code: verified
  code_url: https://etherscan.io/address/0xfd483fec6113ebd2a8cd4a83255c6e14c1843089#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWithdrawSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfd483fec6113ebd2a8cd4a83255c6e14c1843089'
  file: LORTransfer.sol
  line: 729
  has: require(message.recover(sig) == withdrawSigner, "request not signed by den");
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfd483fec6113ebd2a8cd4a83255c6e14c1843089'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfd483fec6113ebd2a8cd4a83255c6e14c1843089'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfd483fec6113ebd2a8cd4a83255c6e14c1843089'
  file: LORTransfer.sol
  line: 738
  has: function setWithdrawSigner
  says: setWithdrawSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfd483fec6113ebd2a8cd4a83255c6e14c1843089'
  fn: withdrawSigner()(address)
  is: '0xe346699cf27e7fd6d9faca1f878319a39bd40940'
  says: The signer it keeps in storage is 0xe346699cf27e7fd6d9faca1f878319a39bd40940 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe346699cf27e7fd6d9faca1f878319a39bd40940'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw checks only the stored withdrawSigner (line 729) with no ERC-1271 path; setWithdrawSigner (line 738) replaces it; at the block the signer has no code and the contract is not paused."
  claims: "02da2d61c918ee96f0c954a2f19c82209debf36b6589e49813fa6793930f5fd8"
related: []
---

## What happens

LORTransfer accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setWithdrawSigner changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0xfd483fec6113ebd2a8cd4a83255c6e14c1843089#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWithdrawSigner](https://etherscan.io/address/0xfd483fec6113ebd2a8cd4a83255c6e14c1843089#code) changes the signer.
- The signer at the block is [0xe346…0940](https://etherscan.io/address/0xe346699cf27e7fd6d9faca1f878319a39bd40940), an account without code.

## Reviewer notes

### Mechanism

withdraw (LORTransfer.sol, line 715) recovers a signer on line 729 and tests it on line 729 against the signer it keeps in storage (withdrawSigner() returns 0xe346699cf27e7fd6d9faca1f878319a39bd40940). Neither isValidSignature selector is in the code, so that account is never asked. setWithdrawSigner (LORTransfer.sol, line 738) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
