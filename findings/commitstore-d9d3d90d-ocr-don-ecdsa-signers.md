---
id: commitstore-d9d3d90d-ocr-don-ecdsa-signers
format: 2
title: "CCIP commit store accepts roots signed by 6 forgeable keys"
status: confirmed
severity: MEDIUM
justification: "Six forged signer keys and one transmitter key release pooled tokens; the fix is new verification code from Chainlink."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd9d3d90d729f50794741da7a2d54d8b12dc3da72"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd9d3d90d729f50794741da7a2d54d8b12dc3da72#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 151974016
  whose: users
  basis: escrow
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Move commit verification to a post-quantum scheme, or lower the inbound limits of the pools this lane releases from."
evidence_level: executed
checks:
- id: ecrecover
  source: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  file: ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each commit report signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: signer-role
  source: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  file: ccip/ocr/OCR2Base.sol
  line: 260
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  says: each recovered address must be a configured signer
  for:
  - what
  - evidence-1
- id: f-plus-one
  source: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  file: ccip/ocr/OCR2Base.sol
  line: 228
  has: expectedNumSignatures = configInfo.f + 1;
  says: a report needs f+1 signatures
  for:
  - what
  - evidence-1
- id: not-unique
  source: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  file: ccip/CommitStore.sol
  line: 92
  has: OCR2Base(false)
  says: the commit store uses the f+1 rule, not the unique-reports rule
  for:
  - what
  - evidence-1
- id: transmitter
  source: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  file: ccip/ocr/OCR2Base.sol
  line: 237
  has: if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index])) {
  says: the report must be sent by a configured transmitter
  for:
  - what
- id: f-n
  storage: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000001005'
  says: the config holds f = 5 and n = 16, so 6 of 16 signers sign a report
  for:
  - what
  - evidence-1
  - justification
- id: signers
  storage: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: 16 signers are configured
  for:
  - what
  - evidence-1
- id: transmitters
  storage: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: 16 transmitters are configured
  for:
  - what
- id: signer-eoa
  code: '0x08eaee68e44caae09aa94367181470d92946310e'
  is: empty
  says: a configured signer, 0x08eaee68, is an account without code
  for:
  - notes
- id: live
  call: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  fn: isUnpausedAndNotCursed()(bool)
  is: true
  says: the commit store is neither paused nor cursed for its source chain, so reports are taken
  for:
  - what
  - notes
- id: source-chain
  call: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  fn: getStaticConfig()((uint64,uint64,address,address))
  is:
  - 5009297550715157269
  - 3016212468291539606
  - '0x2ee6d394a244bc38b8cffff6b7bc72d68c5f1bc5'
  - '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the commit store takes roots from source chain 3016212468291539606 and asks the risk network proxy 0x411de17f
  for:
  - what
  - notes
- id: verify-blessed
  source: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  file: ccip/CommitStore.sol
  line: 178
  has: if (!isBlessed(root)) {
  says: a root counts only if the risk network blesses it
  for:
  - evidence-2
  - notes
- id: arm
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: getARM()(address)
  is: '0x0b047953451a207743fb62541b21199b95190602'
  says: the risk network proxy points at 0x0b047953
  for:
  - evidence-2
- id: always-blessed
  source: '0x0b047953451a207743fb62541b21199b95190602'
  file: RMN.sol
  lines:
  - 133
  - 137
  has: external pure override returns (bool) { return true; }
  says: that risk network answers every blessing query with true
  for:
  - what
  - evidence-2
  - justification
- id: blessed-now
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isBlessed((address,bytes32))(bool)
  args:
  - - '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
    - '0x1111111111111111111111111111111111111111111111111111111111111111'
  is: true
  says: an arbitrary root is reported blessed at the block
  for:
  - what
  - evidence-2
- id: not-paused
  call: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  fn: paused()(bool)
  is: false
  says: the commit store is not paused
  for:
  - notes
- id: offramp-store
  call: '0x3c672f0f9e73cb7984a5ab486c7839f84c8edc09'
  fn: getStaticConfig()((address,uint64,uint64,address,address,address,address))
  is:
  - '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  - 5009297550715157269
  - 3016212468291539606
  - '0x2ee6d394a244bc38b8cffff6b7bc72d68c5f1bc5'
  - '0x0000000000000000000000000000000000000000'
  - '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  - '0xb22764f98dd05c789929716d677382df22c05cb6'
  says: the off-ramp 0x3c672f0f executes messages against this commit store
  for:
  - what
  - notes
- id: router
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '3016212468291539606'
  - '0x3c672f0f9e73cb7984a5ab486c7839f84c8edc09'
  is: true
  says: the CCIP Router accepts that off-ramp for this source chain
  for:
  - what
  - notes
- id: manual
  source: '0x3c672f0f9e73cb7984a5ab486c7839f84c8edc09'
  file: ccip/offRamp/EVM2EVMOffRamp.sol
  line: 337
  has: (block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;
  says: anyone may execute a committed message once the threshold has passed
  for:
  - what
  - notes
- id: threshold
  call: '0x3c672f0f9e73cb7984a5ab486c7839f84c8edc09'
  data: '0x7437ff9f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000100000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad'
  says: the off-ramp threshold is 3,600 seconds (its first word)
  for:
  - what
  - notes
- id: owner
  call: '0xd9d3d90d729f50794741da7a2d54d8b12dc3da72'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner is 0x44835bbb, which sets signers and transmitters
  for:
  - action
  - notes
- id: owner-delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: 10800
  says: the owner is a timelock with a three-hour minimum delay
  for:
  - notes
- id: offramp-limit
  call: '0x3c672f0f9e73cb7984a5ab486c7839f84c8edc09'
  fn: currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))
  is:
  - 0
  - 1798112471
  - false
  - 0
  - 0
  says: the off-ramp's own aggregate rate limit is off
  for:
  - notes
- id: rmn-version
  call: '0x0b047953451a207743fb62541b21199b95190602'
  fn: typeAndVersion()(string)
  is: RMN 2.1.0
  says: the risk network is RMN 2.1.0
  for:
  - notes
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
  data: "0xaf58d59f00000000000000000000000000000000000000000000000029dbbd42639f1296"
  is: "0x0000000000000000000000000000000000000000000422ca8b0a00a425000000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000000000000000000000000003635c9adc5dea00000"
  says: "its limit for that chain lets out 5,000,000 GHO now and refills 86,400,000 a day"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-0617"
  call: "0x06179f7c1be40863405f374e7f5f8806c728660a"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000029dbbd42639f1296000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000422ca8b0a00a42500000000000000000000000000000040d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a5ba213867e175a182a5dd6a9193c6158738105a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3c672f0f9e73cb7984a5ab486c7839f84c8edc09"
  is: "0x0000000000000000000000000000000000000000000422ca8b0a00a425000000"
  says: "on the off-ramp's word the pool pays 5,000,000 GHO to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "held-36a7"
  call: "0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"]
  is: 20902661511034577446692059
  says: "the USD1 pool holds 20,902,662 USD1"
  for: [what, evidence-3, justification, notes, whose]
