---
id: rewarddistributor-aa18c35d-rotate-signer-before-migrating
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
  address: '0xaa18c35d12297c3690b2c43f172c261992dfb895'
  name: RewardDistributor
  code: verified
  code_url: https://etherscan.io/address/0xaa18c35d12297c3690b2c43f172c261992dfb895#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63860f6440d013b4a2e32e2f383eb45aa8ffdf62'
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
  source: '0xaa18c35d12297c3690b2c43f172c261992dfb895'
  file: contracts/shitclaim.sol
  line: 28
  has: 'require(ECDSA.recover(message, signature) == signer, "ClaimableToken: Invalid signature");'
  says: claimTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xaa18c35d12297c3690b2c43f172c261992dfb895'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaa18c35d12297c3690b2c43f172c261992dfb895'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xaa18c35d12297c3690b2c43f172c261992dfb895'
  file: contracts/shitclaim.sol
  line: 39
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xaa18c35d12297c3690b2c43f172c261992dfb895'
  fn: signer()(address)
  is: '0x491e924238b81d438083eda90a5e0d0278505ce5'
  says: The signer it keeps in storage is 0x491e924238b81d438083eda90a5e0d0278505ce5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x491e924238b81d438083eda90a5e0d0278505ce5'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimTokens checks ECDSA.recover against stored signer (shitclaim.sol:28), no 1271 selector; owner-only setSigner (line 39), owner and signer 0x491e\u20265ce5 are codeless EOAs"
  claims: "430e7825d083c90c524b3765bc70762ae4c7bb84f9552c8eb52358596f9c5237"
related: []
---

## What happens

RewardDistributor accepts a call to claimTokens only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [claimTokens](https://etherscan.io/address/0xaa18c35d12297c3690b2c43f172c261992dfb895#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xaa18c35d12297c3690b2c43f172c261992dfb895#code) changes the signer; only the owner can call it.
- The signer at the block is [0x491e…5ce5](https://etherscan.io/address/0x491e924238b81d438083eda90a5e0d0278505ce5), an account without code.

## Reviewer notes

### Mechanism

claimTokens (contracts/shitclaim.sol, line 22) recovers a signer on line 28 and tests it on line 28 against the signer it keeps in storage (signer() returns 0x491e924238b81d438083eda90a5e0d0278505ce5). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/shitclaim.sol, line 39) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
