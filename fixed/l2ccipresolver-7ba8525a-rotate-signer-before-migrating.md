---
id: l2ccipresolver-7ba8525a-rotate-signer-before-migrating
format: 2
title: 'L2CCIPResolver: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ba8525ad325f37ef64e28746156082b21800505'
  name: L2CCIPResolver
  code: verified
  code_url: https://etherscan.io/address/0x7ba8525ad325f37ef64e28746156082b21800505#code
  copies: 1
  upgradeable: 'no'
  admin: '0x42138576848e839827585a3539305774d36b9602'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7ba8525ad325f37ef64e28746156082b21800505'
  file: contracts/ccipRead/L2CCIPResolver.sol
  line: 79
  has: address signer = messageHash.recover(sig);
  says: resolveWithProof recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7ba8525ad325f37ef64e28746156082b21800505'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7ba8525ad325f37ef64e28746156082b21800505'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7ba8525ad325f37ef64e28746156082b21800505'
  file: contracts/ccipRead/L2CCIPResolver.sol
  line: 80
  has: 'require(signer == trustedSigner, "L2CCIPResolver: Invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7ba8525ad325f37ef64e28746156082b21800505'
  file: contracts/ccipRead/L2CCIPResolver.sol
  line: 135
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7ba8525ad325f37ef64e28746156082b21800505'
  fn: trustedSigner()(address)
  is: '0x42138576848e839827585a3539305774d36b9602'
  says: The signer it keeps in storage is 0x42138576848e839827585a3539305774d36b9602 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x42138576848e839827585a3539305774d36b9602'
  is: delegation
  target: '0x74d5665f1fd1ffd7c02f3c130c5eeb6201287471'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: resolveWithProof (L2CCIPResolver.sol:79-80) checks ECDSA against the stored trustedSigner with no 1271 path; onlyOwner setTrustedSigner (:135) replaces it; the signer is a 7702-delegated account."
  claims: "0e1cae162eb0bad354865d107874d37f1715fdc12d498fffb620ef060e45467d"
related: []
---

## What happens

L2CCIPResolver checks an ECDSA signature in resolveWithProof and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x7ba8525ad325f37ef64e28746156082b21800505#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x7ba8525ad325f37ef64e28746156082b21800505#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4213…9602](https://etherscan.io/address/0x42138576848e839827585a3539305774d36b9602), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

resolveWithProof (contracts/ccipRead/L2CCIPResolver.sol, line 64) recovers a signer on line 79 and tests it on line 80 against the signer it keeps in storage (trustedSigner() returns 0x42138576848e839827585a3539305774d36b9602). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/ccipRead/L2CCIPResolver.sol, line 135) writes it. The signer's account holds an EIP-7702 delegation to 0x74d5665f1fd1ffd7c02f3c130c5eeb6201287471. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