- id: "registry-36a7"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"]
  is: "0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"
  says: "the token registry names that pool for USD1"
  for: [notes]
- id: "limit-36a7"
  call: "0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000029dbbd42639f1296"
  is: "0x000000000000000000000000000000000000000000074778f4b571c4c0000000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000074778f4b571c4c00000000000000000000000000000000000000000000000000000057c6e9fd1c5880000"
  says: "its limit for that chain lets out 8,800,000 USD1 now and refills 8,743,680 a day"
  for: [what, evidence-3, justification, notes, whose]
- id: "release-36a7"
  call: "0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000029dbbd42639f1296000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000074778f4b571c4c00000000000000000000000000000008d0d000ee44948fc98c9b98a4fa4921476f08b0d0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000500e140ccb4ca279acf585cc53c4613a7d7bcf2700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3c672f0f9e73cb7984a5ab486c7839f84c8edc09"
  is: "0x000000000000000000000000000000000000000000074778f4b571c4c0000000"
  says: "on the off-ramp's word the pool pays 8,800,000 USD1 to an account it names"
  for: [what, evidence-3, justification, notes, whose]
- id: "held-1b74"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1b7492c3bd23a4adb448710e4275ff14a5288932"]
  is: 317696891154022012738809
  says: "the LINK pool holds 317,697 LINK"
  for: [what, notes, whose]
- id: "registry-1b74"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x514910771af9ca656af840dff83e8264ecf986ca"]
  is: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  says: "the token registry names that pool for LINK"
  for: [notes]
