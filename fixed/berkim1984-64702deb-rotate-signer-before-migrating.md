---
id: berkim1984-64702deb-rotate-signer-before-migrating
format: 2
title: 'Berkim1984: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64702debc7e5718640fc5a3fc599a92919c0baa3'
  name: Berkim1984
  code: verified
  code_url: https://etherscan.io/address/0x64702debc7e5718640fc5a3fc599a92919c0baa3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x54717ca274a94de03ac35bd0c1966ca9250d6c26'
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
  source: '0x64702debc7e5718640fc5a3fc599a92919c0baa3'
  file: Berkim1984.sol
  line: 2748
  has: return _signer == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x64702debc7e5718640fc5a3fc599a92919c0baa3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x64702debc7e5718640fc5a3fc599a92919c0baa3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x64702debc7e5718640fc5a3fc599a92919c0baa3'
  file: Berkim1984.sol
  line: 2788
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint checks only the stored _signer via ECDSA (line 2748), no 1271 selector; the live EOA owner (nonce 34, no code) can replace it via setSigner (line 2788)."
  claims: "c7efa22a9988b71a37680ad9e2524cf62a155d8afb1b0271420c271f9b1eba47"
related: []
---

## What happens

Berkim1984 checks an ECDSA signature in matchAddresSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x64702debc7e5718640fc5a3fc599a92919c0baa3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x64702debc7e5718640fc5a3fc599a92919c0baa3#code) changes the signer.

## Reviewer notes

### Mechanism

matchAddresSigner (Berkim1984.sol, line 2746) recovers a signer on line 2748 and tests it on line 2748 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Berkim1984.sol, line 2788) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
