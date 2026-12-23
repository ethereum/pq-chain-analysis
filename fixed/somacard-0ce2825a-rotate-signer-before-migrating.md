---
id: somacard-0ce2825a-rotate-signer-before-migrating
format: 2
title: 'SomaCard: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b'
  name: SomaCard
  code: verified
  code_url: https://etherscan.io/address/0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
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
  source: '0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b'
  file: src/SomaCard.sol
  line: 128
  has: address recovered = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b'
  file: src/SomaCard.sol
  line: 129
  has: if (recovered != signer) revert BadSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b'
  file: src/SomaCard.sol
  line: 94
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b'
  fn: signer()(address)
  is: '0xe425b747a1174acbd38440cfd9746e785d712803'
  says: The signer it keeps in storage is 0xe425b747a1174acbd38440cfd9746e785d712803 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe425b747a1174acbd38440cfd9746e785d712803'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (SomaCard.sol:128-129) accepts only an ECDSA signature from the stored signer, with no 1271 path; owner-only setSigner (line 94) rotates it; the signer has no code; 2 of 250 minted."
  claims: "400226622c4fef77033bfe6b79ac0588ac9e9185d16a0fdac7faaad9eb41af94"
related: []
---

## What happens

SomaCard accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x0ce2825a217e0d950a4c5af6a66b5961f3c4901b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe425…2803](https://etherscan.io/address/0xe425b747a1174acbd38440cfd9746e785d712803), an account without code.

## Reviewer notes

### Mechanism

claim (src/SomaCard.sol, line 119) recovers a signer on line 128 and tests it on line 129 against the signer it keeps in storage (signer() returns 0xe425b747a1174acbd38440cfd9746e785d712803). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/SomaCard.sol, line 94) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
