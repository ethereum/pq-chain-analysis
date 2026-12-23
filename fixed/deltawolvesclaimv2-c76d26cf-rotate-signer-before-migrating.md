---
id: deltawolvesclaimv2-c76d26cf-rotate-signer-before-migrating
format: 2
title: 'DeltaWolvesClaimV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc76d26cf026cba985835572da84b922b76058a5f'
  name: DeltaWolvesClaimV2
  code: verified
  code_url: https://etherscan.io/address/0xc76d26cf026cba985835572da84b922b76058a5f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1efe1ad5b596fc16a5b2201a79a743b5c0a3e3b5'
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
  source: '0xc76d26cf026cba985835572da84b922b76058a5f'
  file: contracts/DeltaWolvesClaimV2.sol
  line: 2106
  has: ECDSA.recover(digest, signature) == claimSigner,
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc76d26cf026cba985835572da84b922b76058a5f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc76d26cf026cba985835572da84b922b76058a5f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc76d26cf026cba985835572da84b922b76058a5f'
  file: contracts/DeltaWolvesClaimV2.sol
  line: 2117
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc76d26cf026cba985835572da84b922b76058a5f'
  fn: claimSigner()(address)
  is: '0x235b75f92dc9fad468557f80d730ee817935fd6f'
  says: The signer it keeps in storage is 0x235b75f92dc9fad468557f80d730ee817935fd6f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x235b75f92dc9fad468557f80d730ee817935fd6f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (line 2106) accepts only ECDSA.recover == claimSigner with no 1271 path; setSigner (2117) is onlyOwner, and the snapshot shows the signer 0x235b\u2026fd6f has no code and the owner is a live EOA."
  claims: "52cd1c95fbb7be73bc71d674969c13a82def6cf47a0abe8c9cb6df26fb4893c3"
related: []
---

## What happens

DeltaWolvesClaimV2 accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xc76d26cf026cba985835572da84b922b76058a5f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xc76d26cf026cba985835572da84b922b76058a5f#code) changes the signer; only the owner can call it.
- The signer at the block is [0x235b…fd6f](https://etherscan.io/address/0x235b75f92dc9fad468557f80d730ee817935fd6f), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/DeltaWolvesClaimV2.sol, line 2088) recovers a signer on line 2106 and tests it on line 2106 against the signer it keeps in storage (claimSigner() returns 0x235b75f92dc9fad468557f80d730ee817935fd6f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/DeltaWolvesClaimV2.sol, line 2117) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
