---
id: financialcalligraphydisc-286d46be-rotate-signer-before-migrating
format: 2
title: 'FinancialCalligraphyDisc: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x286d46be39dd415655710f4960df67879e0bd5dc'
  name: FinancialCalligraphyDisc
  code: verified
  code_url: https://etherscan.io/address/0x286d46be39dd415655710f4960df67879e0bd5dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfc11d7d08df23106ac728c4a54c2d49f34f2c000'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x286d46be39dd415655710f4960df67879e0bd5dc'
  file: contracts/FinancialCalligraphyDisc.sol
  line: 139
  has: if (messageHash.toEthSignedMessageHash().recover(signature) != trustedSigner) revert BadSignature();
  says: mintWithDice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x286d46be39dd415655710f4960df67879e0bd5dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x286d46be39dd415655710f4960df67879e0bd5dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x286d46be39dd415655710f4960df67879e0bd5dc'
  file: contracts/FinancialCalligraphyDisc.sol
  line: 160
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x286d46be39dd415655710f4960df67879e0bd5dc'
  fn: trustedSigner()(address)
  is: '0xfc11d7d08df23106ac728c4a54c2d49f34f2c000'
  says: The signer it keeps in storage is 0xfc11d7d08df23106ac728c4a54c2d49f34f2c000 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfc11d7d08df23106ac728c4a54c2d49f34f2c000'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 139 checks the ECDSA-recovered address against the stored trustedSigner, which is 0xfc11\u2026c000 (no code). Only the owner can call setTrustedSigner (line 160), and the code has no 1271 selector."
  claims: "7fd26c23677048812ec208354427f42bafe23ca9c96b190f6aae8a72a404393d"
related: []
---

## What happens

FinancialCalligraphyDisc accepts a call to mintWithDice only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [mintWithDice](https://etherscan.io/address/0x286d46be39dd415655710f4960df67879e0bd5dc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x286d46be39dd415655710f4960df67879e0bd5dc#code) changes the signer; only the owner can call it.
- The signer at the block is [0xfc11…c000](https://etherscan.io/address/0xfc11d7d08df23106ac728c4a54c2d49f34f2c000), an account without code.

## Reviewer notes

### Mechanism

mintWithDice (contracts/FinancialCalligraphyDisc.sol, line 129) recovers a signer on line 139 and tests it on line 139 against the signer it keeps in storage (trustedSigner() returns 0xfc11d7d08df23106ac728c4a54c2d49f34f2c000). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/FinancialCalligraphyDisc.sol, line 160) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
