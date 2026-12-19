---
id: moushitrelayer-1c34d394-rotate-signer-before-migrating
format: 2
title: 'MoushitRelayer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c34d3942ab4109fd94ad97b3f1ecc4995dd176a'
  name: MoushitRelayer
  code: verified
  code_url: https://etherscan.io/address/0x1c34d3942ab4109fd94ad97b3f1ecc4995dd176a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfffc6b5b1998e10c11a57c608320e33c31b91963'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRelayerSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1c34d3942ab4109fd94ad97b3f1ecc4995dd176a'
  file: relayer.sol
  line: 53
  has: if (hash.recover(signature) != relayerSigner) revert InvalidSignature();
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c34d3942ab4109fd94ad97b3f1ecc4995dd176a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c34d3942ab4109fd94ad97b3f1ecc4995dd176a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1c34d3942ab4109fd94ad97b3f1ecc4995dd176a'
  file: relayer.sol
  line: 63
  has: function setRelayerSigner
  says: setRelayerSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1c34d3942ab4109fd94ad97b3f1ecc4995dd176a'
  fn: relayerSigner()(address)
  is: '0x1b0f8b67fb332c4b28fb2b3c85d9fafb90c372d4'
  says: The signer it keeps in storage is 0x1b0f8b67fb332c4b28fb2b3c85d9fafb90c372d4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1b0f8b67fb332c4b28fb2b3c85d9fafb90c372d4'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At relayer.sol:53, mint accepts only a signature that recovers to the stored relayerSigner. The owner can replace it through setRelayerSigner (line 63). The signer 0x1b0f\u202672d4 has no code, and the bytecode has no ERC-1271 selector."
  claims: "b9e63205bcf917cf88bebfdb41caf3c1881af8238c4b38268f10697f3e9af817"
related: []
---

## What happens

MoushitRelayer accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setRelayerSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x1c34d3942ab4109fd94ad97b3f1ecc4995dd176a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setRelayerSigner](https://etherscan.io/address/0x1c34d3942ab4109fd94ad97b3f1ecc4995dd176a#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1b0f…72d4](https://etherscan.io/address/0x1b0f8b67fb332c4b28fb2b3c85d9fafb90c372d4), an account without code.

## Reviewer notes

### Mechanism

mint (relayer.sol, line 41) recovers a signer on line 53 and tests it on line 53 against the signer it keeps in storage (relayerSigner() returns 0x1b0f8b67fb332c4b28fb2b3c85d9fafb90c372d4). Neither isValidSignature selector is in the code, so that account is never asked. setRelayerSigner (relayer.sol, line 63) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
