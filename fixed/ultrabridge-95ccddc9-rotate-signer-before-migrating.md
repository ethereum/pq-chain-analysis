---
id: ultrabridge-95ccddc9-rotate-signer-before-migrating
format: 2
title: Ultra bridge payouts stall if a validator moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a validator moves its account to real code, and the owner can replace the validator
  set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  name: UltraBridge
  project: ultra
  code: verified
  code_url: https://etherscan.io/address/0xd21d15751ca9df6813ac5fb1ff366f05a28fda27#code
  proxy_of: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  copies: 1
  upgradeable: 'yes'
  admin: '0x766f4ed9213583d68f9a528f8dd13a4a34e66272'
value:
  usd: 3026
  whose: users
  basis: held
activity: {}
impact: liveness
action: Rotate the validator set (setValidatorSchedule) before any validator's account takes real code; a migrated
  key stops counting.
evidence_level: source
checks:
- id: recover
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  line: 765
  has: address signer = ECDSA.recover(dataHash, signatures[i]);
  says: each payout signature is recovered by the ECDSA precompile, not asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: validator-match
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  line: 766
  has: if (!_isValidator(signer, schedule.validators)) revert InvalidSigner();
  says: a recovered signature counts only if its address is in the schedule's stored validator list
  for:
  - evidence-1
- id: threshold
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  line: 776
  has: if (validSignatures < schedule.threshold) revert InsufficientSignatures();
  says: a claim needs at least the schedule's threshold of valid signatures
  for:
  - evidence-1
  - what
- id: siglen
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  line: 763
  has: if (signatures[i].length != ECDSA_SIGNATURE_LENGTH) revert InvalidSignatureLength();
  says: only 65-byte ECDSA signatures are accepted
  for:
  - notes
- id: active-schedule
  call: '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  fn: getValidatorSchedule(uint64)((address[],uint64,uint256))
  args:
  - 5
  is:
  - - '0x95e6bda545fc7f41ea563b376472a5c61701c9a7'
    - '0xbabeface6072cac7add7c90d5fee76020ee7e796'
  - 2
  - 1784610000
  says: 'the schedule in force at the block is version 5: two validators, threshold 2, so both must sign'
  for:
  - what
- id: block-time
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time, after schedule 5 started, so version 5 is in force
  for:
  - what
