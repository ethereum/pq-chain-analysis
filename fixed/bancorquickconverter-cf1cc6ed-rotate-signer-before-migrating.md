---
id: bancorquickconverter-cf1cc6ed-rotate-signer-before-migrating
format: 2
title: 'BancorQuickConverter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf1cc6ed5b653def7417e3fa93992c3ffe49139b'
  name: BancorQuickConverter
  code: verified
  code_url: https://etherscan.io/address/0xcf1cc6ed5b653def7417e3fa93992c3ffe49139b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x009bb5e9fcf28e5e601b7d0e9e821da6365d0a9c'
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
  source: '0xcf1cc6ed5b653def7417e3fa93992c3ffe49139b'
  file: BancorQuickConverter.sol
  line: 334
  has: bool verified = ecrecover(prefixedHash, _v, _r, _s) == signerAddress;
  says: verifyTrustedSender recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcf1cc6ed5b653def7417e3fa93992c3ffe49139b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcf1cc6ed5b653def7417e3fa93992c3ffe49139b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcf1cc6ed5b653def7417e3fa93992c3ffe49139b'
  file: BancorQuickConverter.sol
  line: 289
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcf1cc6ed5b653def7417e3fa93992c3ffe49139b'
  fn: signerAddress()(address)
  is: '0x4dca0e96e1c2972b05415197d078e6833feb0da2'
  says: The signer it keeps in storage is 0x4dca0e96e1c2972b05415197d078e6833feb0da2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4dca0e96e1c2972b05415197d078e6833feb0da2'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyTrustedSender (line 334) accepts only ecrecover == signerAddress with no 1271 path; owner-only setSignerAddress (line 289) rotates it; signer 0x4dca\u2026 has no code."
  claims: "eec2a9bd28c504dfa16eeb2980a33e49bf660f36ad8ae708d4efab1756b44125"
related: []
---

## What happens

BancorQuickConverter checks an ECDSA signature in verifyTrustedSender and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [verifyTrustedSender](https://etherscan.io/address/0xcf1cc6ed5b653def7417e3fa93992c3ffe49139b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xcf1cc6ed5b653def7417e3fa93992c3ffe49139b#code) changes the signer.
- The signer at the block is [0x4dca…0da2](https://etherscan.io/address/0x4dca0e96e1c2972b05415197d078e6833feb0da2), an account without code.

## Reviewer notes

### Mechanism

verifyTrustedSender (BancorQuickConverter.sol, line 322) recovers a signer on line 334 and tests it on line 334 against the signer it keeps in storage (signerAddress() returns 0x4dca0e96e1c2972b05415197d078e6833feb0da2). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (BancorQuickConverter.sol, line 289) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
