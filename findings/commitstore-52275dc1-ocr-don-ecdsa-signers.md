---
id: commitstore-52275dc1-ocr-don-ecdsa-signers
format: 2
title: "CCIP's older Blast lane accepts message roots signed by 6 forgeable keys"
status: confirmed
severity: MEDIUM
justification: "Six forged signer keys and one transmitter key release pooled tokens; the fix is new verification code from Chainlink."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x52275dc17f9ed92230c8c4d57fd36d128701f694#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 494
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move this lane to an off-ramp with a post-quantum check, once one exists, and take this off-ramp off the CCIP Router."
evidence_level: executed
checks:
- id: "ecrecover"
  source: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 256
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "each commit report signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "signer-role"
  source: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 260
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered address must be a configured signer"
  for: [what, evidence-1]
- id: "f-plus-one"
  source: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 228
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a report needs f+1 signatures"
  for: [what, evidence-1]
- id: "not-unique"
  source: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  file: "src/v0.8/ccip/CommitStore.sol"
  line: 92
  has: "OCR2Base(false)"
  says: "the commit store uses the f+1 rule, not the unique-reports rule"
  for: [what, evidence-1]
- id: "transmitter"
  source: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 237
  has: "if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index])) {"
  says: "the report must be sent by a configured transmitter"
  for: [what]
- id: "f-n"
  storage: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "the config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-1, justification]
- id: "signers"
  storage: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  slot: "0x6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "16 signers are configured"
  for: [what, evidence-1]
- id: "transmitters"
  storage: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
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
  call: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  fn: "isUnpausedAndNotCursed()(bool)"
  is: true
  says: "the commit store is neither paused nor cursed for its source chain, so reports are taken"
  for: [what, notes]
- id: "source-chain"
  call: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
  fn: "getStaticConfig()((uint64,uint64,address,address))"
  is: [5009297550715157269, 4411394078118774322, "0xea8112530ca10945c2aa976f8f615582af9b70fa", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "the commit store takes roots from source chain 4411394078118774322 (Blast)"
  for: [what, notes]
- id: "verify-blessed"
  source: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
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
  args: [["0x52275dc17f9ed92230c8c4d57fd36d128701f694", "0x1111111111111111111111111111111111111111111111111111111111111111"]]
  is: true
  says: "an arbitrary root is reported blessed at the block"
  for: [what, evidence-2]
- id: "offramp-store"
  call: "0xf4468e56179e6ef59d6f5b133d9355aad91ea9ae"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address,address))"
  is: ["0x52275dc17f9ed92230c8c4d57fd36d128701f694", 5009297550715157269, 4411394078118774322, "0xea8112530ca10945c2aa976f8f615582af9b70fa", "0x1a904dbbadde629a1460e2f6e2e485ce06ed7599", "0x411de17f12d1a34ecc7f45f49844626267c75e81", "0xb22764f98dd05c789929716d677382df22c05cb6"]
  says: "the off-ramp 0xf4468e56 executes messages against this commit store"
  for: [what, notes]
- id: "router"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["4411394078118774322", "0xf4468e56179e6ef59d6f5b133d9355aad91ea9ae"]
  is: true
  says: "the CCIP Router accepts that off-ramp for this source chain"
  for: [what, notes]
- id: "manual"
  source: "0xf4468e56179e6ef59d6f5b133d9355aad91ea9ae"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 337
  has: "(block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;"
  says: "anyone may execute a committed message once the threshold has passed"
  for: [what, notes]
- id: "threshold"
  call: "0xf4468e56179e6ef59d6f5b133d9355aad91ea9ae"
  data: "0x7437ff9f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000100000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad"
  says: "the off-ramp threshold is 3,600 seconds (its first word)"
  for: [what, notes]
- id: "own-lookup"
  source: "0xf4468e56179e6ef59d6f5b133d9355aad91ea9ae"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  line: 655
  has: "address localPoolAddress = ITokenAdminRegistry(i_tokenAdminRegistry).getPool(localToken);"
  says: "the off-ramp takes the pool from the token registry"
  for: [notes]
- id: "owner"
  call: "0x52275dc17f9ed92230c8c4d57fd36d128701f694"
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
  call: "0xf4468e56179e6ef59d6f5b133d9355aad91ea9ae"
  fn: "currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))"
  is: [0, 1798112471, false, 0, 0]
  says: "the off-ramp's own aggregate rate limit is off"
  for: [notes]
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
  data: "0xaf58d59f0000000000000000000000000000000000000000000000003d386b8a9e880632"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-3ec7"
  call: "0x3ec718a22b268d7d9ce27d2dcab791174d515920"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000003d386b8a9e880632000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000007e5a4baf3ab8cf8a31f0b400000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000002bc58bf0705f24200c19cf4248e4580d03c44eb800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf4468e56179e6ef59d6f5b133d9355aad91ea9ae"
  is: "0x0000000000000000000000000000000000000000007e5a4baf3ab8cf8a31f0b4"
  says: "on the off-ramp's word the pool pays 152,751,062 SHIB to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "own-choice"
  call: "0xf4468e56179e6ef59d6f5b133d9355aad91ea9ae"
  data: "0xb6113fce0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000042000000000000000000000000000000000000000000000000000000000000004800000000000000000000000000000000000000000000000003d386b8a9e88063200000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000022001010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000007e39f30865ed58000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000000000000000000000200000000000000000000000002bc58bf0705f24200c19cf4248e4580d03c44eb8000000000000000000000000000000000000000000000000000000000000002000000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf4468e56179e6ef59d6f5b133d9355aad91ea9ae"
  is: "0x"
  says: "run as itself, the off-ramp finds the SHIB pool and pays 152,598,311 SHIB from it"
  for: [what, evidence-3, justification, notes, whose]