- id: schedule-rule
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  lines:
  - 894
  - 902
  has: if(validatorSchedules[i].startTime <= timestamp) {
  says: the newest schedule whose start time has passed is the one in force
  for:
  - what
- id: schedule-store
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  lines:
  - 618
  - 622
  has: validatorSchedules[scheduleVersion] = ValidatorSchedule({
  says: each schedule and its validator list are stored in the contract
  for:
  - what
- id: rotate
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  line: 576
  has: function setValidatorSchedule(ValidatorSchedule calldata validatorSchedule) external onlyOwner {
  says: the owner replaces the validator list by setting a new schedule
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  fn: owner()(address)
  is: '0x766f4ed9213583d68f9a528f8dd13a4a34e66272'
  says: the owner that can set schedules
  for:
  - action
  - evidence-2
  - what
- id: owner-safe
  call: '0x766f4ed9213583d68f9a528f8dd13a4a34e66272'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner answers the Gnosis Safe version, so it is a Safe multisig
  for:
  - evidence-2
- id: owner-quorum
  call: '0x766f4ed9213583d68f9a528f8dd13a4a34e66272'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two of its owners' signatures to act
  for:
  - notes
- id: owner-owners
  call: '0x766f4ed9213583d68f9a528f8dd13a4a34e66272'
  fn: getOwners()(address[])
  is:
  - '0xCaFebaBeE38C92d2E949380C7209022B52F4eA28'
  - '0xEc89e6081483fcEe88d76E9a51706582b65CC088'
  - '0xaE98fbBF27715a5599F510d131590D89d522d444'
  - '0xcad2E8953eD5f33A4FE1D001597A24e1B825f896'
  says: the owner Safe has four owners
  for:
  - notes
- id: owner-live
  call: '0x766f4ed9213583d68f9a528f8dd13a4a34e66272'
  fn: nonce()(uint256)
  is: 9
  says: the owner Safe has executed 9 transactions, so it can act
  for:
  - action
  - evidence-2
  - justification
  - what
- id: schedules
  call: '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  fn: scheduleVersion()(uint64)
  is: 5
  says: five schedules have been set, so the set has been replaced four times
  for:
  - evidence-2
- id: owner-older
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  lines:
  - 749
  - 752
  has: (msg.sender != owner() || data.schedule_id > activeScheduleId)
  says: only the owner may submit a claim against an older schedule
  for:
  - notes
- id: not-paused
  call: '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: deposits
  call: '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  fn: evm2UltraCounter()(uint64)
  is: 28
  says: 28 deposits have been made through the bridge
  for:
  - whose
- id: settled
  logs: '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  topic: '0xd708275d6d76fd2a412ace1df9d98e984b1d9cab029334626a7b03400dd65e21'
  from: 26300000
  min: 1
  says: a payout settled in the weeks before the block
  for:
  - evidence-3
  - what
- id: claim-tx
  tx: '0x5f2aad363b276b6039054c17053ca757987b0ba72d37697ac0ce05e8b5c62e58'
  to: '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  ok: true
  says: the most recent payout, claimed by its recipient about nine days before the block
  for:
  - evidence-3
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  is: 3029364000
  says: the USDT the bridge holds
  for:
  - evidence-3
  - what
  - whose
- id: uos-held
  call: '0xd13c7342e1ef687c5ad21b27c2b65d772cab5c8c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95ccddc90266f5a31732efef6ab69baf53a54e50'
  is: 88910038
  says: the UOS the bridge holds, an unpriced token beside the USDT
  for:
  - evidence-3
  - what
  - whose
- id: custody
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  line: 675
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), bridgingAmount);
  says: deposits are pulled from users into the bridge and held there
  for:
  - what
  - whose
- id: payout
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  lines:
  - 779
  - 783
  has: IERC20(data.evm_token_address).safeTransfer(data.evm_receiving_address, data.evm_amount);
  says: a claim pays the held token to the receiving address, or mints it
  for:
  - what
  - whose
- id: precompile
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the plain precompile call, with all gas forwarded
  for:
  - notes
- id: validator1-code
  code: '0x95e6bda545fc7f41ea563b376472a5c61701c9a7'
  is: empty
  says: validator 1 of the active schedule holds no code at the block
  for:
  - notes
- id: validator2-code
  code: '0xbabeface6072cac7add7c90d5fee76020ee7e796'
  is: empty
  says: validator 2 of the active schedule holds no code at the block
  for:
  - notes
- id: impl-lock
  source: '0xd21d15751ca9df6813ac5fb1ff366f05a28fda27'
  file: contracts/UltraBridge.sol
  line: 408
  has: _disableInitializers();
  says: the implementation's constructor locked its own initialization
  for:
  - notes
- id: project
  ref: https://github.com/ultraio/docs-blockchain/blob/a4360f782743731f794ddcc44f7e88d2d45b1bdd/docs/tutorials/ultra-bridge/index.md
  says: Ultra's own documentation names this address its mainnet bridge on Ethereum
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95ccddc9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UltraBridge (UUPS proxy 0x95ccddc9 of verified implementation 0xd21d1575) pays Ultra-to-EVM claims
    only on ECDSA signatures from its stored validator schedule: at the block schedule version 5 is in force with
    two validators, both EOAs, and a 2-of-2 threshold, so one validator whose account takes real code blocks all
    payouts; deposits take no signature and keep working. The owner, a live 2-of-4 Safe (nonce 9), has replaced
    the schedule four times and setValidatorSchedule takes effect at once, so the fix is live; the owner can also
    settle against an older schedule or through fix2EVM. The last claim was about nine days before the block; the
    bridge holds 3,029.36 USDT plus 8,891.00 UOS (unpriced, outside the priced figure), users'' bridged funds. No
    ERC-1271 fallback (65-byte ECDSA only) and no fixed gas (the last claim sent a 500,000 limit). Migration notice,
    PQ-17, INFORMATIONAL down from the study''s LOW: the refuter checked the PQ-15 boundary and the signature is
    checked and paid in the same call, which patterns.md''s exclusion places under PQ-17. Fix: rotate the validator
    set before any validator''s account takes code. Corrections: none; the refuter agreed on every part.'
- who: "reader-30"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source lines show the ECDSA-only 2-of-2 validator path, the schedule store and the owner-only setter; schedule 5 with two code-less validators is in force at the block."
  claims: "877c0e2a6445b91d3f6d3df310a655a84b6e5bdecaa0b608728318f1290661f9"
related: []
---

## What happens

Payouts of bridged tokens need ECDSA signatures from the bridge's stored validators; at the block, two are listed and both must sign. A validator that moves its account to real code stops counting; payouts stall until the owner sets a replacement schedule. The bridge is live and holds users' funds.

## Evidence

- The [verified source](https://etherscan.io/address/0xd21d15751ca9df6813ac5fb1ff366f05a28fda27#code) recovers each signature with ECDSA, requires a stored validator, and needs the threshold met.
- The owner [sets the validator schedule](https://etherscan.io/address/0xd21d15751ca9df6813ac5fb1ff366f05a28fda27#code) and has replaced the set four times; it is a live multisig.
- A user [claimed a payout](https://etherscan.io/tx/0x5f2aad363b276b6039054c17053ca757987b0ba72d37697ac0ce05e8b5c62e58) about nine days before the block; the bridge holds 3,029 USDT and 8,891 UOS.

## Reviewer notes

### Mechanism

claim2EVM (lines 716-806) decodes a 163-byte message, rejects a claimed counter, and requires the message's schedule_id to be the schedule in force - the newest whose startTime has passed (lines 894-902) - unless the owner submits an older one (lines 749-752). It recovers each 65-byte signature with ECDSA (line 765; the ecrecover precompile, ECDSA.sol line 148), requires every recovered address to be in that schedule's stored validator list (line 766), and needs validSignatures >= threshold (line 776), then pays the token to the message's receiving address. At block 26,438,999 the schedule in force is version 5: validators 0x95e6bda545fc7f41ea563b376472a5c61701c9a7 and 0xbabeface6072cac7add7c90d5fee76020ee7e796, threshold 2, so both must sign; both hold no code at the block. setValidatorSchedule (line 576, onlyOwner) writes a new schedule; the owner is a Gnosis Safe 1.4.1 (four owners, threshold 2, nonce 9) that has set five schedules. Under EIP-8151 a recovery whose recovered account holds real code returns nothing, ECDSA.recover reverts, and the claim fails unless that signature is dropped; with two-of-two, dropping either validator leaves the threshold unmeetable until a new schedule is set, and the user's pending payout (the held USDT and UOS) waits. fix2EVM (owner) marks a counter settled without paying; swap2Ultra takes no signatures and keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: the claim accepts only 65-byte signatures recovered by the precompile (lines 763, 765); nothing else is asked.
- Ruled out: the implementation 0xd21d15751ca9df6813ac5fb1ff366f05a28fda27 is not used alone: its constructor locked its own initialization (line 408); this card is the proxy's state, and the row's copies count is 1.
- Ruled out: a fixed gas amount at the precompile: none - the recovery is a plain ecrecover call with all gas forwarded (ECDSA.sol line 148); the dossier's scan tables list no replay of this address, and the most recent claim set its own 500,000 gas limit for two recoveries.
- Ruled out: a signature another party already holds and acts on before this contract counts it: the validators' signature only ever counts here, when a claim is submitted, so this stays a notice about the stored key.
- Ruled out: a direct payout path without signatures: none - swap2Ultra only deposits; fix2EVM is owner-only and pays nobody.
- Ruled out: key state: five schedules have been set and version 5 is in force at the block; both active validators hold no code; the bridge is not paused and a payout settled about nine days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
