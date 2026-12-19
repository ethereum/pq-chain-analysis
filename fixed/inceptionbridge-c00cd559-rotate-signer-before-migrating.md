---
id: inceptionbridge-c00cd559-rotate-signer-before-migrating
format: 2
title: Bridge notary key must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the notary account takes real code; the owner can replace the notary first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac'
  name: InceptionBridge
  code: verified
  code_url: https://etherscan.io/address/0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf#code
  proxy_of: '0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf'
  copies: 1
  upgradeable: 'yes'
  admin: '0x65ab69857c23cb65e713efdaac930a892b161a67'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf'
  file: contracts/bridge/InceptionBridge.sol
  line: 184
  has: if (ECDSA.recover(proofHash, proofSignature) != notary)
  says: the recovered signer is compared with the stored notary
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf'
  file: contracts/bridge/InceptionBridge.sol
  line: 149
  has: nonReentrant whenNotPaused
  says: withdraw carries the whenNotPaused modifier
  for:
  - what
- id: setter
  source: '0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf'
  file: contracts/bridge/InceptionBridge.sol
  line: 256
  has: function setNotary(address notaryAddress) external onlyOwner
  says: setNotary is restricted to the owner
  for:
  - justification
- id: paused
  call: '0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the bridge is not paused
  for:
  - what
- id: owner
  call: '0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac'
  fn: owner()(address)
  args: []
  is: '0x8e6C8799B542E507bfDDCA1a424867e885D96e79'
  says: the owner is this address
  for:
  - justification
- id: notary
  call: '0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac'
  fn: notary()(address)
  args: []
  is: '0x4d5F4cAEe7f51670A4c3a9f6C93D4B42418E3d90'
  says: the stored notary is this address
  for:
  - justification
  - what
- id: notary-code
  code: '0x4d5f4caee7f51670a4c3a9f6c93d4b42418e3d90'
  is: empty
  says: the notary account has no code
  for:
  - justification
- id: notary-nonce
  nonce: '0x4d5f4caee7f51670a4c3a9f6c93d4b42418e3d90'
  is: 0
  says: the notary account has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc00cd559, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: withdraw accepts a proof only if its ECDSA-recovered signer equals the stored
    notary (no ERC-1271 branch); the owner can replace the notary; withdraw is not paused; refuter agreed, no objections;
    the per-token caps are not read and the card says so by not claiming them.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (InceptionBridge.sol:184) compares ECDSA.recover with stored notary (empty-code, whenNotPaused, paused()=false); source has no isValidSignature/1271; setNotary is onlyOwner."
  claims: "f013e16f9e693eec0694140610d80b9d3f0e0cac729457793182746a817ba762"
related: []
---

## What happens

This bridge's withdraw function accepts a proof signed by the stored notary, checked with ECDSA recovery only. A notary account that moves to real code stops matching, because the check has no ERC-1271 branch. Withdraw is not paused at the block.

## Evidence

- [withdraw](https://etherscan.io/address/0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf#code) compares the ECDSA-recovered signer with the stored notary.

## Reviewer notes

### Mechanism

recover shows withdraw comparing the recovered address with the stored notary and no other branch. setter shows setNotary restricted to the owner; owner reads the owner and notary reads the notary; notary-code and notary-nonce read that account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a notary with code: recover shows ECDSA recovery only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
