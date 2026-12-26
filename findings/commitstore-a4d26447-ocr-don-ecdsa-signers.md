---
id: commitstore-a4d26447-ocr-don-ecdsa-signers
format: 2
title: "CCIP's oldest ZKsync Era lane accepts message roots signed by 6 forgeable keys"
status: confirmed
severity: LOW
justification: "Six forged signer keys release pooled tokens; one router setting closes this old lane, and a newer one serves the chain."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4d264470a67d9f6682ee12bdc9c35df44e3f194#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take this off-ramp off the CCIP Router: the newer lane already serves this chain."
evidence_level: source
checks:
- id: "ecrecover"
  source: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 253
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each commit report signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "signer-role"
  source: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 257
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered address must be a configured signer"
  for: [what, evidence-1]
- id: "f-plus-one"
  source: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 223
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a report needs f+1 signatures"
  for: [what, evidence-1]
- id: "not-unique"
  source: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 90
  has: "OCR2Base(false)"
  says: "the commit store uses the f+1 rule, not the unique-reports rule"
  for: [what, evidence-1]
- id: "transmitter"
  source: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 232
  has: "if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index]))"
  says: "the report must be sent by a configured transmitter"
  for: [what]
- id: "f-n"
  storage: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "the config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-1, justification]
- id: "signers"
  storage: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 signers are configured"
  for: [what, evidence-1]
- id: "transmitters"
  storage: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  slot: "0x7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 transmitters are configured"
  for: [what]
- id: "signer-eoa"
  code: "0x08eaee68e44caae09aa94367181470d92946310e"
  is: "empty"
  says: "a configured signer, 0x08eaee68, is an account without code"
  for: [notes]
- id: "live"
  call: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "the commit store is neither paused nor stopped by the risk network, so reports are taken"
  for: [what, notes]
