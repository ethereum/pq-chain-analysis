---
id: commitstore-9b9ec8e2-rotate-signer-before-migrating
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
  address: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  name: CommitStore
  code: verified
  code_url: https://etherscan.io/address/0x9b9ec8e26955c034828bbd78e22ab258d983dcdb#code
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
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: transmit recovers each report signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 260
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  says: a recovered address that is not a configured signer reverts the report
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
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
  call: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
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
  logs: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  topic: '0x1591690b8638f5fb2dbec82ac741805ac5da8b45dc5263f4875b0496fdce4e05'
  from: 22615498
  to: 22615498
  says: the current OCR config, set at block 22615498, lists these 16 signers
  has: 000000000000000000000000000000000000000000000000000000000000001000000000000000000000000008eaee68e44caae09aa94367181470d92946310e000000000000000000000000c4fd363861673327bacfa1aee04b9a991459a1d2000000000000000000000000b4a378c2a17f4b8d4767616b4469807223f27a260000000000000000000000009ca9809476be48b7a700d50b3d10a98d993dd8a50000000000000000000000007a3c53356ae7797284b3c8dac27115015a8744bc000000000000000000000000e24ed7652ba5bfa1b3e8caed4bf6065b93b734a600000000000000000000000041fa7e165f7ad96fec5eeb2a715d18dd9a4681d3000000000000000000000000d29971a9eac66b42ba5b1472204c0bcca8e15c6e000000000000000000000000a2b7c82d2b90a4e94f0c3027c0999e4f44f4cc9f000000000000000000000000fc0a7b612ce625c10debc660cd67452ebdbec207000000000000000000000000cbf79800f67af0f5391d49b98c63ee4e3c976e2d000000000000000000000000f2c04359575b08f71629ca89e9085b2d2076e286000000000000000000000000a69d606205419f67a46d772c66cf685971d5ceed00000000000000000000000058f94e05e34f9319627fafdb64bb01e8d590878c000000000000000000000000925f08725819ed7fa98269a92a7c14093c4395c5000000000000000000000000e79782642b9d6a9cc8a6619d30e27be1d761ba44
  for:
  - what
- id: seq
  call: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  fn: getExpectedNextSequenceNumber()(uint64)
  is: 29342
  says: the next expected sequence number is 29342
  for:
  - what
- id: quiet
  logs: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  topic: '0x291698c01aa71f912280535d88a00d2c59fb63530a3f5d0098560468acb9ebf5'
  from: 26437000
  to: 26438999
  count: 0
  says: no report was accepted in the 2,000 blocks before the block
  for:
  - what
- id: paused
  call: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  fn: paused()(bool)
  is: false
  says: the store is not paused
  for:
  - what
- id: curse
  call: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  fn: isUnpausedAndNotCursed()(bool)
  is: true
  says: whether the source chain is free of an RMN curse (the store is unpaused)
  for:
  - what
- id: cursegate
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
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
- who: r-9b9ec8e2, the row's refuter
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
    commit reports only with ECDSA signatures from its 16 OCR signers. A signer whose account takes real code stops
    counting; an EIP-7702 delegation keeps working. It is not paused or cursed, but accepted no report in the last
    2,000 blocks: the lane is dormant. Replace an OCR signer with setOCR2Config before that signer''s account takes
    real code. INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

This CCIP CommitStore accepts commit reports only with ECDSA signatures from its 16 OCR signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is not paused or cursed, but accepted no report in the last 2,000 blocks: the lane is dormant.

## Evidence

- [transmit](https://etherscan.io/address/0x9b9ec8e26955c034828bbd78e22ab258d983dcdb#code) recovers each signature with ecrecover and reverts unless it is a configured signer.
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
