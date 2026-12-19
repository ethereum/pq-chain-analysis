---
id: depositor-fa3e72aa-rotate-signer-before-migrating
format: 2
title: 'Depositor: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa3e72aa3b694f93531618e05643af7f94c98a28'
  name: Depositor
  code: verified
  code_url: https://etherscan.io/address/0xfa3e72aa3b694f93531618e05643af7f94c98a28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73ae6e190f6287c9e6d0980b3bcfa7870f27e211'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateKeeper before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfa3e72aa3b694f93531618e05643af7f94c98a28'
  file: contracts/Depositor.sol
  line: 98
  has: address signer = ECDSA.recover(_hashTypedDataV4(depositDataHash), data.signature);
  says: deposit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfa3e72aa3b694f93531618e05643af7f94c98a28'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa3e72aa3b694f93531618e05643af7f94c98a28'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfa3e72aa3b694f93531618e05643af7f94c98a28'
  file: contracts/Depositor.sol
  line: 99
  has: require(signer == keeper, DataSignerNotKeeper(signer, keeper));
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfa3e72aa3b694f93531618e05643af7f94c98a28'
  file: contracts/Depositor.sol
  line: 135
  has: function updateKeeper
  says: updateKeeper changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfa3e72aa3b694f93531618e05643af7f94c98a28'
  fn: keeper()(address)
  is: '0xccc3b702d6257123077f01a0a69d7265f89e7244'
  says: The signer it keeps in storage is 0xccc3b702d6257123077f01a0a69d7265f89e7244 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xccc3b702d6257123077f01a0a69d7265f89e7244'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: deposit (Depositor.sol:98-99) recovers via ECDSA and requires the stored keeper, with no 1271 path; onlyOwner updateKeeper (line 135) rotates it; the keeper has no code and the owner is a live EOA."
  claims: "b1f3a9d564c50622e9090008cdf46ccd075b5745b6b0b76d43d9b34ab81e97fd"
related: []
---

## What happens

Depositor accepts a call to deposit only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateKeeper changes the signer.

## Evidence

- [deposit](https://etherscan.io/address/0xfa3e72aa3b694f93531618e05643af7f94c98a28#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateKeeper](https://etherscan.io/address/0xfa3e72aa3b694f93531618e05643af7f94c98a28#code) changes the signer (through _updateKeeper); only the owner can call it.
- The signer at the block is [0xccc3…7244](https://etherscan.io/address/0xccc3b702d6257123077f01a0a69d7265f89e7244), an account without code.

## Reviewer notes

### Mechanism

deposit (contracts/Depositor.sol, line 87) recovers a signer on line 98 and tests it on line 99 against the signer it keeps in storage (keeper() returns 0xccc3b702d6257123077f01a0a69d7265f89e7244). Neither isValidSignature selector is in the code, so that account is never asked. _updateKeeper (contracts/Depositor.sol, line 153) writes it, called by updateKeeper. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