- id: "source-chain"
  call: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  fn: "getStaticConfig()((uint64,uint64,address,address))"
  is: [5009297550715157269, 1562403441176082196, "0x3b80fe300c9a611aba0496e2543b66ff7bd4b9e9", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the commit store takes roots from source chain 1562403441176082196 (ZKsync Era)"
  for: [what, notes]
- id: "verify-blessed"
  source: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 170
  has: "if (!isBlessed(root)) {"
  says: "a root counts only if the risk network blesses it"
  for: [evidence-2, notes]
- id: "arm"
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: "getARM()(address)"
  is: "0x0b047953451a207743fb62541b21199b95190602"
  says: "the risk network proxy points at 0x0b047953"
  for: [evidence-2]
- id: "always-blessed"
  source: "0x0b047953451a207743fb62541b21199b95190602"
  file: "contracts/rmn/RMN.sol"
  lines: [133, 137]
  has: "external pure override returns (bool) { return true; }"
  says: "that risk network answers every blessing query with true"
  for: [what, evidence-2, justification]
- id: "blessed-now"
  call: "0x411de17f12d1a34ecc7f45f49844626267c75e81"
  fn: "isBlessed((address,bytes32))(bool)"
  args: [["0xa4d264470a67d9f6682ee12bdc9c35df44e3f194", "0x1111111111111111111111111111111111111111111111111111111111111111"]]
  is: true
  says: "an arbitrary root is reported blessed at the block"
  for: [what, evidence-2]
- id: "offramp-store"
  call: "0xb368c8946d9fa5a497cde1dff7213f9cdfd143bf"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0xa4d264470a67d9f6682ee12bdc9c35df44e3f194", 5009297550715157269, 1562403441176082196, "0x3b80fe300c9a611aba0496e2543b66ff7bd4b9e9", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the off-ramp 0xb368c894 executes messages against this commit store"
  for: [what, notes]
- id: "router"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["1562403441176082196", "0xb368c8946d9fa5a497cde1dff7213f9cdfd143bf"]
  is: true
  says: "the CCIP Router accepts that off-ramp for this source chain"
  for: [what, notes, evidence-3]
- id: "manual"
  source: "0xb368c8946d9fa5a497cde1dff7213f9cdfd143bf"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  lines: [284, 285]
  has: "(block.timestamp - timestampCommitted) >"
  says: "anyone may execute a committed message once the threshold has passed"
  for: [what, notes]
- id: "threshold"
  call: "0xb368c8946d9fa5a497cde1dff7213f9cdfd143bf"
  data: "0x7437ff9f"
  is: "0x000000000000000000000000000000000000000000000000000000000000708000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000075300000000000000000000000000000000000000000000000000000000000030d40"
  says: "the off-ramp threshold is 28,800 seconds (its first word)"
  for: [what, notes]
- id: "own-list"
  source: "0xb368c8946d9fa5a497cde1dff7213f9cdfd143bf"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 599
  has: "IPool pool = getPoolBySourceToken(IERC20(sourceTokenAmounts[i].token));"
  says: "the off-ramp takes the pool from its own list"
  for: [notes]
- id: "owner"
  call: "0xa4d264470a67d9f6682ee12bdc9c35df44e3f194"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "the owner is 0x44835bbb, which sets signers and transmitters"
  for: [action, notes]
- id: "owner-delay"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getMinDelay()(uint256)"
  is: 10800
  says: "the owner is a timelock with a three-hour minimum delay"
  for: [notes]
- id: "offramp-limit"
  call: "0xb368c8946d9fa5a497cde1dff7213f9cdfd143bf"
  fn: "currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))"
  is: [2000000000000000000000000, 1798112471, true, 2000000000000000000000000, 555550000000000000000]
  says: "the off-ramp's own aggregate rate limit is on"
  for: [notes]
- id: "close-lane"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "applyRampUpdates((uint64,address)[],(uint64,address)[],(uint64,address)[])()"
  args: [[], [["1562403441176082196", "0xb368c8946d9fa5a497cde1dff7213f9cdfd143bf"]], []]
  from: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  is: ""
  says: "one call by the router's owner takes this off-ramp off the router"
  for: [justification, action, notes]
- id: "close-owner"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "the router's owner is CCIP's timelock"
  for: [justification, action, notes]
- id: "newer-lane"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["1562403441176082196", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router also lists off-ramp 0x408428bc for this chain"
  for: [justification, notes]
- id: "newer-version"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  fn: "typeAndVersion()(string)"
  is: "OffRamp 2.0.0"
  says: "that off-ramp is the newer version"
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ZKsync lane: ECDSA 6-of-16, RMN always true; router lists old off-ramp and newer 0x408428bc (OffRamp 2.0.0) for the selector; off-ramp lists only LINK; its pool holds 0 LINK, so no pool pays."
  claims: "50cb2de9e9acba8757bf6559abecd7cf763632808abd72f807c6476afa1176d4"
related:
- commitstore-dac3a82c-ocr-don-ecdsa-signers
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This CommitStore takes message roots for CCIP's ZKsync Era lane. It accepts a report that 6 of 16 signers signed with ECDSA and a transmitter sent. Forged keys commit invented messages, which anyone can execute 8 hours later. No pool on this lane pays at the block.

## Evidence

- The [commit store](https://etherscan.io/address/0xa4d264470a67d9f6682ee12bdc9c35df44e3f194#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- CCIP's [router](https://etherscan.io/address/0x80226fc0ee2b096224eeac085bb9a8cba1146f7d) still accepts this store's [off-ramp](https://etherscan.io/address/0xb368c8946d9fa5a497cde1dff7213f9cdfd143bf) for ZKsync Era, so a pool that lists it is exposed at once.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 188) runs CommitStore._report, which checks the risk network's stop flag and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 232) and exactly f+1 signatures (line 223; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 253) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify asks the risk network behind proxy 0x411de17f, which is RMN 2.1.0 and blesses everything: that adds no key. The off-ramp 0xb368c894 (EVM2EVMOffRamp 1.2.0) executes a committed message for anyone once 28,800 seconds have passed (line 284). It calls the pool on its own list (line 599), not the one CCIP's token registry names. Its own aggregate rate limit is on, at $2,000,000; the payouts below stay within it.

The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: new keys do not help. Taking this off-ramp off the Router does.

### Checks

- Value, basis escrow: $0. No pool on its list pays.
- The commit step wasn't run here. On a fork of commit store 0x8705f734 (version 1.5.0, the same signers and the same check), six test keys and a listed transmitter committed a false root, and it paid out an hour later.
- Rated LOW (exposure rubric; the lead's answer of 2026-12-26, #5421): one router setting by its owner, the same timelock, takes this off-ramp off and ends the forgery through this store. It was simulated from the owner and refused from another account. Off-ramp 0x408428bc (2.0.0) serves the same chain and has its own card. Not checked: that every token of this lane also works on the newer one, or that no message is still under way here.
- eth_getCode at block 26,700,000: 13,495 bytes
- owner() at block 26,700,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0xa4d264470a67d9f6682ee12bdc9c35df44e3f194: verified, name CommitStore

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, in the form of the nine existing commit store cards.
