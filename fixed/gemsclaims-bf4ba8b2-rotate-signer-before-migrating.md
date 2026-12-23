---
id: gemsclaims-bf4ba8b2-rotate-signer-before-migrating
format: 2
title: 'GemsClaims: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf4ba8b2395d516dc217381a5cf2ebc0c11ac95a'
  name: GemsClaims
  code: verified
  code_url: https://etherscan.io/address/0xbf4ba8b2395d516dc217381a5cf2ebc0c11ac95a#code
  copies: 2
  family: 01328749cdf2d6cf8b3edece59d6ec7a
  upgradeable: 'no'
  admin: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbf4ba8b2395d516dc217381a5cf2ebc0c11ac95a'
  file: GemsClaim.sol
  line: 258
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifySign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbf4ba8b2395d516dc217381a5cf2ebc0c11ac95a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbf4ba8b2395d516dc217381a5cf2ebc0c11ac95a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbf4ba8b2395d516dc217381a5cf2ebc0c11ac95a'
  file: GemsClaim.sol
  line: 202
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbf4ba8b2395d516dc217381a5cf2ebc0c11ac95a'
  fn: signerWallet()(address)
  is: '0xfd90fd4d1199fbb6f9f0fff72e63ead9f7de67ed'
  says: The signer it keeps in storage is 0xfd90fd4d1199fbb6f9f0fff72e63ead9f7de67ed at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfd90fd4d1199fbb6f9f0fff72e63ead9f7de67ed'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySign (GemsClaim.sol:258) compares ECDSA.recover with stored signerWallet, no 1271 selectors; owner-only changeSigner (line 202) rotates it; signer 0xfd90\u202667ed has no code"
  claims: "42ea9e4ec0a75217bd31f661974aa5cc518b900c03e0e3158ccf103ae0ea4abc"
related: []
---

## What happens

GemsClaims checks an ECDSA signature in _verifySign and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [_verifySign](https://etherscan.io/address/0xbf4ba8b2395d516dc217381a5cf2ebc0c11ac95a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0xbf4ba8b2395d516dc217381a5cf2ebc0c11ac95a#code) changes the signer; only the owner can call it.
- The signer at the block is [0xfd90…67ed](https://etherscan.io/address/0xfd90fd4d1199fbb6f9f0fff72e63ead9f7de67ed), an account without code.

## Reviewer notes

### Mechanism

_verifySign (GemsClaim.sol, line 248) recovers a signer on line 258 and tests it on line 258 against the signer it keeps in storage (signerWallet() returns 0xfd90fd4d1199fbb6f9f0fff72e63ead9f7de67ed). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (GemsClaim.sol, line 202) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
