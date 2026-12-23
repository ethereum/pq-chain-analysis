---
id: commitstore-2d1708ff-rotate-signer-before-migrating
format: 2
title: Dormant commit store refuses reports if its signer keys move to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant, and nothing breaks unless signers move to real code; the owner can replace their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  name: CommitStore
  code: verified
  code_url: https://etherscan.io/address/0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77#code
  copies: 6
  family: 3f4e199ddbcafd539927aa0167d01744
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any signer key with setOCR2Config before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 252
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  says: the recovered address must be a stored signer, else the report reverts
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  lines:
  - 223
  - 225
  has: expectedNumSignatures = configInfo.f + 1;
  says: without unique reports, exactly f + 1 signatures are required
  for:
  - evidence-1
  - what
- id: mode
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/CommitStore.sol
  line: 86
  has: constructor(StaticConfig memory staticConfig) OCR2Base(false) {
  says: the commit store is built without unique reports, so f + 1 applies
  for:
  - evidence-1
  - what
- id: config
  storage: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000001005'
  says: f = 5 and n = 16 signers in the current config
  for:
  - evidence-1
  - what
- id: report
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/CommitStore.sol
  line: 183
  has: function _report(bytes calldata encodedReport, uint40 epochAndRound) internal override whenNotPaused whenHealthy
    {
  says: a report commits roots and prices only when not paused and the ARM is not cursed
  for:
  - what
- id: paused
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  fn: isUnpausedAndARMHealthy()(bool)
  is: 'true'
  says: the contract is not paused and the ARM is healthy at the block
  for:
  - evidence-2
- id: setter
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 118
  has: checkConfigValid(signers.length, transmitters.length, f) onlyOwner {
  says: setOCR2Config can be called only by the owner
  for:
  - action
  - evidence-3
  - justification
- id: signers
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 140
  has: s_signers = signers;
  says: setOCR2Config installs the new signer list
  for:
  - action
  - evidence-3
- id: owner
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner that can replace the signer set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: '10800'
  says: the owner contract reports a minimum delay of 10,800 seconds, 3 hours
  for:
  - evidence-3
- id: version
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  fn: typeAndVersion()(string)
  is: CommitStore 1.0.0
  says: this address is a CCIP 1.0 commit store
  for:
  - notes
- id: config-block
  storage: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  slot: '0x4'
  is: '0x000000000000000000000000000000000000000000000000011c4bba00000005'
  says: its fifth and last config was set at block 18,631,610
  for:
  - notes
- id: static
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  data: '0x06285c69'
  is: '0x00000000000000000000000000000000000000000000000045849994fc9c7b15000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000d44371bfde87f2db3ea6df242091351a06c2e181000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81'
  says: its lane is source selector 15971525489660198786 to Ethereum
  for:
  - notes
- id: router
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: typeAndVersion()(string)
  is: Router 1.2.0
  says: the CCIP router on Ethereum
  for:
  - notes
- id: r-1-2
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
  - '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  is: 'true'
  says: 0xdf85 is a registered OffRamp for this lane
  for:
  - what
- id: r-1-5
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
  - '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  is: 'true'
  says: 0x6b4b is a registered OffRamp for this lane
  for:
  - what
- id: r-1-6
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: 'true'
  says: 0x26d3 is a registered OffRamp for this lane
  for:
  - notes
- id: r-2-0
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
  - '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  is: 'true'
  says: 0x4084 is a registered OffRamp for this lane
  for:
  - notes
- id: r-self
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
  - '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  is: 'false'
  says: this store is not a registered OffRamp
  for:
  - what
- id: off-1-2
  call: '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  data: '0x06285c69'
  is: '0x0000000000000000000000008dc27d621c41a32140e22e2a4daf1259639bae0400000000000000000000000000000000000000000000000045849994fc9c7b15000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000dea286dc0e01cb4755650a6cf8d1076b454ea1cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the 1.2.0 OffRamp uses commit store 0x8dc2 and has no previous OffRamp
  for:
  - what
- id: off-1-5
  call: '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  data: '0x06285c69'
  is: '0x000000000000000000000000dac3a82cc5e7c137bf28e6ef4f68f29d66205ffe00000000000000000000000000000000000000000000000045849994fc9c7b15000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000056b30a0dcd8dc87ec08b80fa09502bab801fa78e000000000000000000000000df85c8381954694e74abd07488f452b4c2cddfb3000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: the 1.5.0 OffRamp uses commit store 0xdac3 and names the 1.2.0 OffRamp as its previous one
  for:
  - what
- id: no-recent-transmit
  logs: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  topic: '0xb04e63db38c49950639fa09d29872f21f5d49d614f3a969d8adf3d4b52e41a62'
  from: 26437000
  to: 26438999
  count: 0
  says: no Transmitted event in the last 2,000 blocks
  for:
  - notes
- id: router-owner
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the store's owner also owns the CCIP Router
  for:
  - what
- id: router-ramp-setter
  selector: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: applyRampUpdates((uint64,address)[],(uint64,address)[],(uint64,address)[])
  says: the Router has the function that registers OffRamps
  for:
  - what
- id: price-updater
  call: '0x020082a7a9c2510e1921116001152dee4da81985'
  data: '0xbfcd4566'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000060000000000000000000000008befca744c6f2b567b1863dcf055c593afdc11a000000000000000000000000040c558575093ec1099cc21b020d9b8d13c74417f00000000000000000000000020718efbc25dba60fd51c2c81362b83f7c411a6d0000000000000000000000007986c9892389854caabac785ff18123b0070a5fd0000000000000000000000003d3467e1036ee25f6f4aa15e3abf77443a23144c0000000000000000000000002d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  says: getPriceUpdaters of the registry still lists this store
  for:
  - evidence-2
- id: own-registry
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  fn: getDynamicConfig()(address)
  is: '0x020082A7a9c2510e1921116001152DEE4da81985'
  says: this store writes prices to registry 0x0200
  for:
  - evidence-2
- id: writes-prices
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/CommitStore.sol
  line: 193
  has: IPriceRegistry(s_dynamicConfig.priceRegistry).updatePrices(report.priceUpdates);
  says: a signed report writes its prices to the registry
  for:
  - what
- id: price-state
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/CommitStore.sol
  line: 191
  has: s_latestPriceEpochAndRound = epochAndRound;
  says: every report that writes prices advances the price epoch
  for:
  - evidence-2
- id: root-state
  source: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  file: src/v0.8/ccip/CommitStore.sol
  line: 215
  has: s_minSeqNr = report.interval.max + 1;
  says: every report that commits a root advances the next sequence number
  for:
  - evidence-2
- id: last-tx
  tx: '0x0da7a3e37863ffae5b889bcebeb3aa86269c89efbfe90fe56aab64a4ba086972'
  to: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  ok: true
  says: a commit report sent to this store on 2024-05-21, block 19,919,921
  for:
  - evidence-2
- id: epoch-before
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  fn: getLatestPriceEpochAndRound()(uint64)
  is: '23240194'
  at: 19919920
  says: the price epoch before that report
  for:
  - evidence-2
- id: epoch-after
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  fn: getLatestPriceEpochAndRound()(uint64)
  is: '23248129'
  at: 19919921
  says: that report advanced the price epoch
  for:
  - evidence-2
- id: epoch-now
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  fn: getLatestPriceEpochAndRound()(uint64)
  is: '23248129'
  says: the price epoch has not moved since
  for:
  - evidence-2
  - justification
  - what
- id: seq-then
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  fn: getExpectedNextSequenceNumber()(uint64)
  is: '464'
  at: 19919921
  says: next sequence number after that report
  for:
  - evidence-2
- id: seq-now
  call: '0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77'
  fn: getExpectedNextSequenceNumber()(uint64)
  is: '464'
  says: no root has been committed since
  for:
  - evidence-2
  - justification
  - what
- id: time-last
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1716314315'
  at: 19919921
  says: block 19,919,921 is 2024-05-21
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2d1708ff, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the store is dormant, not closed for good: it is unpaused with its signer set, and
    its live owner, which also owns the Router, can register an OffRamp that reads it again; per the rules it stays
    an INFORMATIONAL migration notice that states the dormancy (no routed OffRamp, last price update 2024-05-21);
    disproof: it omits that the store is still an authorized price updater of PriceRegistry 0x020082a7, so signed
    commit reports still write there (the card was edited after this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: dormant CommitStore 1.0.0 (no routed OffRamp, last report 2024-05-21)
    whose owner timelock can rotate the 16 OCR signers with setOCR2Config. Corrected after a refuter: removal as
    retired was refused, since the owner can route it again and it is still a price updater. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "660617b724d8348b6bf06f6088ce4f468444ab04cec25ac733cdd5d2db85acb1"
related: []
---

## What happens

This dormant commit store accepts message roots and prices only with ECDSA signatures from 6 of its 16 stored signer keys. No Router OffRamp reads it, but its owner also owns the Router and can route it again. A signer that moves to real code stops counting.

## Evidence

- [transmit](https://etherscan.io/address/0x2d1708ff2a15adbe313ea8c6035aa24d0fba1c77#code) recovers f + 1 = 6 signatures with ecrecover, each a stored signer; an EIP-7702 delegation still recovers.
- Last [report](https://etherscan.io/tx/0x0da7a3e37863ffae5b889bcebeb3aa86269c89efbfe90fe56aab64a4ba086972): 2024-05-21. It is not paused and still a price updater of its registry.
- setOCR2Config, callable only by the [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449), a 3-hour timelock, replaces the signer set.

## Reviewer notes

### Mechanism

transmit (OCR2Base, lines 188-260) runs _report (whenNotPaused, whenHealthy), requires the latest config digest, exactly f + 1 signatures (CommitStore passes uniqueReports = false) and a registered transmitter. Each signature is recovered with ecrecover and must map to a Signer in s_oracles. f = 5, n = 16 (slot 3). _report writes prices to the registry (line 193, advancing s_latestPriceEpochAndRound, line 191) and commits roots (s_minSeqNr, line 215). Both values were set by the report in block 19,919,921 (2024-05-21) and are unchanged at block 26,438,999, so no report has been accepted since. The Router (owner 0x4483, the same as this store's) lists OffRamps 1.2.0, 1.5.0, 1.6.0 and 2.0.0 for this lane; the 1.2.0 and 1.5.0 ones use commit stores 0x8dc2 and 0xdac3, and the chain of previous OffRamps stops at 1.2.0. The store is not paused, its signers are set, and PriceRegistry 0x0200 still lists it as a price updater, so a signed report would still write prices there. setOCR2Config (onlyOwner) replaces signers; the owner is a timelock with a 10,800-second minimum delay.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: transmit has none (lines 251-259).
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin, which forwards the available gas (line 252).
- Ruled out: the transmitter check uses msg.sender, not a signature, so a transmitter with real code still sends (lines 230-233).
- Ruled out: a dead owner: owner() is a contract with 28,251 bytes of runtime code whose getMinDelay is 10,800 and whose PROPOSER_ROLE has 3 members, so the setter is reachable.
- Ruled out: the signer keys at the block: the 16 entries of s_signers have no code and nonce 0; the first is 0x08eaee68e44caae09aa94367181470d92946310e.
- Ruled out: not in use: no Router OffRamp for this lane reads this store (the 77 distinct OffRamps the Router lists were read one by one; none returns it), but the path is not closed for good: it is unpaused with its signers set, its owner also owns the Router and can register an OffRamp again, and the store remains a price updater of registry 0x0200.
- Ruled out: a later report: s_minSeqNr and s_latestPriceEpochAndRound, which every accepted report advances, are the same at block 19,919,921 and 26,438,999.
- Ruled out: the project is not named in the verified source beyond lint comments, so it is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
