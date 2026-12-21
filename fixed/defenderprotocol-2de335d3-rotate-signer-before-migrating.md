---
id: defenderprotocol-2de335d3-rotate-signer-before-migrating
format: 2
title: 'DefenderProtocol: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2de335d322e3e7d9504bda4903915313467ea985'
  name: DefenderProtocol
  code: verified
  code_url: https://etherscan.io/address/0x2de335d322e3e7d9504bda4903915313467ea985#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41a52c0b85a5dc8ad284171246ecb8efd1345cdf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerWaller before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2de335d322e3e7d9504bda4903915313467ea985'
  file: DefenderProtocol.sol
  line: 1031
  has: return messageHash.recover(signature) == signerWallet;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2de335d322e3e7d9504bda4903915313467ea985'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2de335d322e3e7d9504bda4903915313467ea985'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2de335d322e3e7d9504bda4903915313467ea985'
  file: DefenderProtocol.sol
  line: 1505
  has: function updateSignerWaller
  says: updateSignerWaller changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2de335d322e3e7d9504bda4903915313467ea985'
  fn: signerWallet()(address)
  is: '0x41a52c0b85a5dc8ad284171246ecb8efd1345cdf'
  says: The signer it keeps in storage is 0x41a52c0b85a5dc8ad284171246ecb8efd1345cdf at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x41a52c0b85a5dc8ad284171246ecb8efd1345cdf'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 1031 compares the ECDSA-recovered address only with stored signerWallet (0x41a5, no code), no 1271 selector is in the code, and updateSignerWaller (line 1505) rotates the signer."
  claims: "184110784d31af990b474c18a2cb986f9be913b2438c429246815cc2801cf73c"
related: []
---

## What happens

DefenderProtocol checks an ECDSA signature in _verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSignerWaller changes the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x2de335d322e3e7d9504bda4903915313467ea985#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerWaller](https://etherscan.io/address/0x2de335d322e3e7d9504bda4903915313467ea985#code) changes the signer.
- The signer at the block is [0x41a5…5cdf](https://etherscan.io/address/0x41a52c0b85a5dc8ad284171246ecb8efd1345cdf), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (DefenderProtocol.sol, line 1007) recovers a signer on line 1031 and tests it on line 1031 against the signer it keeps in storage (signerWallet() returns 0x41a52c0b85a5dc8ad284171246ecb8efd1345cdf). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerWaller (DefenderProtocol.sol, line 1505) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
