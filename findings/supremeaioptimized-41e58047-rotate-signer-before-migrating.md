---
id: supremeaioptimized-41e58047-rotate-signer-before-migrating
format: 2
title: 'SupremeAIOptimized: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41e58047e10e039864e9064dfc782fd75d178c54'
  name: SupremeAIOptimized
  code: verified
  code_url: https://etherscan.io/address/0x41e58047e10e039864e9064dfc782fd75d178c54#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x41e58047e10e039864e9064dfc782fd75d178c54'
  file: contracts/SupremeAIOptimized.sol
  line: 68
  has: require(ethSignedMessageHash.recover(signature) == oracle, "Invalid signature");
  says: createPrediction recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x41e58047e10e039864e9064dfc782fd75d178c54'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x41e58047e10e039864e9064dfc782fd75d178c54'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x41e58047e10e039864e9064dfc782fd75d178c54'
  file: contracts/SupremeAIOptimized.sol
  line: 165
  has: function setOracle
  says: setOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x41e58047e10e039864e9064dfc782fd75d178c54'
  fn: oracle()(address)
  is: '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
  says: The signer it keeps in storage is 0x7e4836e7c9e9505e67b44daa72f610716b10b383 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7e4836e7c9e9505e67b44daa72f610716b10b383'
  is: delegation
  target: '0x7cf9541e433525c34df0d46996c41f0beb9e2c32'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: entry
  selector: '0x41e58047e10e039864e9064dfc782fd75d178c54'
  fn: createPrediction(address,uint256,uint256,bytes)
  says: the code has createPrediction, the function the signed path enters through
  for:
  - notes
- id: guard-1a
  call: '0x41e58047e10e039864e9064dfc782fd75d178c54'
  fn: paused()(bool)
  is: false
  says: 'guard: !paused() holds at the block'
  for:
  - notes
- id: guard-1
  source: '0x41e58047e10e039864e9064dfc782fd75d178c54'
  file: '@openzeppelin/contracts/security/Pausable.sol'
  line: 72
  has: 'require(!paused(), "Pausable: paused");'
  says: 'guard: !paused() holds at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms createPrediction requires the stored oracle's ECDSA signature and setOracle replaces it; pinned checks show delegation and an unpaused path, with no duplicate."
  claims: "9ea58a7426eb07d4fd609c963b35baf69ca55acf17c06cef536936f53f8b9e4b"
related: []
---

## What happens

SupremeAIOptimized accepts a call to createPrediction only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setOracle changes the signer.

## Evidence

- [createPrediction](https://etherscan.io/address/0x41e58047e10e039864e9064dfc782fd75d178c54#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracle](https://etherscan.io/address/0x41e58047e10e039864e9064dfc782fd75d178c54#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7e48…b383](https://etherscan.io/address/0x7e4836e7c9e9505e67b44daa72f610716b10b383), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

createPrediction (contracts/SupremeAIOptimized.sol, line 55) recovers a signer on line 68 and tests it on line 68 against the signer it keeps in storage (oracle() returns 0x7e4836e7c9e9505e67b44daa72f610716b10b383). Neither isValidSignature selector is in the code, so that account is never asked. setOracle (contracts/SupremeAIOptimized.sol, line 165) writes it. The signer's account holds an EIP-7702 delegation to 0x7cf9541e433525c34df0d46996c41f0beb9e2c32. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through createPrediction is open at the block: !paused() (@openzeppelin/contracts/security/Pausable.sol, line 72; paused() is False) hold. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
