---
id: trade-ddae6ce9-rotate-signer-before-migrating
format: 2
title: 'Trade: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x364ecd7fbb15b62d667a68c216755fb3b6195633'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d'
  file: contracts/Trade.sol
  line: 501
  has: signer == getSigner(hash, sign),
  says: verifyOwnerSign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d'
  file: contracts/Trade.sol
  line: 237
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d'
  fn: signer()(address)
  is: '0xe25b1e128c143fecf49352b6df0e2b71ed08f122'
  says: The signer it keeps in storage is 0xe25b1e128c143fecf49352b6df0e2b71ed08f122 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe25b1e128c143fecf49352b6df0e2b71ed08f122'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyOwnerSign (Trade.sol:501) compares ecrecover with stored signer; changeSigner (237) needs SIGNER_ROLE, held by the codeless signer 0xe25b\u2026f122 (hasRole true), and no 1271 path exists."
  claims: "84bcec847f54f8101bee06eb4cd7f375b34a978e737b5a179380c9f7b1e3225f"
related: []
---

## What happens

Trade checks an ECDSA signature in verifyOwnerSign and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [verifyOwnerSign](https://etherscan.io/address/0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xe25b…f122](https://etherscan.io/address/0xe25b1e128c143fecf49352b6df0e2b71ed08f122), an account without code.

## Reviewer notes

### Mechanism

verifyOwnerSign (contracts/Trade.sol, line 491) recovers a signer on line 501 and tests it on line 501 against the signer it keeps in storage (signer() returns 0xe25b1e128c143fecf49352b6df0e2b71ed08f122). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/Trade.sol, line 237) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
