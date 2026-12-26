---
id: commitstore-9d93d536-ocr-don-ecdsa-signers
format: 2
title: "CCIP's older Gnosis Chain lane accepts message roots signed by 6 forgeable keys"
status: confirmed
severity: LOW
justification: "Six forged signer keys release pooled tokens; one router setting closes this old lane, and a newer one serves the chain."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d93d536ced80871bf3da5bb47baede62c794f8a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 128589465
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take this off-ramp off the CCIP Router: the newer lane already serves this chain."
evidence_level: executed
checks:
- id: "ecrecover"
  source: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 256
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each commit report signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "signer-role"
  source: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 260
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered address must be a configured signer"
  for: [what, evidence-1]
- id: "f-plus-one"
  source: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 228
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a report needs f+1 signatures"
  for: [what, evidence-1]
- id: "not-unique"
  source: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 92
  has: "OCR2Base(false)"
  says: "the commit store uses the f+1 rule, not the unique-reports rule"
  for: [what, evidence-1]
- id: "transmitter"
  source: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 237
  has: "if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index])) {"
  says: "the report must be sent by a configured transmitter"
  for: [what]
- id: "f-n"
  storage: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "the config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-1, justification]
- id: "signers"
  storage: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 signers are configured"
  for: [what, evidence-1]
- id: "transmitters"
  storage: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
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
  call: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  fn: "isUnpausedAndNotCursed()(bool)"
  is: true
  says: "the commit store is neither paused nor cursed for its source chain, so reports are taken"
  for: [what, notes]
- id: "source-chain"
  call: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  fn: "getStaticConfig()((uint64,uint64,address,address))"
  is: [5009297550715157269, 465200170687744372, "0x014abcfdbce9f67d0df34574664a6c0a241ec03a", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the commit store takes roots from source chain 465200170687744372 (Gnosis Chain)"
  for: [what, notes]
- id: "verify-blessed"
  source: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 178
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
  args: [["0x9d93d536ced80871bf3da5bb47baede62c794f8a", "0x1111111111111111111111111111111111111111111111111111111111111111"]]
  is: true
  says: "an arbitrary root is reported blessed at the block"
  for: [what, evidence-2]
- id: "offramp-store"
  call: "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address,address))"
  is: ["0x9d93d536ced80871bf3da5bb47baede62c794f8a", 5009297550715157269, 465200170687744372, "0x014abcfdbce9f67d0df34574664a6c0a241ec03a", "0xe93ec2a57e38c8541c893348ccafeab01f7d47d4", "0x411de17f12d1a34ecc7f45f49844626267c75e81", "0xb22764f98dd05c789929716d677382df22c05cb6"]
  says: "the off-ramp 0x70c705ff executes messages against this commit store"
  for: [what, notes]
- id: "router"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["465200170687744372", "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"]
  is: true
  says: "the CCIP Router accepts that off-ramp for this source chain"
  for: [what, notes]
- id: "manual"
  source: "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 337
  has: "(block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;"
  says: "anyone may execute a committed message once the threshold has passed"
  for: [what, notes]
- id: "threshold"
  call: "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"
  data: "0x7437ff9f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000100000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad"
  says: "the off-ramp threshold is 3,600 seconds (its first word)"
  for: [what, notes]
- id: "own-lookup"
  source: "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 655
  has: "address localPoolAddress = ITokenAdminRegistry(i_tokenAdminRegistry).getPool(localToken);"
  says: "the off-ramp takes the pool from the token registry"
  for: [notes]
- id: "owner"
  call: "0x9d93d536ced80871bf3da5bb47baede62c794f8a"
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
  call: "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"
  fn: "currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))"
  is: [0, 1798112471, false, 0, 0]
  says: "the off-ramp's own aggregate rate limit is off"
  for: [notes]
- id: "held-0617"
  call: "0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x06179f7c1be40863405f374e7f5f8806c728660a"]
  is: 128634223768899948476489631
  says: "the GHO pool holds 128,634,224 GHO"
  for: [what, evidence-3, justification, notes, whose]
- id: "registry-0617"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f"]
  is: "0x06179f7c1be40863405f374e7f5f8806c728660a"
  says: "the token registry names that pool for GHO"
  for: [notes]
- id: "limit-0617"
  call: "0x06179f7c1be40863405f374e7f5f8806c728660a"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000000674b9172b4b4974"
  is: "0x0000000000000000000000000000000000000000000422ca8b0a00a425000000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000000000000000000000000003635c9adc5dea00000"
  says: "its limit for that chain lets out 5,000,000 GHO now and refills 86,400,000 a day"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-0617"
  call: "0x06179f7c1be40863405f374e7f5f8806c728660a"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000674b9172b4b4974000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000040d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000de6539018b095353a40753dc54c91c68c9487d4e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"
  is: "0x0000000000000000000000000000000000000000000422ca8b0a00a425000000"
  says: "on the off-ramp's word the pool pays 5,000,000 GHO to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "held-3ec7"
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3ec718a22b268d7d9ce27d2dcab791174d515920"]
  is: 152751062387314779101458612
  says: "the SHIB pool holds 152,751,062 SHIB"
  for: [what, evidence-3, justification, notes, whose]
