---
id: clonemachineupgrade-3eaebe77-rotate-signer-before-migrating
format: 2
title: 'CloneMachineUpgrade: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3eaebe771f1dff4eb805ac97c25d79ec1264a0cc'
  name: CloneMachineUpgrade
  code: verified
  code_url: https://etherscan.io/address/0x3eaebe771f1dff4eb805ac97c25d79ec1264a0cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2de690d74ad03944fbba44d037d888499ad6d77a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setup before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3eaebe771f1dff4eb805ac97c25d79ec1264a0cc'
  file: contracts/CloneMachineUpgrade.sol
  line: 164
  has: return signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3eaebe771f1dff4eb805ac97c25d79ec1264a0cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3eaebe771f1dff4eb805ac97c25d79ec1264a0cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3eaebe771f1dff4eb805ac97c25d79ec1264a0cc'
  file: contracts/CloneMachineUpgrade.sol
  line: 167
  has: function setup
  says: setup changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner (line 164) compares the ECDSA-recovered address only with the stored signerAddress, with no 1271 path; the live EOA owner can replace it via onlyOwner setup (line 174)."
  claims: "70dd186fe09c8ee672824b53b4e6101fecef039ab1d4b0760c1bf59b48e09bf5"
related: []
---

## What happens

CloneMachineUpgrade checks an ECDSA signature in matchAddresSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setup changes the signer.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x3eaebe771f1dff4eb805ac97c25d79ec1264a0cc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setup](https://etherscan.io/address/0x3eaebe771f1dff4eb805ac97c25d79ec1264a0cc#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/CloneMachineUpgrade.sol, line 160) recovers a signer on line 164 and tests it on line 164 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setup (contracts/CloneMachineUpgrade.sol, line 167) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
