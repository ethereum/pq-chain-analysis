---
id: socialmediarouter-b2a60b1b-rotate-signer-before-migrating
format: 2
title: 'SocialMediaRouter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2a60b1b537acc9c0f28ecb20e892188931de238'
  name: SocialMediaRouter
  code: verified
  code_url: https://etherscan.io/address/0xb2a60b1b537acc9c0f28ecb20e892188931de238#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f6446d8aa03117dc7f0049a3466ea5f0ff6d6eb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setBondSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb2a60b1b537acc9c0f28ecb20e892188931de238'
  file: contracts/SocialMediaRouter.sol
  line: 43
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: addAccount recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb2a60b1b537acc9c0f28ecb20e892188931de238'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb2a60b1b537acc9c0f28ecb20e892188931de238'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb2a60b1b537acc9c0f28ecb20e892188931de238'
  file: contracts/SocialMediaRouter.sol
  line: 45
  has: receivedAddress != address(0) && receivedAddress == bondSigner,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb2a60b1b537acc9c0f28ecb20e892188931de238'
  file: contracts/SocialMediaRouter.sol
  line: 52
  has: function setBondSigner
  says: setBondSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb2a60b1b537acc9c0f28ecb20e892188931de238'
  fn: bondSigner()(address)
  is: '0xb9d623b7c431e792cc8cbd42374ca2910880505c'
  says: The signer it keeps in storage is 0xb9d623b7c431e792cc8cbd42374ca2910880505c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb9d623b7c431e792cc8cbd42374ca2910880505c'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: addAccount compares ECDSA.recover with the stored bondSigner (SocialMediaRouter.sol:43-45), setBondSigner is onlyOwner (line 52), and the signer 0xb9d6\u2026505c has no code."
  claims: "a1995b17915d7b71ffb2c667b5a7f32bb8e75e5d5fa2841fae928d2a62842f67"
related: []
---

## What happens

SocialMediaRouter accepts a call to addAccount only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setBondSigner changes the signer.

## Evidence

- [addAccount](https://etherscan.io/address/0xb2a60b1b537acc9c0f28ecb20e892188931de238#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setBondSigner](https://etherscan.io/address/0xb2a60b1b537acc9c0f28ecb20e892188931de238#code) changes the signer; only the owner can call it.
- The signer at the block is [0xb9d6…505c](https://etherscan.io/address/0xb9d623b7c431e792cc8cbd42374ca2910880505c), an account without code.

## Reviewer notes

### Mechanism

addAccount (contracts/SocialMediaRouter.sol, line 32) recovers a signer on line 43 and tests it on line 45 against the signer it keeps in storage (bondSigner() returns 0xb9d623b7c431e792cc8cbd42374ca2910880505c). Neither isValidSignature selector is in the code, so that account is never asked. setBondSigner (contracts/SocialMediaRouter.sol, line 52) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
