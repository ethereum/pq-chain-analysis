---
id: gravity-357dde9d-rotate-signer-before-migrating
format: 2
title: Gravity bridge payouts stop if its validators' accounts take real code
status: candidate
severity: CRITICAL
justification: Users submit payouts; a validator with real code cannot vouch there, and only the validators sign
  a new set.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  name: Gravity
  code: verified
  code_url: https://etherscan.io/address/0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have the validators sign updateValset with a set that drops each key before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  file: contracts/Gravity.sol
  line: 137
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: a validator counts only if ecrecover returns its address
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  file: contracts/Gravity.sol
  line: 180
  has: if (_v[i] != 0) {
  says: a validator whose signature is left out (v = 0) adds no power
  for:
  - what
- id: power
  source: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  file: contracts/Gravity.sol
  lines:
  - 198
  - 201
  has: cumulativePower > _powerThreshold,
  says: the call reverts unless the signing validators' power exceeds the threshold
  for:
  - what
- id: update
  source: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  file: contracts/Gravity.sol
  lines:
  - 255
  - 267
  has: checkValidatorSignatures(
  says: updateValset requires the current set's signatures over the new set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: store
  source: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  file: contracts/Gravity.sol
  line: 273
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset stores the new validator set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: open-batch
  source: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  file: contracts/Gravity.sol
  line: 305
  has: ) public nonReentrant {
  says: submitBatch has no caller check, only a reentrancy guard
  for:
  - justification
  - what
- id: pay
  source: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  file: contracts/Gravity.sol
  line: 379
  has: IERC20(_tokenContract).safeTransfer(_destinations[i], _amounts[i]);
  says: a signed batch pays tokens out to its destinations
  for:
  - what
- id: deposit
  source: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  file: contracts/Gravity.sol
  lines:
  - 524
  - 530
  has: IERC20(_tokenContract).safeTransferFrom(msg.sender, address(this), _amount);
  says: sendToCosmos takes any caller's tokens into the bridge and raises the event nonce
  for:
  - what
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless that account's own code vouched earlier in
    the same transaction
  for:
  - what
- id: ev-now
  call: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  fn: state_lastEventNonce()(uint256)
  args: []
  is: '4'
  says: the event nonce is 4 at the block
  for:
  - what
- id: ev-deploy
  call: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  fn: state_lastEventNonce()(uint256)
  args: []
  is: '1'
  at: 13244348
  says: the event nonce was 1 at deployment (block 13,244,348)
  for:
  - what
- id: set1
  logs: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  topic: '0xb119f1f36224601586b5037da909ecf37e83864dddea5d32ad4e32ac1d97e62b'
  from: 13244945
  to: 13244945
  count: 1
  has: '00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060'
  says: event nonce 2 was a validator set update (block 13,244,945)
  for:
  - what
- id: set2
  logs: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  topic: '0xb119f1f36224601586b5037da909ecf37e83864dddea5d32ad4e32ac1d97e62b'
  from: 13245001
  to: 13245001
  count: 1
  has: '00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060'
  says: event nonce 3 was a validator set update (block 13,245,001)
  for:
  - what
- id: set3
  logs: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  topic: '0xb119f1f36224601586b5037da909ecf37e83864dddea5d32ad4e32ac1d97e62b'
  from: 13245013
  to: 13245013
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000004'
  says: event nonce 4 was a validator set update installing four validators (block 13,245,013, 2021-09-17)
  for:
  - action
  - evidence-2
  - what
- id: tx3
  tx: '0xf99719f3fc9e096da2837a17effcbb23d587e873e4348cd10cc037f50c635f6b'
  to: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  ok: true
  says: the last validator set update succeeded
  for:
  - evidence-2
- id: checkpoint
  call: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  fn: state_lastValsetCheckpoint()(bytes32)
  args: []
  is: '0x75723434b79b842e61ced93f32fe5a6060d572480ac8c0cdcfd53145ebf899f3'
  says: the stored checkpoint is the hash of the four-validator set of nonce 3
  for:
  - evidence-2
- id: thr
  call: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  fn: state_powerThreshold()(uint256)
  args: []
  is: '2834678415'
  says: the power threshold is 2,834,678,415 of a total 4,294,967,294
  for:
  - what
- id: powers
  logs: '0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9'
  topic: '0xb119f1f36224601586b5037da909ecf37e83864dddea5d32ad4e32ac1d97e62b'
  from: 13245013
  to: 13245013
  count: 1
  has: 00000000000000000000000000000000000000000000000000000000555555550000000000000000000000000000000000000000000000000000000055555555000000000000000000000000000000000000000000000000000000002aaaaaaa000000000000000000000000000000000000000000000000000000002aaaaaaa
  says: the installed set's powers are 0x55555555, 0x55555555, 0x2aaaaaaa, 0x2aaaaaaa
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-357dde9d, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Refuter agrees after the sentence on the four validators was corrected; CRITICAL, dormant bridge.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitBatch and updateValset need the four listed validators' ecrecover power above the threshold; losing one larger and any other falls below it; event nonce 4 is three set updates"
  claims: "bbc9b3bc1097b2d683bfb14d81dca3eeb681cc41fbc424eed1ca8f0b13476cc7"
- who: "reader-192, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitBatch and updateValset need the four listed validators' ecrecover power above the threshold; losing one larger and any other falls below it; event nonce 4 is three set updates"
  claims: "bccc409cc46feb099fafecd44116d0faf717416dbe949579a9586b526848a780"
related: []
---

## What happens

Anyone submits this bridge's token payouts once enough validators sign with ECDSA; only their signatures replace them. If two of the four validators, one of the two larger among them, take real code and cannot vouch there, payouts stop. No deposit was ever made, but anyone can deposit.

## Evidence

- [verifySig](https://etherscan.io/address/0x357dde9d4464737fbb998d9b5b8ef8a3a0900cf9#code) accepts a validator only if ECDSA recovers its address; updateValset stores a set the current one signs.
- [The last validator set update](https://etherscan.io/tx/0xf99719f3fc9e096da2837a17effcbb23d587e873e4348cd10cc037f50c635f6b), in September 2021, installed four validators.

## Reviewer notes

### Mechanism

submitBatch, submitLogicCall and updateValset (Gravity.sol) take any caller, check that the supplied set hashes to state_lastValsetCheckpoint, then checkValidatorSignatures (lines 163-203) calls verifySig (128-138) for each entry whose v is not 0: it compares the listed validator with ecrecover over the eth-signed hash and reverts on mismatch, summing power until it exceeds state_powerThreshold (2,834,678,415). Under EIP-8151 a validator with real code recovers nothing unless its own code vouched earlier in the same transaction, which a relayer or user submitting a batch does not run; it must be left out (v = 0). updateValset (210-281) stores a new checkpoint (line 273) only with the current set's signatures, so only the validators replace keys. No owner, admin or upgrade path. The current set (nonce 3, block 13,245,013) is four validators with powers 1,431,655,765 x2 and 715,827,882 x2, and its hash equals the stored checkpoint: the two large ones alone, or any three, pass; losing two that include a large one stops every payout and set change. All four accounts have no code at the block. Deployed at block 13,244,348 with gravityId 'defaultgravityid'; the event nonce went 1 to 4 through three ValsetUpdatedEvents (blocks 13,244,945, 13,245,001, 13,245,013) and is 4 at the block, so sendToCosmos, deployERC20, submitBatch and submitLogicCall never ran (each raises the nonce). The contract's own nonce is 1, so it never created a token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for validators with code: verifySig (lines 128-138) only compares the ecrecover result.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with no gas argument; no replay or sender-gas-limit issue is known for this address.
- Ruled out: a fixed signer: the set is stored as a checkpoint that updateValset replaces, so the root issue is a rotatable set, not a key fixed in code.
- Ruled out: a closed path: sendToCosmos (lines 524-538) and submitBatch take any caller, and the four validator accounts have no code at the block, so the bridge can still be used.
- Ruled out: holdings: no ETH and none of the priced tokens; balances of unpriced tokens sent by plain transfer were not read, so the card does not say the contract holds nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
