---
id: bkfees-e4da6f98-rotate-signer-before-migrating
format: 2
title: 'BKFees: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d'
  name: BKFees
  code: verified
  code_url: https://etherscan.io/address/0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d#code
  copies: 2
  family: b8d82b5dab69628608f941fe72c37135
  upgradeable: 'no'
  admin: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d'
  file: contracts/BKFees.sol
  line: 105
  has: address signer_ = finalMsgHash.recover(_signature);
  says: checkIsSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d'
  file: contracts/BKFees.sol
  line: 107
  has: if(signer_ != signer){
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d'
  file: contracts/BKFees.sol
  line: 79
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d'
  fn: getSigner()(address)
  is: '0x355b6aa0e431d7de9229e312ee9c42b0741eebeb'
  says: The signer it keeps in storage is 0x355b6aa0e431d7de9229e312ee9c42b0741eebeb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x355b6aa0e431d7de9229e312ee9c42b0741eebeb'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkIsSigner recovers via ECDSA (BKFees.sol:105) against stored signer (107), no 1271 selectors; owner-only setSigner (79) rotates it; signer 0x355b\u2026ebeb is codeless, contract unpaused."
  claims: "06b0239773ff1ece68bb277010d0a1ca27c22e98d762d4581e95a4eed6dbd017"
related: []
---

## What happens

BKFees accepts a call to checkIsSigner only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [checkIsSigner](https://etherscan.io/address/0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xe4da6f981a78b8b9edefe4d7a955c04ba7e67d8d#code) changes the signer; only the owner can call it.
- The signer at the block is [0x355b…ebeb](https://etherscan.io/address/0x355b6aa0e431d7de9229e312ee9c42b0741eebeb), an account without code.

## Reviewer notes

### Mechanism

checkIsSigner (contracts/BKFees.sol, line 93) recovers a signer on line 105 and tests it on line 107 against the signer it keeps in storage (getSigner() returns 0x355b6aa0e431d7de9229e312ee9c42b0741eebeb). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/BKFees.sol, line 79) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
