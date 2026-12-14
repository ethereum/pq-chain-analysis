---
id: commitstore-700b6adc-ocr-don-ecdsa-signers
format: 2
title: "CCIP commit store accepts roots signed by 6 forgeable keys"
status: confirmed
severity: MEDIUM
justification: "Six forged signer keys and one transmitter key release pooled tokens; the fix is new verification code from Chainlink."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x700b6adccfaa4c66638b1ad36bdefe2038794e02"
  name: "CommitStore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x700b6adccfaa4c66638b1ad36bdefe2038794e02#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move commit verification to a post-quantum scheme, or lower the inbound limits of the pools this lane releases from."
evidence_level: source
checks:
- id: ecrecover
  source: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  file: ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each commit report signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: signer-role
  source: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  file: ccip/ocr/OCR2Base.sol
  line: 260
  has: if (oracle.role != Role.Signer) revert UnauthorizedSigner();
  says: each recovered address must be a configured signer
  for:
  - what
  - evidence-1
- id: f-plus-one
  source: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  file: ccip/ocr/OCR2Base.sol
  line: 228
  has: expectedNumSignatures = configInfo.f + 1;
  says: a report needs f+1 signatures
  for:
  - what
  - evidence-1
- id: not-unique
  source: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  file: ccip/CommitStore.sol
  line: 92
  has: OCR2Base(false)
  says: the commit store uses the f+1 rule, not the unique-reports rule
  for:
  - what
  - evidence-1
- id: transmitter
  source: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  file: ccip/ocr/OCR2Base.sol
  line: 237
  has: if (!(transmitter.role == Role.Transmitter && msg.sender == s_transmitters[transmitter.index])) {
  says: the report must be sent by a configured transmitter
  for:
  - what
- id: f-n
  storage: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000001005'
  says: the config holds f = 5 and n = 16, so 6 of 16 signers sign a report
  for:
  - what
  - evidence-1
  - justification
- id: signers
  storage: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: 16 signers are configured
  for:
  - what
  - evidence-1
- id: transmitters
  storage: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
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
  call: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  fn: isUnpausedAndNotCursed()(bool)
  is: true
  says: the commit store is neither paused nor cursed for its source chain, so reports are taken
  for:
  - what
  - notes
- id: source-chain
  call: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  fn: getStaticConfig()((uint64,uint64,address,address))
  is:
  - 5009297550715157269
  - 3461204551265785888
  - '0x288ad43143e135c4e350b23162c538e83ff1fcf5'
  - '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the commit store takes roots from source chain 3461204551265785888 and asks the risk network proxy 0x411de17f
  for:
  - what
  - notes
- id: verify-blessed
  source: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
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
  - - '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
    - '0x1111111111111111111111111111111111111111111111111111111111111111'
  is: true
  says: an arbitrary root is reported blessed at the block
  for:
  - what
  - evidence-2
- id: not-paused
  call: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  fn: paused()(bool)
  is: false
  says: the commit store is not paused
  for:
  - notes
- id: offramp-store
  call: '0x0f1b1a46adeadf3c0d583ac86f40bc9e0b2e4ba2'
  fn: getStaticConfig()((address,uint64,uint64,address,address,address,address))
  is:
  - '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
  - 5009297550715157269
  - 3461204551265785888
  - '0x288ad43143e135c4e350b23162c538e83ff1fcf5'
  - '0x0000000000000000000000000000000000000000'
  - '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  - '0xb22764f98dd05c789929716d677382df22c05cb6'
  says: the off-ramp 0x0f1b1a46 executes messages against this commit store
  for:
  - what
  - notes
- id: router
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '3461204551265785888'
  - '0x0f1b1a46adeadf3c0d583ac86f40bc9e0b2e4ba2'
  is: true
  says: the CCIP Router accepts that off-ramp for this source chain
  for:
  - what
  - notes
- id: manual
  source: '0x0f1b1a46adeadf3c0d583ac86f40bc9e0b2e4ba2'
  file: ccip/offRamp/EVM2EVMOffRamp.sol
  line: 337
  has: (block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;
  says: anyone may execute a committed message once the threshold has passed
  for:
  - what
  - notes
- id: threshold
  call: '0x0f1b1a46adeadf3c0d583ac86f40bc9e0b2e4ba2'
  data: '0x7437ff9f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000100000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000008c9b2efb7c64c394119270bfece7f54763b958ad'
  says: the off-ramp threshold is 3,600 seconds (its first word)
  for:
  - what
  - notes
- id: owner
  call: '0x700b6adccfaa4c66638b1ad36bdefe2038794e02'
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
- id: pool1-balance
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06179f7c1be40863405f374e7f5f8806c728660a'
  is: '129974152252189363715141294'
  says: the GHO pool holds about 129,974,152 GHO
  for:
  - what
  - evidence-3
- id: pool1-registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  is: '0x06179f7c1be40863405f374e7f5f8806c728660a'
  says: the token admin registry the off-ramp uses names that pool for GHO
  for:
  - what
  - evidence-3
- id: pool1-limit
  call: '0x06179f7c1be40863405f374e7f5f8806c728660a'
  fn: getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))
  args:
  - '3461204551265785888'
  is:
  - 5000000000000000000000000
  - 1796787563
  - true
  - 5000000000000000000000000
  - 1000000000000000000000
  says: its inbound limit for this chain is on, with tokens now available
  for:
  - evidence-3
  - notes
