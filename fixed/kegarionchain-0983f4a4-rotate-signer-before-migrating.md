---
id: kegarionchain-0983f4a4-rotate-signer-before-migrating
format: 2
title: 'KegariOnChain: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The public mint is closed (mintOpen false). If reopened, a signer with real code breaks it; replace it first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  name: KegariOnChain
  code: verified
  code_url: https://etherscan.io/address/0x0983f4a44d0d09e07d1742b607dc133768c66d7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa262d68e71555457227f8e50d110235d71bd6e04'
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
  source: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  file: src/KegariOnChain.sol
  line: 148
  has: address recovered = ecrecover(hash, v, r, s);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  file: src/KegariOnChain.sol
  line: 149
  has: return recovered == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  file: src/KegariOnChain.sol
  line: 153
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  fn: signer()(address)
  is: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  says: The signer it keeps in storage is 0xa262d68e71555457227f8e50d110235d71bd6e04 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  is: delegation
  target: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: d-open-cond
  source: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  file: src/KegariOnChain.sol
  line: 87
  has: 'require(mintOpen, "!open");'
  says: mint requires mintOpen
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: d-open
  call: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  fn: mintOpen()(bool)
  is: false
  says: mintOpen is false
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: d-setter
  source: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  file: src/KegariOnChain.sol
  line: 155
  has: 'function openMint() external onlyOwner { mintOpen = true; }'
  says: The owner can open the mint
  for:
  - what
  - evidence-2
  - notes
- id: d-owner
  call: '0x0983f4a44d0d09e07d1742b607dc133768c66d7a'
  fn: owner()(address)
  is: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  says: The owner
  for:
  - what
  - evidence-3
  - notes
- id: d-owner-code
  code: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  is: delegation
  says: The owner's code at the block
  for:
  - evidence-3
  - notes
- id: d-owner-nonce
  nonce: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  min: 70
  says: The owner has sent transactions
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The checks hold: _verifySignature (line 148) recovers with ecrecover and accepts only the stored signer (line 149), owner-only setSigner (line 153) replaces it, and signer 0xa262\u20266e04 is a 7702 delegation."
  claims: "2fc1b02444645c31b6ace1d02fb81bcbb44198cfcb1768e7d988844d7803d436"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (KegariOnChain.sol:148) is the only recovery; mintOpen is false and openMint/setSigner are onlyOwner; signer holds an EIP-7702 delegation"
  claims: "ba666068eca1d5524d796fcd689642a6c0b616f3007905f6aeb3b66e3a6f9216"
related: []
---

## What happens

KegariOnChain's public mint is dormant: mintOpen is false. The owner can open it; each mint then needs the stored signer's ECDSA signature over the artwork and fails if that signer takes real code. EIP-7702 delegations still work. The owner's own mint is not a user's path.

## Evidence

- [mint](https://etherscan.io/address/0x0983f4a44d0d09e07d1742b607dc133768c66d7a#code) needs mintOpen and checks an ECDSA signature against the stored signer for each token.
- [openMint and setSigner](https://etherscan.io/address/0x0983f4a44d0d09e07d1742b607dc133768c66d7a#code) open the mint and replace the signer; only the owner can call them.
- mintOpen is false; the owner is [0xa262…6e04](https://etherscan.io/address/0xa262d68e71555457227f8e50d110235d71bd6e04), an account with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

_verifySignature (src/KegariOnChain.sol, line 137) recovers a signer on line 148 and tests it on line 149 against the signer it keeps in storage (signer() returns 0xa262d68e71555457227f8e50d110235d71bd6e04). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/KegariOnChain.sol, line 153) writes it. The signer's account holds an EIP-7702 delegation to 0x3ae1f70cf6da80955936f5599d103fcf62162d10. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint (line 87) requires mintOpen, which is false; ownerMint, which also recovers, is owner-only and not a user's path. The owner, an account with an EIP-7702 delegation that has sent transactions, can call openMint (line 155); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed public mint (mintOpen false) and the owner's openMint that reopens it; migration notice and rating stand.
