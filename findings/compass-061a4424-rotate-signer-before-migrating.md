---
id: compass-061a4424-rotate-signer-before-migrating
format: 2
title: Compass bridge stops if its largest validator moves to real code first
status: confirmed
severity: CRITICAL
justification: Breaks only if validators move to real code unreplaced; a new set needs the current set's signatures.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  name: Compass
  code: verified
  code_url: https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Sign a new set with update_valset that leaves a validator out before that validator's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  line: 171
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: a signature counts when ecrecover returns the listed validator's address; there is no other test
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 179
  - 186
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: each signature must come from the validator at its place in the set; one with v = 0 is skipped and adds
    no power
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  line: 17
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530 # 2/3 of 2^32'
  says: the power that must sign is two thirds of 2^32
  for:
  - evidence-1
  - evidence-2
  - what
- id: power
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  line: 163
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: less than the threshold reverts
  for:
  - evidence-1
  - justification
  - what
- id: batch
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 289
  - 306
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_batch sends the tokens out after the validators' signatures pass; it has no check of the caller
  for:
  - what
  - whose
- id: logic
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 254
  - 268
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_logic_call makes any call from the bridge after the validators' signatures pass; it has no check
    of the caller
  for:
  - notes
- id: rotate
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 225
  - 247
  has: self.check_validator_signatures(consensus, args_hash)
  says: update_valset stores a new set after the current set's signatures pass
  for:
  - action
  - evidence-3
  - justification
  - what
- id: anyone
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  line: 221
  has: '# Anyone can call this function, but they must supply valid signatures'
  says: the code states that anyone may send update_valset with the current set's signatures
  for:
  - evidence-3
  - what
