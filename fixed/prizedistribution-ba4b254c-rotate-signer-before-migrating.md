---
id: prizedistribution-ba4b254c-rotate-signer-before-migrating
format: 2
title: 'PrizeDistribution: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba4b254c374c93898e85cf36d806055e0fdb8682'
  name: PrizeDistribution
  code: verified
  code_url: https://etherscan.io/address/0xba4b254c374c93898e85cf36d806055e0fdb8682#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2d2da12ffb23e1025d2490657e96289c37fc28b3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigningKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xba4b254c374c93898e85cf36d806055e0fdb8682'
  file: contracts/BaboonsPrizeDistribution.sol
  line: 86
  has: address recovered = ECDSA.recover(keccak256(abi.encodePacked(_prize, _rewardType, _backendNonce, _expirationTi
  says: askPrize recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xba4b254c374c93898e85cf36d806055e0fdb8682'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba4b254c374c93898e85cf36d806055e0fdb8682'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xba4b254c374c93898e85cf36d806055e0fdb8682'
  file: contracts/BaboonsPrizeDistribution.sol
  line: 87
  has: 'require(recovered == signingKey, "PrizeDistribution.askPrize: Verification Failed");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xba4b254c374c93898e85cf36d806055e0fdb8682'
  file: contracts/BaboonsPrizeDistribution.sol
  line: 163
  has: function setSigningKey
  says: setSigningKey changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xba4b254c374c93898e85cf36d806055e0fdb8682'
  fn: signingKey()(address)
  is: '0xe1798ff8128871679bf0de4e792ec66cf0d026d5'
  says: The signer it keeps in storage is 0xe1798ff8128871679bf0de4e792ec66cf0d026d5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe1798ff8128871679bf0de4e792ec66cf0d026d5'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: askPrize checks ECDSA.recover against the stored signingKey (lines 86-87), has no ERC-1271 path, the owner-only setSigningKey (line 163) replaces it, and the signer 0xe179\u202626d5 has no code."
  claims: "a689347866625461c5a501a3a18d131c1c61e2456f3e7367a4bb32c47366d10e"
related: []
---

## What happens

PrizeDistribution accepts a call to askPrize only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigningKey changes the signer.

## Evidence

- [askPrize](https://etherscan.io/address/0xba4b254c374c93898e85cf36d806055e0fdb8682#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigningKey](https://etherscan.io/address/0xba4b254c374c93898e85cf36d806055e0fdb8682#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe179…26d5](https://etherscan.io/address/0xe1798ff8128871679bf0de4e792ec66cf0d026d5), an account without code.

## Reviewer notes

### Mechanism

askPrize (contracts/BaboonsPrizeDistribution.sol, line 68) recovers a signer on line 86 and tests it on line 87 against the signer it keeps in storage (signingKey() returns 0xe1798ff8128871679bf0de4e792ec66cf0d026d5). Neither isValidSignature selector is in the code, so that account is never asked. setSigningKey (contracts/BaboonsPrizeDistribution.sol, line 163) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
