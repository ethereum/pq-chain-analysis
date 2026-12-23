---
id: lsclubautocheckout-56fd691a-rotate-signer-before-migrating
format: 2
title: 'LSClubAutoCheckout: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56fd691ad56447c96375ab9e5a8b79859c9534eb'
  name: LSClubAutoCheckout
  code: verified
  code_url: https://etherscan.io/address/0x56fd691ad56447c96375ab9e5a8b79859c9534eb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0fd48a5f5a8df58df649ab1fee0561805c97c61'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPaymentSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x56fd691ad56447c96375ab9e5a8b79859c9534eb'
  file: LSClubAutoCheckout.sol
  line: 4870
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: payWithSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x56fd691ad56447c96375ab9e5a8b79859c9534eb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x56fd691ad56447c96375ab9e5a8b79859c9534eb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x56fd691ad56447c96375ab9e5a8b79859c9534eb'
  file: LSClubAutoCheckout.sol
  line: 4872
  has: if (recoveredSigner != paymentSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x56fd691ad56447c96375ab9e5a8b79859c9534eb'
  file: LSClubAutoCheckout.sol
  line: 4908
  has: function setPaymentSigner
  says: setPaymentSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x56fd691ad56447c96375ab9e5a8b79859c9534eb'
  fn: paymentSigner()(address)
  is: '0x7c47dcc870c244cdb99f470576dc7ca98b394d38'
  says: The signer it keeps in storage is 0x7c47dcc870c244cdb99f470576dc7ca98b394d38 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7c47dcc870c244cdb99f470576dc7ca98b394d38'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Re-run checks confirm ECDSA.recover at line 4870 compared to stored paymentSigner at 4872, no 1271 selectors, owner-only setPaymentSigner, and the signer 0x7c47\u20264d38 has no code."
  claims: "fadbe32c2532eb9725da10f6f192b4f4503d6d457165fb0cb202e48502bdf8f3"
related: []
---

## What happens

LSClubAutoCheckout accepts a call to payWithSignature only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setPaymentSigner changes the signer.

## Evidence

- [payWithSignature](https://etherscan.io/address/0x56fd691ad56447c96375ab9e5a8b79859c9534eb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setPaymentSigner](https://etherscan.io/address/0x56fd691ad56447c96375ab9e5a8b79859c9534eb#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7c47…4d38](https://etherscan.io/address/0x7c47dcc870c244cdb99f470576dc7ca98b394d38), an account without code.

## Reviewer notes

### Mechanism

payWithSignature (LSClubAutoCheckout.sol, line 4846) recovers a signer on line 4870 and tests it on line 4872 against the signer it keeps in storage (paymentSigner() returns 0x7c47dcc870c244cdb99f470576dc7ca98b394d38). Neither isValidSignature selector is in the code, so that account is never asked. setPaymentSigner (LSClubAutoCheckout.sol, line 4908) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
