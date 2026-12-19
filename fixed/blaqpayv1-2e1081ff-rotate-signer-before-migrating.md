---
id: blaqpayv1-2e1081ff-rotate-signer-before-migrating
format: 2
title: 'BLAQPayV1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  name: BLAQPayV1
  code: verified
  code_url: https://etherscan.io/address/0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe53b6f29bc832f1fa6901aed411f770b070ee0f2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 269
  has: address signer = ethSignedMessageHash.recover(signature);
  says: processPayment recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 271
  has: if (signer != trustedSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 501
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  fn: trustedSigner()(address)
  is: '0xe53b6f29bc832f1fa6901aed411f770b070ee0f2'
  says: The signer it keeps in storage is 0xe53b6f29bc832f1fa6901aed411f770b070ee0f2 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe53b6f29bc832f1fa6901aed411f770b070ee0f2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x100a1dd1e36b2caa2e911dde3b8379f12f3fa485b789a26e39c41d09169bf3ef'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: paused
  call: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  fn: paused()(bool)
  is: false
  says: payments are not paused at the block, so the signed path is live
  for:
  - notes
- id: pause-guard
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 243
  has: external nonReentrant whenNotPaused
  says: processPayment runs only while the contract is not paused
  for:
  - notes
- id: pause-setter
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 564
  has: function pause() external onlyOwner
  says: only the owner can pause payments
  for:
  - notes
- id: recover-permit2
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 350
  has: address signer = ethSignedMessageHash.recover(signature);
  says: processPaymentWithPermit2 recovers the signer the same way
  for:
  - notes
- id: recover-native
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 457
  has: address signer = ethSignedMessageHash.recover(signature);
  says: processNativePayment recovers the signer the same way
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/match lines 269-271 and 350, 457; no 1271 selector; setTrustedSigner owner-only (501); paused() false at the block with the guard on line 243, so the path is live"
  claims: "9917a4ddd49c3c1004c6f0abdcc005659eb56340c4ab6059449985bfdef79cee"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processPayment (269/271) and the two other payment paths recover ECDSA against the stored signer, no ERC-1271 selector in the code, and paused() is false at the block with the whenNotPaused guard on line 243, so the signed path is live"
  claims: "9917a4ddd49c3c1004c6f0abdcc005659eb56340c4ab6059449985bfdef79cee"
related: [blaqpayv1-2e1081ff-sender-gas-limits]
---

## What happens

BLAQPayV1 accepts a call to processPayment only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes the signer.

## Evidence

- [processPayment](https://etherscan.io/address/0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe53b…e0f2](https://etherscan.io/address/0xe53b6f29bc832f1fa6901aed411f770b070ee0f2), an account without code.

## Reviewer notes

### Mechanism

processPayment (src/ZEUSxPayV1.sol, line 236) recovers a signer on line 269 and tests it on line 271 against the signer it keeps in storage (trustedSigner() returns 0xe53b6f29bc832f1fa6901aed411f770b070ee0f2). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (src/ZEUSxPayV1.sol, line 501) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a dormant path: processPayment runs only while the contract is not paused (line 243), and paused() is false at the block; only the owner can pause (line 564). processPaymentWithPermit2 (line 350) and processNativePayment (line 457) recover the same signer under the same guard. The signed transaction 0x100a1dd1... (block 26,386,292) recovered 0xe53b…e0f2.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: read again in a sample of second readings; the pause guard was read at the block and the path is live.
