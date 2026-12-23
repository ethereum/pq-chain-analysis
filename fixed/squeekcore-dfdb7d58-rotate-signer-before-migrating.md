---
id: squeekcore-dfdb7d58-rotate-signer-before-migrating
format: 2
title: Reporter key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Settlement stops once the reporter account takes real code, unless the guardian rotates the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfdb7d582b20824d656285e6a969c2e8c7eb9df3'
  name: SqueekCore
  code: verified
  code_url: https://etherscan.io/address/0xf69cc5ff667d208784a86bb77b29ef73533e5a21#code
  proxy_of: '0xf69cc5ff667d208784a86bb77b29ef73533e5a21'
  copies: 2
  family: b2ae9afbea28a3edc74c6e5ced3fa804
  upgradeable: 'yes'
  admin: '0x9067af2962da6ef8506748b2a35552a01095a499'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Pause, then replace the reporter key with setReporter before moving the reporter's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf69cc5ff667d208784a86bb77b29ef73533e5a21'
  file: src/SqueekCore.sol
  lines:
  - 201
  - 202
  has: ECDSA.tryRecover(digest, signature); if (err != ECDSA.RecoverError.NoError || signer != s.reporter) revert
    InvalidReporterSignature();
  says: the signature is recovered with ECDSA and compared with the stored reporter, with no other path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xf69cc5ff667d208784a86bb77b29ef73533e5a21'
  file: src/SqueekCore.sol
  line: 280
  has: function setReporter(address newReporter) external onlyGuardian whenPaused {
  says: setReporter is limited to the guardian and to the paused state
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guardian
  source: '0xf69cc5ff667d208784a86bb77b29ef73533e5a21'
  file: src/SqueekCore.sol
  lines:
  - 98
  - 101
  has: modifier onlyGuardian() { if (msg.sender != _s().guardian) revert UnauthorizedGuardian();
  says: onlyGuardian admits only the stored guardian
  for:
  - justification
  - what
- id: live
  call: '0xdfdb7d582b20824d656285e6a969c2e8c7eb9df3'
  fn: paused()(bool)
  is: false
  says: settlement is not paused at the block
  for:
  - what
- id: reporter
  call: '0xdfdb7d582b20824d656285e6a969c2e8c7eb9df3'
  fn: configuration()((bytes32,uint64,uint64,uint64,uint16,address,address,uint32,uint64,uint64,uint96))
  is:
  - '0xd23bde8770f5a608da1353e862236371c3dd561b20568eb1af697fb17d4afeb4'
  - 1792165871
  - 600
  - 10000
  - 16
  - '0xaec4cda274247821d0200dd1f46f37f55c9c86af'
  - '0x5e500fa1c7519fc82ff85abd5383ec6e39a7a690'
  - 10875
  - 40
  - 30
  - 1000000000
  says: the configuration names the guardian 0xaec4cda274247821d0200dd1f46f37f55c9c86af and the reporter 0x5e500fa1c7519fc82ff85abd5383ec6e39a7a690
  for:
  - justification
- id: reporter-code
  code: '0x5e500fa1c7519fc82ff85abd5383ec6e39a7a690'
  is: empty
  says: the reporter account has no code
  for:
  - what
- id: reporter-nonce
  nonce: '0x5e500fa1c7519fc82ff85abd5383ec6e39a7a690'
  is: 0
  says: the reporter account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xdfdb7d58, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: only the guardian can replace the reporter key and only while paused; the
    card does not say who controls the guardian; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitRounds (SqueekCore.sol:169-202) accepts only an ECDSA signature equal to s.reporter; reporter has no code and nonce 0; paused() false; setReporter is onlyGuardian whenPaused (line 280)."
  claims: "3ea121a59bdc9133d248a68e784e81d1de7209f8a37564f52fd7b5fe73104698"
related: []
---

## What happens

Settlement batches are accepted only when the reporter key signs them with ECDSA. The reporter account has no code and has sent no transactions; settlement is not paused. If the reporter moves its account to real code, its signatures stop counting until the guardian pauses and replaces it.

## Evidence

- [Signature check](https://etherscan.io/address/0xf69cc5ff667d208784a86bb77b29ef73533e5a21#code) recovers the signer with ECDSA and compares it with the stored reporter.
- [setReporter](https://etherscan.io/address/0xf69cc5ff667d208784a86bb77b29ef73533e5a21#code) is callable by the guardian only while paused.

## Reviewer notes

### Mechanism

recover recovers the signer and compares it with the stored reporter. rotate shows the guardian-only, paused-only setter, and guardian the modifier. configuration shows the guardian and reporter addresses; live shows settlement is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a reporter with code: the signed function has no such branch (recover).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
