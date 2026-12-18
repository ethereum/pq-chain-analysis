---
id: rewarddistributor-09ae6076-rotate-signer-before-migrating
format: 2
title: 'RewardDistributor: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09ae6076dbf8d507a5e666f35217a9dbf36c704d'
  name: RewardDistributor
  code: verified
  code_url: https://etherscan.io/address/0x09ae6076dbf8d507a5e666f35217a9dbf36c704d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x09ae6076dbf8d507a5e666f35217a9dbf36c704d'
  file: contracts/RewardDistributor.sol
  line: 124
  has: return getSignerAddress(ethSignedMessageHash, signature) == signer;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x09ae6076dbf8d507a5e666f35217a9dbf36c704d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x09ae6076dbf8d507a5e666f35217a9dbf36c704d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x09ae6076dbf8d507a5e666f35217a9dbf36c704d'
  file: contracts/RewardDistributor.sol
  line: 54
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x09ae6076dbf8d507a5e666f35217a9dbf36c704d'
  fn: signer()(address)
  is: '0x15c7b6117e286aedcf75b0b8f3777c23a7a62f30'
  says: The signer it keeps in storage is 0x15c7b6117e286aedcf75b0b8f3777c23a7a62f30 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x15c7b6117e286aedcf75b0b8f3777c23a7a62f30'
  is: delegation
  target: '0xbd441a4f69f6210458ef5cb7e99a825e40a15170'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySignature (RewardDistributor.sol:124) compares an ECDSA recovery with stored signer, no 1271 selector; changeSigner (line 54) replaces it; signer 0x15c7\u20262f30 is a 7702 delegation."
  claims: "e6fde7745a79317b735f913bca1ed3a482898b58caeb7b2b1ecf3b030d35c598"
related: []
---

## What happens

RewardDistributor checks an ECDSA signature in _verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x09ae6076dbf8d507a5e666f35217a9dbf36c704d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x09ae6076dbf8d507a5e666f35217a9dbf36c704d#code) changes the signer.
- The signer at the block is [0x15c7…2f30](https://etherscan.io/address/0x15c7b6117e286aedcf75b0b8f3777c23a7a62f30), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

_verifySignature (contracts/RewardDistributor.sol, line 117) recovers a signer on line 124 and tests it on line 124 against the signer it keeps in storage (signer() returns 0x15c7b6117e286aedcf75b0b8f3777c23a7a62f30). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/RewardDistributor.sol, line 54) writes it. The signer's account holds an EIP-7702 delegation to 0xbd441a4f69f6210458ef5cb7e99a825e40a15170. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