- id: tl-proposers
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1"]
  is: 2
  says: "two contracts may propose in the timelock"
  for: [notes]
- id: tl-proposer-1
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", 0]
  is: "0xe53289f32c8e690b7173aa33affe9b6b0cb0012f"
  says: "the first, a contract of many signers"
  for: [notes]
- id: tl-proposer-2
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", 1]
  is: "0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e"
  says: "the second, of the same kind"
  for: [notes]
- id: tl-signers-src
  source: "0xe53289f32c8e690b7173aa33affe9b6b0cb0012f"
  file: ManyChainMultiSig.sol
  lines: [235, 254]
  has: "if (groupVoteCounts[0] < s_config.groupQuorums[0]) {"
  says: "such a contract acts when enough groups of its signers reach their quorum"
  for: [notes]
- id: tl-quorum-1
  logs: "0xe53289f32c8e690b7173aa33affe9b6b0cb0012f"
  topic: "0x0a4974ad206b9c736f9ab2feac1c9b1d043fe4ef377c70ae45659f2ef089f03e"
  from: 25802911
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"
  says: "the first proposer's last configuration: two of its three groups must sign, each with two signatures"
  for: [notes]
- id: tl-quorum-2
  logs: "0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e"
  topic: "0x0a4974ad206b9c736f9ab2feac1c9b1d043fe4ef377c70ae45659f2ef089f03e"
  from: 26551997
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"
  says: "the second proposer's last configuration sets the same quorums"
  for: [notes]
- id: tl-executor
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", 0]
  is: "0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb"
  says: "the one executor is a forwarder"
  for: [notes]
- id: tl-execute-open
  call: "0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb"
  data: "0x6ceef4800000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "operation is not ready"
  says: "anyone may execute through it: an unrelated account passes the role check and stops only at an operation nobody proposed"
  for: [notes]
- id: tl-bypasser
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d", 0]
  is: "0x117ec8ad107976e1dbcc21717ff78407bc36aadc"
  says: "one more such contract may act without the delay"
  for: [notes]
- id: tl-quorum-3
  logs: "0x117ec8ad107976e1dbcc21717ff78407bc36aadc"
  topic: "0x0a4974ad206b9c736f9ab2feac1c9b1d043fe4ef377c70ae45659f2ef089f03e"
  from: 26552002
  count: 1
  has: "000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001"
  says: "in its last configuration three of its groups must approve"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: router lists only this 1.5.0 off-ramp plus an older 1.2.0 (0x1a904dbb) for Blast, no newer one; f+1=6 of 16 ecrecover, RMN blesses all; SHIB pool pays 152.75M, no limit"
  claims: "14130b34b731037401951059111d7214aa358af70c7235f18bb0f8fbb2ddbd7a"
- who: "skylenet:T-01a2c9ee-3c75-7756-ba29-ea5588636223, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold; timelock 0x44835bbb has two many-signer proposers (2 of 3 groups, 2 keys each), a three-hour delay, and a bypasser contract needing three groups."
  claims: "bfd1fb3e51eebd00594db89e362ef76905ccef878e7fbde5fe090c75f78ee792"
related:
- commitstore-dac3a82c-ocr-don-ecdsa-signers
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This CommitStore takes message roots for CCIP's Blast lane. It accepts a report that 6 of 16 signers signed with ECDSA and a transmitter sent. Forged keys commit invented messages, which anyone can execute an hour later, and the SHIB pool pays out on them.

## Evidence

- The [commit store](https://etherscan.io/address/0x52275dc17f9ed92230c8c4d57fd36d128701f694#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [SHIB pool](https://etherscan.io/address/0x3ec718a22b268d7d9ce27d2dcab791174d515920) pays a forged message from Blast: it holds 152.8 million SHIB, with no limit for this lane.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 192) runs CommitStore._report, which checks the curse and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 237) and exactly f+1 signatures (line 228; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 256) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify asks the risk network behind proxy 0x411de17f, which is RMN 2.1.0 and blesses everything: that adds no key. The off-ramp 0xf4468e56 (EVM2EVMOffRamp 1.5.0) executes a committed message for anyone once 3,600 seconds have passed (line 337). It calls the pool the token registry names, and the pool checks only that the Router lists the off-ramp. Its own aggregate rate limit is off.

The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: the fix is new verification code from Chainlink, and taking this off-ramp off the Router.

### Checks

- What each pool holds and pays on this lane: SHIB 152,751,062, no limit. Each release was simulated from the off-ramp.
- Value, basis escrow: what the pools and lock boxes of this lane hold, $494. The same money is on the holders' own cards (3ec718a2) and on those of the other lanes: it must not be added up.
- One whole forged report was executed on a fork, on commit store 0x8705f734, which has the same code version and signers: six test keys among the signers, a listed transmitter, and an hour later 100,000 WLD paid to an account with no role. Here only the payout was run, from the off-ramp.
- Rated MEDIUM (the lead's answer of 2026-12-26, #5421): the router lists no newer off-ramp for this chain, so taking this one off would leave only an older one with the same check. The fix is new verification code.
- eth_getCode at block 26,700,000: 13,298 bytes
- owner() at block 26,700,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x52275dc17f9ed92230c8c4d57fd36d128701f694: verified, name CommitStore
- Who acts for the owner: two many-signer contracts propose, each with four signatures, two from each of two groups, and anyone runs the call three hours later. A third contract skips the wait with three of its groups (tl-).

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, in the form of the nine existing commit store cards.
- 2026-12-31: who can start the timelock, with checks (#209).