- id: "registry-3ec7"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"]
  is: "0x3ec718a22b268d7d9ce27d2dcab791174d515920"
  says: "the token registry names that pool for SHIB"
  for: [notes]
- id: "limit-3ec7"
  call: "0x3ec718a22b268d7d9ce27d2dcab791174d515920"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000000674b9172b4b4974"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-3ec7"
  call: "0x3ec718a22b268d7d9ce27d2dcab791174d515920"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000674b9172b4b4974000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000007e5a4baf3ab8cf8a31f0b400000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000025679a2879f6abb919c2dda665ce929d9a5214a800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"
  is: "0x0000000000000000000000000000000000000000007e5a4baf3ab8cf8a31f0b4"
  says: "on the off-ramp's word the pool pays 152,751,062 SHIB to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "own-choice"
  call: "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"
  data: "0xb6113fce0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000042000000000000000000000000000000000000000000000000000000000000004800000000000000000000000000000000000000000000000000674b9172b4b497400000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022001010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000421bb7e199bc7000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001e84800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000de6539018b095353a40753dc54c91c68c9487d4e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000040d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"
  is: "0x"
  says: "run as itself, the off-ramp finds the GHO pool and pays 4,995,000 GHO from it"
  for: [what, evidence-3, justification, notes, whose]
- id: "close-lane"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "applyRampUpdates((uint64,address)[],(uint64,address)[],(uint64,address)[])()"
  args: [[], [["465200170687744372", "0x70c705ff3ecaa04c8c61d581a59a168a1c49c2ec"]], []]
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
  args: ["465200170687744372", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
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
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gnosis lane: ECDSA 6-of-16, RMN always true; router lists old off-ramp and newer 0x408428bc (OffRamp 2.0.0) for the selector; $129M = 128.63M GHO x $0.9996 = $128.59M."
  claims: "5bc31f18c61a84a10e10854320396a497323eb4899868b934bfb6d9412bee01b"
related:
- commitstore-dac3a82c-ocr-don-ecdsa-signers
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This CommitStore takes message roots for CCIP's Gnosis Chain lane. It accepts a report that 6 of 16 signers signed with ECDSA and a transmitter sent. Forged keys commit invented messages, which anyone can execute an hour later, and token pools holding $129 million pay out on them.

## Evidence

- The [commit store](https://etherscan.io/address/0x9d93d536ced80871bf3da5bb47baede62c794f8a#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [GHO pool](https://etherscan.io/address/0x06179f7c1be40863405f374e7f5f8806c728660a) pays a forged message from Gnosis Chain: it holds 128.6 million GHO, with a limit of 5.0 million at once and 86.4 million a day.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 192) runs CommitStore._report, which checks the curse and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 237) and exactly f+1 signatures (line 228; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 256) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify asks the risk network behind proxy 0x411de17f, which is RMN 2.1.0 and blesses everything: that adds no key. The off-ramp 0x70c705ff (EVM2EVMOffRamp 1.5.0) executes a committed message for anyone once 3,600 seconds have passed (line 337). It calls the pool the token registry names, and the pool checks only that the Router lists the off-ramp. Its own aggregate rate limit is off.

The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: new keys do not help. Taking this off-ramp off the Router does.

### Checks

- What each pool holds and pays on this lane: GHO 128,634,224, 5,000,000 now and 86,400,000 a day; SHIB 152,751,062, no limit. Each release was simulated from the off-ramp.
- Value, basis escrow: what the pools and lock boxes of this lane hold, $128,589,465. The same money is on the holders' own cards (06179f7c, 3ec718a2) and on those of the other lanes: it must not be added up.
- One whole forged report was executed on a fork, on commit store 0x8705f734, which has the same code version and signers: six test keys among the signers, a listed transmitter, and an hour later 100,000 WLD paid to an account with no role. Here only the payout was run, from the off-ramp.
- Rated LOW (exposure rubric; the lead's answer of 2026-12-26, #5421): one router setting by its owner, the same timelock, takes this off-ramp off and ends the forgery through this store. It was simulated from the owner and refused from another account. Off-ramp 0x408428bc (2.0.0) serves the same chain and has its own card. Not checked: that every token of this lane also works on the newer one, or that no message is still under way here.
- eth_getCode at block 26,700,000: 13,298 bytes
- owner() at block 26,700,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x9d93d536ced80871bf3da5bb47baede62c794f8a: verified, name CommitStore

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, in the form of the nine existing commit store cards.
