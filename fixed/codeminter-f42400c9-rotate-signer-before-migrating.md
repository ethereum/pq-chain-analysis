---
id: codeminter-f42400c9-rotate-signer-before-migrating
format: 2
title: 'CodeMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb'
  name: CodeMinter
  code: verified
  code_url: https://etherscan.io/address/0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87edf5217c85d9a86480f3380309b2f52b4a6194'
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
  source: '0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb'
  file: contracts/CodeMinter.sol
  line: 47
  has: address recoveredSigner = payloadHash.toEthSignedMessageHash().recover(
  says: verifyAndDecodePayload recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb'
  file: contracts/CodeMinter.sol
  line: 52
  has: require(recoveredSigner == expectedSigner, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb'
  file: contracts/CodeMinter.sol
  line: 65
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb'
  fn: expectedSigner()(address)
  is: '0x47433cc524ebf6b186cef0fa80d8a5fea62b4031'
  says: The signer it keeps in storage is 0x47433cc524ebf6b186cef0fa80d8a5fea62b4031 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x47433cc524ebf6b186cef0fa80d8a5fea62b4031'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: CodeMinter.sol:47 recovers and :52 compares it with stored expectedSigner (0x4743\u20264031, no code). The bytecode has no 1271 selector, and owner-only setSigner (:65) can replace the signer."
  claims: "06e11e40fbbba6f89b4a67de8ceca03bf6ea2bf3921b86e6273921086dbda97b"
related: []
---

## What happens

CodeMinter checks an ECDSA signature in verifyAndDecodePayload and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [verifyAndDecodePayload](https://etherscan.io/address/0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xf42400c90af98f0b5a47f009e6fe45d9e1f7aacb#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4743…4031](https://etherscan.io/address/0x47433cc524ebf6b186cef0fa80d8a5fea62b4031), an account without code.

## Reviewer notes

### Mechanism

verifyAndDecodePayload (contracts/CodeMinter.sol, line 39) recovers a signer on line 47 and tests it on line 52 against the signer it keeps in storage (expectedSigner() returns 0x47433cc524ebf6b186cef0fa80d8a5fea62b4031). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/CodeMinter.sol, line 65) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
