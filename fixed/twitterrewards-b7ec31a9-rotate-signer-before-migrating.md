---
id: twitterrewards-b7ec31a9-rotate-signer-before-migrating
format: 2
title: 'TwitterRewards: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3'
  name: TwitterRewards
  code: verified
  code_url: https://etherscan.io/address/0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3aeb8d5399b344aa66cf80dde58130a79789d74e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setBackend before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3'
  file: contracts/TwitterRewards.sol
  line: 44
  has: address signer = ECDSA.recover(prefixedHash, signature);
  says: claimReward recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3'
  file: contracts/TwitterRewards.sol
  line: 46
  has: require(signer == backend, "Invalid signature.");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3'
  file: contracts/TwitterRewards.sol
  line: 30
  has: function setBackend
  says: setBackend changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3'
  fn: backend()(address)
  is: '0xdd5c4d98ea6499591cd9ec319c51c967681ccb74'
  says: The signer it keeps in storage is 0xdd5c4d98ea6499591cd9ec319c51c967681ccb74 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xdd5c4d98ea6499591cd9ec319c51c967681ccb74'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimReward recovers with ECDSA at line 44 and requires the stored backend at line 46, with no 1271 path. setBackend (line 30) is onlyOwner. The backend 0xdd5c\u2026cb74 has no code."
  claims: "1aea9dff96863281ae1bc89f44729b5c60068cbc06059ce23544c27cccd60958"
related: []
---

## What happens

TwitterRewards accepts a call to claimReward only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBackend changes the signer.

## Evidence

- [claimReward](https://etherscan.io/address/0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBackend](https://etherscan.io/address/0xb7ec31a96f6b04c9fef02289eaf9c242a08cecd3#code) changes the signer; only the owner can call it.
- The signer at the block is [0xdd5c…cb74](https://etherscan.io/address/0xdd5c4d98ea6499591cd9ec319c51c967681ccb74), an account without code.

## Reviewer notes

### Mechanism

claimReward (contracts/TwitterRewards.sol, line 34) recovers a signer on line 44 and tests it on line 46 against the signer it keeps in storage (backend() returns 0xdd5c4d98ea6499591cd9ec319c51c967681ccb74). Neither isValidSignature selector is in the code, so that account is never asked. setBackend (contracts/TwitterRewards.sol, line 30) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
