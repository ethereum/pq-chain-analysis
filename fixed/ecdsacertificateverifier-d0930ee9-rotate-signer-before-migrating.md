---
id: ecdsacertificateverifier-d0930ee9-rotate-signer-before-migrating
format: 2
title: EigenLayer ECDSA certificates drop operator keys that take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an operator's signing key takes real code; operators can register new keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0930ee96d07de4f9d493c259232222e46b6ec25'
  name: ECDSACertificateVerifier
  code: verified
  code_url: https://etherscan.io/address/0x2d52c39461795835b1f8f6cd242f4955aac040dc#code
  proxy_of: '0x2d52c39461795835b1f8f6cd242f4955aac040dc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8b9566ada63b64d1e1dcf1418b43fd1433b72444'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Operators register a new ECDSA signing key in the KeyRegistrar before their current key's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x2d52c39461795835b1f8f6cd242f4955aac040dc'
  file: src/contracts/multichain/ECDSACertificateVerifier.sol
  has: (address recovered, ECDSA.RecoverError err) = ECDSA.tryRecover(signableDigest, signature);
  says: each certificate signature is recovered with ECDSA
  lines:
  - 130
  - 131
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2d52c39461795835b1f8f6cd242f4955aac040dc'
  file: src/contracts/multichain/ECDSACertificateVerifier.sol
  has: if (operatorInfo.pubkey == signer) {
  says: a recovered address counts only if it is an operator's key in the stored table
  lines:
  - 168
  - 170
  for:
  - evidence-1
  - justification
  - what
- id: table
  source: '0x2d52c39461795835b1f8f6cd242f4955aac040dc'
  file: src/contracts/multichain/ECDSACertificateVerifier.sol
  has: ) external onlyTableUpdater {
  says: the table updater installs new operator tables
  lines:
  - 39
  - 44
  for:
  - action
  - justification
  - what
- id: updater
  call: '0xd0930ee96d07de4f9d493c259232222e46b6ec25'
  fn: operatorTableUpdater()(address)
  is: '0x5557e1fe3068a1e823ce5dcd052c6c352e2617b5'
  says: the table updater
  for:
  - what
- id: updcode
  code: '0x5557e1fe3068a1e823ce5dcd052c6c352e2617b5'
  is: contract
  says: the table updater is a contract
  for:
  - notes
- id: rereg
  source: '0x0f939726ab8514c13546804311149a8cc244c219'
  file: src/contracts/permissions/KeyRegistrar.sol
  has: function deregisterKey(
  says: operators can deregister and register signing keys in the KeyRegistrar
  line: 87
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d0930ee9, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: The card should state that the verifier is dormant: its last table log was at block 24,971,881.
    Table logs came about every 50,000 blocks before that, and my scan of every 2,000-block window up to block 26,438,999
    found none since.'
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EigenLayer ECDSACertificateVerifier: certificates must carry ECDSA signatures from the operator keys
    stored in its tables; operators can register new signing keys in the KeyRegistrar before an account takes real
    code. INFORMATIONAL PQ-17 notice, kept. The refuter added that it is dormant (a table update about every 50,000
    blocks until block 24,971,881, none since): recorded here, not on the card, since the card states nothing contrary.'
related: []
---

## What happens

This verifier accepts an ECDSA certificate only when its signatures recover to operator keys in the table its updater stored. An operator key whose account takes real code no longer counts; an EIP-7702 delegation keeps working.

## Evidence

- [_parseSignatures](https://etherscan.io/address/0x2d52c39461795835b1f8f6cd242f4955aac040dc#code) recovers each signature with ECDSA and matches it against stored operator keys.

## Reviewer notes

### Mechanism

_parseSignatures (lines 113-140) recovers each 65-byte signature with ECDSA.tryRecover and requires ascending order; _processSigners (lines 148-185) reverts unless each recovered address equals the pubkey of an operator in the table for that reference timestamp. Tables are written only by the operator table updater (lines 39-44), a contract. Operators manage signing keys in the KeyRegistrar (registerKey, deregisterKey).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an operator key with code: none in _parseSignatures or _processSigners.

### Questions

- Which operator sets have an ECDSA table stored here at block 26,438,999 (TableUpdated logs of 0xd0930ee96d07de4f9d493c259232222e46b6ec25)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
