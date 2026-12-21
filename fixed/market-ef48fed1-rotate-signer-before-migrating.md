---
id: market-ef48fed1-rotate-signer-before-migrating
format: 2
title: 'Market: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef48fed1c4ab8f90b827f6758df3cd405fb703e5'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0xef48fed1c4ab8f90b827f6758df3cd405fb703e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca2bc4be0723fae4d3673a08a20402bd1fff851f'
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
  source: '0xef48fed1c4ab8f90b827f6758df3cd405fb703e5'
  file: project:/contracts/Market.sol
  line: 90
  has: return txSigner == getSigner(signature, getHash(getDigest(t)));
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xef48fed1c4ab8f90b827f6758df3cd405fb703e5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xef48fed1c4ab8f90b827f6758df3cd405fb703e5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xef48fed1c4ab8f90b827f6758df3cd405fb703e5'
  file: project:/contracts/Market.sol
  line: 53
  has: function setup
  says: setup changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xef48fed1c4ab8f90b827f6758df3cd405fb703e5'
  fn: txSigner()(address)
  is: '0x0e00b2d6669dec3fcfddc54b3414c0c38721f400'
  says: The signer it keeps in storage is 0x0e00b2d6669dec3fcfddc54b3414c0c38721f400 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0e00b2d6669dec3fcfddc54b3414c0c38721f400'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Market.sol:90 compares ECDSA.recover with the stored txSigner and has no 1271 path. The owner-only setup (line 53) rewrites it, and txSigner 0x0e00\u2026f400 has no code."
  claims: "51bab9724d7d455649d8ae1a672562780b152ef357aef9982a75c4cbec5a5e84"
related: []
---

## What happens

Market checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setup changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0xef48fed1c4ab8f90b827f6758df3cd405fb703e5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setup](https://etherscan.io/address/0xef48fed1c4ab8f90b827f6758df3cd405fb703e5#code) changes the signer; only the owner can call it.
- The signer at the block is [0x0e00…f400](https://etherscan.io/address/0x0e00b2d6669dec3fcfddc54b3414c0c38721f400), an account without code.

## Reviewer notes

### Mechanism

verifySignature (project:/contracts/Market.sol, line 89) recovers a signer on line 90 and tests it on line 90 against the signer it keeps in storage (txSigner() returns 0x0e00b2d6669dec3fcfddc54b3414c0c38721f400). Neither isValidSignature selector is in the code, so that account is never asked. setup (project:/contracts/Market.sol, line 53) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