- id: "limit-1b74"
  call: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000029dbbd42639f1296"
  is: "0x000000000000000000000000000000000000000000000ba58e545582d4800000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000ba58e545582d4800000000000000000000000000000000000000000000000000000d3e2d51b4eaa0800"
  says: "its limit for that chain lets out 55,000 LINK now and refills 1,319,155 a day"
  for: [notes]
- id: "release-1b74"
  call: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000029dbbd42639f1296000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000ba58e545582d4800000000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000060a4bbdae9580a3e61ca42a7d6e6d9c8276fb4bb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3c672f0f9e73cb7984a5ab486c7839f84c8edc09"
  is: "0x000000000000000000000000000000000000000000000ba58e545582d4800000"
  says: "on the off-ramp's word the pool pays 55,000 LINK to an account it names"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a272a2-f258-70fc-b7c1-ca813ab10d10, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6-of-16 ecrecover (OCR2Base 228-260), RMN 2.1.0 isBlessed pure true, off-ramp manual exec after 3,600 s and a pool supporting the chain settle every claim"
  claims: "5bbbf6be25efc38be4a3a6005edf44da221a770399b51219dbf083331885a1c5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6-of-16 ecrecover quorum, RMN blessing always true, off-ramp manual execution open to anyone, and each pool's release simulated from the listed off-ramp settle every claim; the value sums those pools"
  claims: "cc9264ac6a465ae534e516a14c5ab87e27d60ce4bd8ffd25bc3f7445c1948ec7"
related:
- commitstore-e4167750-ocr-don-ecdsa-signers
- commitstore-d9d3d90d-rotate-signer-before-migrating
- hybridwithexternalmintertokenpool-36a72ed0-ccip-commit-signers
---

## What happens

This CommitStore takes message roots for CCIP's X Layer lane, in reports that 6 of 16 signers sign with ECDSA and a transmitter sends. Forged keys let anyone run invented messages an hour later. They pay $14 million at once and $111 million in a day, from shared token pools holding $152 million.

## Evidence

- The [commit store](https://etherscan.io/address/0xd9d3d90d729f50794741da7a2d54d8b12dc3da72#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [GHO pool](https://etherscan.io/address/0x06179f7c1be40863405f374e7f5f8806c728660a) pays a forged message from X Layer: it holds 128.6 million GHO, with a limit of 5.0 million at once and 86.4 million a day.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 192) runs CommitStore._report, which checks the curse and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 237) and exactly f+1 signatures (line 228; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 256) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify returns a root's timestamp only if isBlessed, but the risk network behind proxy 0x411de17f is RMN 2.1.0, whose isBlessed is pure and returns true: the blessing adds no key. The off-ramp 0x3c672f0f (EVM2EVMOffRamp 1.5.0) executes a committed message manually for anyone once 3,600 seconds have passed (line 337), so no execution key is needed; it calls the pool the token admin registry names, and the pool checks only that the Router lists the off-ramp. Its own aggregate rate limit is off. All 65 commit stores behind the Router's 1.2 and 1.5 off-ramps share these 16 signers and 16 transmitters, so the same 7 keys open every such lane. The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: the fix is new verification code from Chainlink.

### Checks

- Header facts: this address alone, at block 26,700,000. It holds nothing itself; the value is what the pools this lane reaches hold, $151,974,016, by basis `escrow`.
- What each pool holds and pays on this lane: GHO 128,634,224, 5,000,000 now and 86,400,000 a day; USD1 20,902,662, 8,800,000 now and 8,743,680 a day; LINK 317,697, 55,000 now and 1,319,155 a day. Each release was simulated from the off-ramp.
- At block 26,700,000, by those limits, forged messages on this lane pay $14.2 million at once and $111.4 million in the first 24 hours: for each pool, its balance, or its limit plus a day's refill if that is less.
- The same money is on the holders' own cards (06179f7c, 36a72ed0, 1b7492c3) and on those of the other lanes: several stores draw on the same pools, so neither the value nor these amounts may be added up.
- Signers and transmitters are read from storage slots 6 and 7 (16 each). All 65 commit stores in use share them.
- Rated MEDIUM: the fix needs new verification code, not a setting.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: confirmed MEDIUM by a second reader; checks added for the pool's support of this chain and for the curse state.
- 2026-12-25: value moved from $0 to what the pools of this lane hold (`escrow`), read at block 26,700,000; releases simulated.
- 2026-12-26: payout per lane stated (at once and in a day); a whole forged report run on a fork.
