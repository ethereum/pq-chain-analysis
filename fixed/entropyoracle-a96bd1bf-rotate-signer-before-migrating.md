---
id: entropyoracle-a96bd1bf-rotate-signer-before-migrating
format: 2
title: 'EntropyOracle: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa96bd1bfa263999aae099026bb832955d1f63763'
  name: EntropyOracle
  code: verified
  code_url: https://etherscan.io/address/0xa96bd1bfa263999aae099026bb832955d1f63763#code
  copies: 1
  upgradeable: 'no'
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
  source: '0xa96bd1bfa263999aae099026bb832955d1f63763'
  file: lib/entropy-oracle/EntropyOracle.sol
  line: 98
  has: if (ECDSA.recover(blockDigest(blockNumber), entropy.signature) != signer) {
  says: provideEntropy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa96bd1bfa263999aae099026bb832955d1f63763'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa96bd1bfa263999aae099026bb832955d1f63763'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa96bd1bfa263999aae099026bb832955d1f63763'
  file: lib/entropy-oracle/EntropyOracle.sol
  line: 134
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa96bd1bfa263999aae099026bb832955d1f63763'
  fn: signer()(address)
  is: '0x6da00b939a5068699d684456247b5fa3f33541d9'
  says: The signer it keeps in storage is 0x6da00b939a5068699d684456247b5fa3f33541d9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6da00b939a5068699d684456247b5fa3f33541d9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 98 compares ECDSA.recover with the stored signer (codeless 0x6da0\u202641d9) and has no 1271 path; setSigner is reachable because admin 0x70c7\u20262650 can grant DEFAULT_STEERING_ROLE."
  claims: "4b4a73a8ca111e186efbbe75969a946c4207a61aa8f6d3c4fa5a0ac3398d8439"
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run clean at block 26438999: recover vs stored signer (lib/entropy-oracle/EntropyOracle.sol:98), no 1271 selector, setSigner (:134) rotates, signer 0x6da0\u202641d9 codeless."
  claims: "7c3b716be63b8795a69e860e2f91c39626c9dc98b1ce600d6867dfc282d869cf"
related: []
---

## What happens

EntropyOracle accepts a call to provideEntropy only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [provideEntropy](https://etherscan.io/address/0xa96bd1bfa263999aae099026bb832955d1f63763#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xa96bd1bfa263999aae099026bb832955d1f63763#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x6da0…41d9](https://etherscan.io/address/0x6da00b939a5068699d684456247b5fa3f33541d9), an account without code.

## Reviewer notes

### Mechanism

provideEntropy (lib/entropy-oracle/EntropyOracle.sol, line 93) recovers a signer on line 98 and tests it on line 98 against the signer it keeps in storage (signer() returns 0x6da00b939a5068699d684456247b5fa3f33541d9). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (lib/entropy-oracle/EntropyOracle.sol, line 134) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
