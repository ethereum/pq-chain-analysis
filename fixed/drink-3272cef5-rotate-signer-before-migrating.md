---
id: drink-3272cef5-rotate-signer-before-migrating
format: 2
title: 'Drink: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3272cef5c269d8b67356d85a9f9d43a1e826099b'
  name: Drink
  code: verified
  code_url: https://etherscan.io/address/0x3272cef5c269d8b67356d85a9f9d43a1e826099b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe17f1ec3916df923be2882f22fa4e6e85265d4f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3272cef5c269d8b67356d85a9f9d43a1e826099b'
  file: Drink.sol
  line: 64
  has: address messageSigner = VerifyMessage2(sig, brewTokenId, trippieTokenId);
  says: drink recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3272cef5c269d8b67356d85a9f9d43a1e826099b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3272cef5c269d8b67356d85a9f9d43a1e826099b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3272cef5c269d8b67356d85a9f9d43a1e826099b'
  file: Drink.sol
  line: 65
  has: require(messageSigner == signerAddress, "Invalid message signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3272cef5c269d8b67356d85a9f9d43a1e826099b'
  file: Drink.sol
  line: 48
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3272cef5c269d8b67356d85a9f9d43a1e826099b'
  fn: signerAddress()(address)
  is: '0xd58ab967b405a8f7b5196727d565b1f9b8f5a5b9'
  says: The signer it keeps in storage is 0xd58ab967b405a8f7b5196727d565b1f9b8f5a5b9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd58ab967b405a8f7b5196727d565b1f9b8f5a5b9'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: drink compares ecrecover output with stored signerAddress (Drink.sol:64-65), no 1271 selectors; onlyOwner setSignerAddress (line 48) with live EOA owner; signer 0xd58a\u2026a5b9 has no code."
  claims: "c2d665875f8530196840ccddcad8b8cbbf2e4bd70bd2e07ea17c07799190f7f8"
related: []
---

## What happens

Drink accepts a call to drink only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [drink](https://etherscan.io/address/0x3272cef5c269d8b67356d85a9f9d43a1e826099b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x3272cef5c269d8b67356d85a9f9d43a1e826099b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd58a…a5b9](https://etherscan.io/address/0xd58ab967b405a8f7b5196727d565b1f9b8f5a5b9), an account without code.

## Reviewer notes

### Mechanism

drink (Drink.sol, line 53) recovers a signer on line 64 and tests it on line 65 against the signer it keeps in storage (signerAddress() returns 0xd58ab967b405a8f7b5196727d565b1f9b8f5a5b9). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (Drink.sol, line 48) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