- id: deposit
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 282
  - 287
  has: ERC20(token).transferFrom(msg.sender, self, amount
  says: users send their tokens into the bridge
  for:
  - whose
- id: checkpoint
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_checkpoint()(bytes32)
  is: '0x4a11dce86ee7f8f1eea675cf87764d94e5e503597f0c684eb56f98b500169528'
  says: the hash of the validator set in force
  for:
  - evidence-2
- id: setid
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_valset_id()(uint256)
  is: '44'
  says: the set in force is number 44
  for:
  - evidence-2
- id: set
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  data: '0x14fe978f00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000a4b0fdd93a1c10be92484dc067d34c627246ca570000000000000000000000007e24006be85dbef1d8bfba862cc9af9f269d35af000000000000000000000000f5cd951e42ba1427b2e24af960b32a878c0614ba00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000057a1eac40000000000000000000000000000000000000000000000000000000055079b7700000000000000000000000000000000000000000000000000000000535679c400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient Power
  says: the set of 1470229188, 1426561911 and 1398176196 power is the stored one; an unsigned batch stops only at
    the power check
  for:
  - evidence-2
  - what
- id: update
  tx: '0x6b0f17ee8327c92cc84289507c295ddc180b64c5645e2547664ad55a06d6309f'
  to: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  ok: true
  says: the transaction that installed set 44
  for:
  - evidence-2
- id: updatelog
  logs: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  topic: '0xb7ca5e46e360950244488bf096bf742a1f63183cf1ee5b3b0c53045b6247bf5b'
  from: 20891709
  to: 20891709
  has: '0x4a11dce86ee7f8f1eea675cf87764d94e5e503597f0c684eb56f98b500169528'
  count: 1
  says: that block's ValsetUpdated event carries the stored checkpoint
  for:
  - evidence-2
- id: nonce
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_gravity_nonce()(uint256)
  is: '0'
  says: the counter that each token deposit and each batch raises is 0
  for:
  - what
- id: noncein
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 276
  - 277
  has: self.last_gravity_nonce = _nonce
  says: a token deposit raises the counter
  for:
  - what
- id: nonceout
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 307
  - 308
  has: self.last_gravity_nonce = _nonce
  says: a batch raises the counter
  for:
  - what
- id: nonce0
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_gravity_nonce()(uint256)
  is: '0'
  says: the counter was 0 at deployment
  at: 20728261
  for:
  - what
- id: events
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_event_id()(uint256)
  is: '1'
  says: one event is counted since deployment
  for:
  - notes
- id: events0
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_event_id()(uint256)
  is: '0'
  says: the event counter was 0 at deployment
  at: 20728261
  for:
  - notes
- id: feemgr
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: FEE_MANAGER()(address)
  is: '0xf62d5ab8bb6378238c3e67e468809081ad8b77dd'
  says: the fee manager the bridge calls
  for:
  - notes
- id: wired
  call: '0xf62d5ab8bb6378238c3e67e468809081ad8b77dd'
  fn: compass()(address)
  is: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  says: the fee manager names this address as its bridge
  for:
  - notes
- id: val1
  code: '0xa4b0fdd93a1c10be92484dc067d34c627246ca57'
  is: empty
  says: validator 0xa4b0fdd93a1c10be92484dc067d34c627246ca57 has no code
  for:
  - notes
- id: val2
  code: '0x7e24006be85dbef1d8bfba862cc9af9f269d35af'
  is: empty
  says: validator 0x7e24006be85dbef1d8bfba862cc9af9f269d35af has no code
  for:
  - notes
- id: val3
  code: '0xf5cd951e42ba1427b2e24af960b32a878c0614ba'
  is: empty
  says: validator 0xf5cd951e42ba1427b2e24af960b32a878c0614ba has no code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-061a4424, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to rotate-signer-before-migrating (same pattern): Compass, a Gravity-style bridge, takes payouts
    only with ECDSA signatures of two thirds of its validators'' power, anyone sends them, and only update_valset,
    signed by the current set, replaces the set: unfixed third-party (the owner''s ruling of 2026-12-19). One validator
    of three is needed for every quorum. PQ-17 INFORMATIONAL, funds-locked for tokens bridged later; none has been
    bridged yet. The refuter agrees; no corrections.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. moved to rotate-signer-before-migrating (same pattern): Compass, a Gravity-style bridge, takes payouts only with ECDSA signatures of two thirds of its"
  claims: "afb1c3360008326ea47c48765e2f55ee00a4863f7e9bc182cbbfcdf002410df7"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "924cbb2ba4be7e9e4d4aaf03198267fdd10265f9d7ddfa8e2875fb224de83b92"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and header facts re-ran ok, no other card covers this issue; the largest validator is needed for every quorum, so no new set can be signed after it migrates: CRITICAL by R3/R4."
  claims: "924cbb2ba4be7e9e4d4aaf03198267fdd10265f9d7ddfa8e2875fb224de83b92"
related: []
---

## What happens

This bridge pays out tokens when validators with two thirds of the power sign with ECDSA. If the largest of its three moves to real code first, payouts stop and no new set can be signed. Anyone submits, so users cannot make it vouch. No token has been bridged here yet.

## Evidence

- The [verified source](https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code) compares each validator with the address ecrecover returns and needs two thirds of the power.
- The set [installed last](https://etherscan.io/tx/0x6b0f17ee8327c92cc84289507c295ddc180b64c5645e2547664ad55a06d6309f) has three validators, with 34.2%, 33.2% and 32.6% of the power; the two smaller ones together stay below two thirds.
- In the [verified source](https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code), update_valset stores a new set after the current validators' signatures pass, whoever sends it.

## Reviewer notes

### Mechanism

verify_signature (lines 169-171) recovers an eth_sign digest and compares it with the validator at that index. check_validator_signatures (176-186) skips entries with v = 0, adds the power of each match and requires two thirds of 2^32. submit_batch (290-312), submit_logic_call (255-272), compass_update_batch (418-434), deploy_contract (437-452) and bridge_community_tax_to_paloma (391-408) check the supplied set against last_checkpoint, then the signatures. update_valset (226-250) replaces the checkpoint on the same signatures. None checks msg.sender; the relayer argument is signed but not compared with the sender. The set in force is 0xa4b0fdd9 (34.23%), 0x7e24006b (33.21%) and 0xf5cd951e (32.55%), decoded from the update transaction. 0xa4b0fdd9 is needed for any quorum: the other two hold 65.77%. If only one of those two migrates, the remaining pair still reaches the threshold and can replace it. An account with real code recovers only if it vouches in the same transaction, which a user who submits cannot make it do; an EIP-7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call that replaces the set: the source writes last_checkpoint only in the constructor and in update_valset, which needs the signatures; there is no owner, admin or upgrade path. The row's issue fixed-signer becomes rotate-signer-before-migrating because update_valset exists.
- Ruled out: a caller gate that would let the validators vouch in their own transaction: no signed function reads msg.sender. In the one update seen, the sender was validator 0xf5cd951e, but the code does not require it.
- Ruled out: an ERC-1271 path for validators with code: verify_signature has only ecrecover (line 171).
- Ruled out: a closed or retired path: at the block a batch call without signatures passes the fee, deadline and stored-set steps and stops at the power check, and the fee manager still names this address. The path is open but barely used: the event counter went from 0 at deployment (block 20,728,261) to 1, the set update of block 20,891,709.
- Ruled out: a token deposit at stake at the block: the counter is 0, so nothing has come in through send_token_to_paloma. Tokens sent by a plain transfer were not listed. The impact is what a later deposit would face.
- Ruled out: a signature checked again later: each is checked in the call that uses it.
- Ruled out: a fixed gas amount: ecrecover is the compiler's builtin and no gas amount is given in the source.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
