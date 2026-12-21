---
id: shellzorb-64aa40d6-rotate-signer-before-migrating
format: 2
title: 'ShellzOrb: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64aa40d6865079379e41ca7cf9a001c5b962b94f'
  name: ShellzOrb
  code: verified
  code_url: https://etherscan.io/address/0x64aa40d6865079379e41ca7cf9a001c5b962b94f#code
  copies: 1
  admin: '0xf4617b57ad853f4bc2ce3f06c0d74958c240633c'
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
  source: '0x64aa40d6865079379e41ca7cf9a001c5b962b94f'
  file: contracts/ShellzOrb.sol
  line: 231
  has: if (ECDSAUpgradeable.recover(hash, signature) != signer) {
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x64aa40d6865079379e41ca7cf9a001c5b962b94f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x64aa40d6865079379e41ca7cf9a001c5b962b94f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x64aa40d6865079379e41ca7cf9a001c5b962b94f'
  file: contracts/ShellzOrb.sol
  line: 254
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x64aa40d6865079379e41ca7cf9a001c5b962b94f'
  fn: signer()(address)
  is: '0xde1736b2f811a1e43ef92f6a707b198b6c09faa8'
  says: The signer it keeps in storage is 0xde1736b2f811a1e43ef92f6a707b198b6c09faa8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xde1736b2f811a1e43ef92f6a707b198b6c09faa8'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (ShellzOrb.sol:231) checks ECDSA against stored signer, no 1271; owner-only setSigner (line 254) rotates it; signer 0xde17\u2026faa8 has no code; owner is a live EOA."
  claims: "fac6c21cde588aa354ed3b5867adc38e9519e5507efc0b4eddc729a05ec9458c"
related: []
---

## What happens

ShellzOrb accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x64aa40d6865079379e41ca7cf9a001c5b962b94f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x64aa40d6865079379e41ca7cf9a001c5b962b94f#code) changes the signer; only the owner can call it.
- The signer at the block is [0xde17…faa8](https://etherscan.io/address/0xde1736b2f811a1e43ef92f6a707b198b6c09faa8), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/ShellzOrb.sol, line 184) recovers a signer on line 231 and tests it on line 231 against the signer it keeps in storage (signer() returns 0xde1736b2f811a1e43ef92f6a707b198b6c09faa8). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/ShellzOrb.sol, line 254) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