- id: pool1-chain
  call: '0x06179f7c1be40863405f374e7f5f8806c728660a'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '3461204551265785888'
  is: true
  says: that pool supports this source chain, so it releases on a message from this lane
  for:
  - what
  - evidence-3
- id: pool2-balance
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  is: '12085104881037789794714'
  says: the rsETH pool holds about 12,085 rsETH
  for:
  - notes
- id: pool2-registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  is: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  says: the token admin registry the off-ramp uses names that pool for rsETH
  for:
  - notes
- id: pool2-limit
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: getCurrentInboundRateLimiterState(uint64)((uint128,uint32,bool,uint128,uint128))
  args:
  - '3461204551265785888'
  is:
  - 300000000000000000000
  - 1796787563
  - true
  - 300000000000000000000
  - 3472222222222222
  says: its inbound limit for this chain is on, with tokens now available
  for:
  - notes
- id: offramp-limit
  call: '0x0f1b1a46adeadf3c0d583ac86f40bc9e0b2e4ba2'
  fn: currentRateLimiterState()((uint128,uint32,bool,uint128,uint128))
  is:
  - 0
  - 1796787563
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
  claims: "a57a5384d6d3689103074e9d36edd801de978d1ae7062d248b475581de8905cf"
related:
- commitstore-e4167750-ocr-don-ecdsa-signers
- commitstore-700b6adc-rotate-signer-before-migrating
- upgradeablelockreleasetokenpool-06179f7c-ccip-commit-signers
---

## What happens

This CommitStore takes CCIP message roots from chain 3461204551265785888. It accepts a report when 6 of 16 signers sign with ECDSA and a transmitter sends it; its risk network blesses every root. Forged keys commit invented messages anyone executes an hour later, paying out GHO from its pool.

## Evidence

- The [commit store](https://etherscan.io/address/0x700b6adccfaa4c66638b1ad36bdefe2038794e02#code) recovers each report signature with ecrecover and needs f+1 of them: 6 of its 16 signers.
- Its [risk network](https://etherscan.io/address/0x0b047953451a207743fb62541b21199b95190602#code) answers every blessing query with true, so no second check applies.
- The [GHO pool](https://etherscan.io/address/0x06179f7c1be40863405f374e7f5f8806c728660a) holds about 129,974,152 GHO, and up to 5,000,000 GHO may leave on this chain now.

## Reviewer notes

### Mechanism

Path: OCR2Base.transmit (line 192) runs CommitStore._report, which checks the curse and stores the root with a timestamp, then requires a configured transmitter as msg.sender (line 237) and exactly f+1 signatures (line 228; the commit store uses OCR2Base(false)), each recovered with ecrecover (line 256) to a distinct configured signer. At the block f = 5 and n = 16, so 6 signer keys and 1 transmitter key, 7 in all, commit any root. CommitStore.verify returns a root's timestamp only if isBlessed, but the risk network behind proxy 0x411de17f is RMN 2.1.0, whose isBlessed is pure and returns true: the blessing adds no key. The off-ramp 0x0f1b1a46 (EVM2EVMOffRamp 1.5.0) executes a committed message manually for anyone once 3,600 seconds have passed (line 337), so no execution key is needed; it calls the pool the token admin registry names, and the pool checks only that the Router lists the off-ramp. Its own aggregate rate limit is off. All 65 commit stores behind the Router's 1.2 and 1.5 off-ramps share these 16 signers and 16 transmitters, so the same 7 keys open every such lane. The owner, timelock 0x44835bbb (three-hour delay), can set new signers and transmitters, but every report is still checked with ECDSA: the fix is new verification code from Chainlink.

### Checks

- Header facts: this address alone, at block 26,590,000.
- Signers and transmitters read from storage slots 6 and 7 (arrays of 16) at the block; the signer sets of all 65 commit stores were compared and are equal.
- Pools on this chain other than the first: rsETH 0x55e5a21b.
- Rated MEDIUM like contract commitstore-e4167750: the fix needs new verification code, not a setting.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: confirmed MEDIUM by a second reader; checks added for the pool's support of this chain and for the curse state.
