---
id: commitstore-0f5552d1-rotate-signer-before-migrating
format: 2
title: CCIP CommitStore drops an OCR signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an OCR signer moves its account to real code, and the owner can replace that
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  name: CommitStore
  code: verified
  code_url: https://etherscan.io/address/0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an OCR signer with setOCR2Config before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: transmit recovers each report signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 260
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  says: a recovered address that is not a configured signer reverts the report
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  lines:
  - 113
  - 120
  has: onlyOwner
  says: setOCR2Config, owner only, installs a new signer and transmitter set
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner that can call setOCR2Config
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: contract
  says: the owner is a contract, so it is live as long as its own signers act
  for:
  - action
  - evidence-2
- id: cfg
  logs: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  topic: '0x1591690b8638f5fb2dbec82ac741805ac5da8b45dc5263f4875b0496fdce4e05'
  from: 21424874
  to: 21424874
  count: 1
  says: the current OCR config, with its signers, was set at block 21424874
  for:
  - what
- id: seq
  call: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  fn: getExpectedNextSequenceNumber()(uint64)
  is: 1181
  says: the next expected sequence number is 1181
  for:
  - what
- id: quiet
  logs: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  topic: '0x291698c01aa71f912280535d88a00d2c59fb63530a3f5d0098560468acb9ebf5'
  from: 26437000
  to: 26438999
  count: 0
  says: no report was accepted in the 2,000 blocks before the block
  for:
  - what
- id: paused
  call: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  fn: paused()(bool)
  is: false
  says: the store is not paused
  for:
  - what
- id: curse
  call: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  fn: isUnpausedAndNotCursed()(bool)
  is: true
  says: whether the source chain is free of an RMN curse (the store is unpaused)
  for:
  - what
- id: cursegate
  source: '0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75'
  file: src/v0.8/ccip/CommitStore.sol
  line: 196
  has: revert CursedByRMN();
  says: reports revert while RMN curses the source chain
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f5552d1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CCIP CommitStore drops an OCR signer whose account takes real code. This CCIP CommitStore accepts
    a commit report only with ECDSA signatures from its configured OCR signers. A signer whose account takes real
    code stops counting; an EIP-7702 delegation keeps working. It is not paused or cursed, but accepted no report
    in the last 2,000 blocks: the lane is dormant. Replace an OCR signer with setOCR2Config before that signer''s
    account takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

This CCIP CommitStore accepts a commit report only with ECDSA signatures from its configured OCR signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is not paused or cursed, but accepted no report in the last 2,000 blocks: the lane is dormant.

## Evidence

- [transmit](https://etherscan.io/address/0x0f5552d17505dc8f70d6cd65beadfe20f42bbe75#code) recovers each signature with ecrecover and reverts unless it is a configured signer.
- The [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449), a contract, can install new signers with setOCR2Config.

## Reviewer notes

### Mechanism

OCR2Base.transmit calls CommitStore._report (reverts if paused or the source chain is cursed by RMN, lines 195-196), then recovers each of the f+1 (or (n+f)/2+1) signatures with ecrecover (line 256) and reverts unless the recovered address has the Signer role (line 260). setOCR2Config (lines 113-120, onlyOwner) deletes the old signers and installs a new set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: transmit has none (lines 254-262).
- Ruled out: the store holds nothing; it guards messages whose funds sit elsewhere in CCIP.
- Ruled out: a closed lane: the owner is a contract that can still call setOCR2Config, and no function retires the store.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
