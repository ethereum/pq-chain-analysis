---
id: omni-90f0c8bb-rotate-signer-before-migrating
format: 2
title: 'Omni: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90f0c8bbc6dc7532957517279ba8d02b52a2e4cd'
  name: Omni
  code: verified
  code_url: https://etherscan.io/address/0x90f0c8bbc6dc7532957517279ba8d02b52a2e4cd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x511895eaa1605d6367e49672d34bdb3e4b180d9e'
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
  source: '0x90f0c8bbc6dc7532957517279ba8d02b52a2e4cd'
  file: Omni.sol
  line: 562
  has: require(signer == verifySignature(_user,_amount ,_expiry,sig), "Invalid Signer");
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x90f0c8bbc6dc7532957517279ba8d02b52a2e4cd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x90f0c8bbc6dc7532957517279ba8d02b52a2e4cd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x90f0c8bbc6dc7532957517279ba8d02b52a2e4cd'
  file: Omni.sol
  line: 523
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x90f0c8bbc6dc7532957517279ba8d02b52a2e4cd'
  fn: signer()(address)
  is: '0x23c7b4d3b8ea23530b5f35d85b6afeb0dfe58501'
  says: The signer it keeps in storage is 0x23c7b4d3b8ea23530b5f35d85b6afeb0dfe58501 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x23c7b4d3b8ea23530b5f35d85b6afeb0dfe58501'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw (Omni.sol:562) accepts only an ECDSA signature from the stored signer 0x23c7\u20268501 (no code), with no ERC-1271 check; setSigner (line 523) is owner-only and the owner is live."
  claims: "75abb46e66bed8a2d1fa290fe1bca2d599eb5b19d07064689e554f2e4ed276c4"
related: []
---

## What happens

Omni accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0x90f0c8bbc6dc7532957517279ba8d02b52a2e4cd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x90f0c8bbc6dc7532957517279ba8d02b52a2e4cd#code) changes the signer (through _setSigner); only the owner can call it.
- The signer at the block is [0x23c7…8501](https://etherscan.io/address/0x23c7b4d3b8ea23530b5f35d85b6afeb0dfe58501), an account without code.

## Reviewer notes

### Mechanism

withdraw (Omni.sol, line 550) recovers a signer on line 562 and tests it on line 562 against the signer it keeps in storage (signer() returns 0x23c7b4d3b8ea23530b5f35d85b6afeb0dfe58501). Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (Omni.sol, line 527) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
