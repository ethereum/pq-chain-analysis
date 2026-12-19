---
id: mementoquizrewards-0ebe8d12-rotate-signer-before-migrating
format: 2
title: 'MementoQuizRewards: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1'
  name: MementoQuizRewards
  code: verified
  code_url: https://etherscan.io/address/0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa184aec32e7ebc4efa9f926a216619ed9204d150'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setBackendSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1'
  file: contracts/MementoQuizRewards.sol
  line: 100
  has: address signer = ethSignedHash.recover(signature);
  says: claimReward recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1'
  file: contracts/MementoQuizRewards.sol
  line: 102
  has: require(signer == backendSigner, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1'
  file: contracts/MementoQuizRewards.sol
  line: 116
  has: function setBackendSigner
  says: setBackendSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1'
  fn: backendSigner()(address)
  is: '0xa184aec32e7ebc4efa9f926a216619ed9204d150'
  says: The signer it keeps in storage is 0xa184aec32e7ebc4efa9f926a216619ed9204d150 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa184aec32e7ebc4efa9f926a216619ed9204d150'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimReward recovers with ECDSA at line 100 and checks it against backendSigner at line 102, with no 1271 path. The owner-only setBackendSigner changes the signer, and the signer 0xa184\u2026d150 has no code."
  claims: "4dbe29fc8ec14f2b2be6cb019bfdd1d1028e6ec371328bd4553544427b326457"
related: []
---

## What happens

MementoQuizRewards accepts a call to claimReward only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBackendSigner changes the signer.

## Evidence

- [claimReward](https://etherscan.io/address/0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBackendSigner](https://etherscan.io/address/0x0ebe8d12b9c1d52101fa6b56ca1868e3cf15e5b1#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa184…d150](https://etherscan.io/address/0xa184aec32e7ebc4efa9f926a216619ed9204d150), an account without code.

## Reviewer notes

### Mechanism

claimReward (contracts/MementoQuizRewards.sol, line 71) recovers a signer on line 100 and tests it on line 102 against the signer it keeps in storage (backendSigner() returns 0xa184aec32e7ebc4efa9f926a216619ed9204d150). Neither isValidSignature selector is in the code, so that account is never asked. setBackendSigner (contracts/MementoQuizRewards.sol, line 116) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
