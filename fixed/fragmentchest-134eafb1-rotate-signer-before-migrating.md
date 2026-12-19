---
id: fragmentchest-134eafb1-rotate-signer-before-migrating
format: 2
title: 'FragmentChest: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x134eafb1b7db979a9090952d04fbf4745f4ffc05'
  name: FragmentChest
  code: verified
  code_url: https://etherscan.io/address/0x134eafb1b7db979a9090952d04fbf4745f4ffc05#code
  copies: 1
  upgradeable: 'no'
  admin: '0x757a61ab933ab5a6e09ef5904c561fe204c49e08'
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
  source: '0x134eafb1b7db979a9090952d04fbf4745f4ffc05'
  file: contracts/fragment-chest.sol
  line: 56
  has: address signer = ECDSA.recover(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x134eafb1b7db979a9090952d04fbf4745f4ffc05'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x134eafb1b7db979a9090952d04fbf4745f4ffc05'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x134eafb1b7db979a9090952d04fbf4745f4ffc05'
  file: contracts/fragment-chest.sol
  line: 61
  has: require(signer == factorySigner, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x134eafb1b7db979a9090952d04fbf4745f4ffc05'
  file: contracts/fragment-chest.sol
  line: 26
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x134eafb1b7db979a9090952d04fbf4745f4ffc05'
  fn: factorySigner()(address)
  is: '0x98979e4e2ff833c99299020021d1939479a69135'
  says: The signer it keeps in storage is 0x98979e4e2ff833c99299020021d1939479a69135 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x98979e4e2ff833c99299020021d1939479a69135'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint compares ECDSA.recover with factorySigner (lines 56, 61); onlyOwner setSigner (line 26) can replace it; owner is a live EOA; the signer 0x9897\u20269135 has no code; no 1271 path."
  claims: "fc693406543e67a53e56ef007040c9f68293e29ce4c1551ec18bfb26e426a6bd"
related: []
---

## What happens

FragmentChest accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0x134eafb1b7db979a9090952d04fbf4745f4ffc05#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x134eafb1b7db979a9090952d04fbf4745f4ffc05#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9897…9135](https://etherscan.io/address/0x98979e4e2ff833c99299020021d1939479a69135), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/fragment-chest.sol, line 43) recovers a signer on line 56 and tests it on line 61 against the signer it keeps in storage (factorySigner() returns 0x98979e4e2ff833c99299020021d1939479a69135). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/fragment-chest.sol, line 26) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
