---
id: dao576token-c3f092c7-rotate-signer-before-migrating
format: 2
title: 'Dao576Token: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3f092c74661171357d46a62e247e2a85cba69ee'
  name: Dao576Token
  code: verified
  code_url: https://etherscan.io/address/0xc3f092c74661171357d46a62e247e2a85cba69ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xccde9897953a89b18d8ad1be06b2325594e01866'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc3f092c74661171357d46a62e247e2a85cba69ee'
  file: contracts/Dao576Token.sol
  line: 105
  has: return ecrecover(ethSignedMessageHash, v, r, s) == signerAddress;
  says: validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc3f092c74661171357d46a62e247e2a85cba69ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc3f092c74661171357d46a62e247e2a85cba69ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc3f092c74661171357d46a62e247e2a85cba69ee'
  file: contracts/Dao576Token.sol
  line: 71
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc3f092c74661171357d46a62e247e2a85cba69ee'
  fn: signerAddress()(address)
  is: '0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d'
  says: The signer it keeps in storage is 0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validSignature (Dao576Token.sol:105) checks ecrecover only against signerAddress, updateSigner (line 71) replaces it, and the signer 0x9f6b\u2026b68d has no code at the block."
  claims: "22a1054f9aab647b3ecbb5956baeef5d3e6fe4b3275dd236a4be5ee4a1b0d09f"
related: []
---

## What happens

Dao576Token checks an ECDSA signature in validSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [validSignature](https://etherscan.io/address/0xc3f092c74661171357d46a62e247e2a85cba69ee#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0xc3f092c74661171357d46a62e247e2a85cba69ee#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9f6b…b68d](https://etherscan.io/address/0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d), an account without code.

## Reviewer notes

### Mechanism

validSignature (contracts/Dao576Token.sol, line 102) recovers a signer on line 105 and tests it on line 105 against the signer it keeps in storage (signerAddress() returns 0x9f6b54d48ad2175e56a1ba9bfc74cd077213b68d). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/Dao576Token.sol, line 71) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
