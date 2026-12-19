---
id: rewardbox-b23cff94-rotate-signer-before-migrating
format: 2
title: 'RewardBox: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb23cff9438b2397f994002b8430ec5e274dfc731'
  name: RewardBox
  code: verified
  code_url: https://etherscan.io/address/0xb23cff9438b2397f994002b8430ec5e274dfc731#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5d77d9841612b499f012b683e1447a10c9b72919'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb23cff9438b2397f994002b8430ec5e274dfc731'
  file: contracts/RewardBox.sol
  line: 44
  has: address signatory = ecrecover(digest, v, r, s);
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb23cff9438b2397f994002b8430ec5e274dfc731'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb23cff9438b2397f994002b8430ec5e274dfc731'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb23cff9438b2397f994002b8430ec5e274dfc731'
  file: contracts/RewardBox.sol
  line: 45
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb23cff9438b2397f994002b8430ec5e274dfc731'
  file: contracts/RewardBox.sol
  line: 31
  has: function changeAdmin
  says: changeAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb23cff9438b2397f994002b8430ec5e274dfc731'
  fn: admin()(address)
  is: '0x719dec089084c98d505695a2cdc82238024d0bad'
  says: The signer it keeps in storage is 0x719dec089084c98d505695a2cdc82238024d0bad at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x719dec089084c98d505695a2cdc82238024d0bad'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw checks ecrecover against stored admin (RewardBox.sol:44-45), no 1271 path; changeAdmin (line 31) is onlyOwner; admin 0x719d\u20260bad has no code"
  claims: "179b68666d361d3e5727da30f20bf4c2c7c3220b8c48d44e04dd6e67b21e9485"
related: []
---

## What happens

RewardBox accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeAdmin changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0xb23cff9438b2397f994002b8430ec5e274dfc731#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeAdmin](https://etherscan.io/address/0xb23cff9438b2397f994002b8430ec5e274dfc731#code) changes the signer; only the owner can call it.
- The signer at the block is [0x719d…0bad](https://etherscan.io/address/0x719dec089084c98d505695a2cdc82238024d0bad), an account without code.

## Reviewer notes

### Mechanism

withdraw (contracts/RewardBox.sol, line 35) recovers a signer on line 44 and tests it on line 45 against the signer it keeps in storage (admin() returns 0x719dec089084c98d505695a2cdc82238024d0bad). Neither isValidSignature selector is in the code, so that account is never asked. changeAdmin (contracts/RewardBox.sol, line 31) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
