---
id: forcebridge-63a99350-rotate-signer-before-migrating
format: 2
title: Force Bridge users' tokens lock once 2 validators take real code
status: confirmed
severity: CRITICAL
justification: Users lose; unlocks and the key setter both need validator signatures, and only validators can vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  name: ForceBridge
  code: verified
  code_url: https://etherscan.io/address/0x63a993502e74828ddba5710327afc6dc78d661b2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 212
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Rotate validator keys with changeValidators, or unlock users' tokens, before a second validator's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  file: contracts/ForceBridge.sol
  line: 237
  has: recoveredAddress = ecrecover(msgHash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  file: contracts/ForceBridge.sol
  lines:
  - 241
  - 253
  has: validatorIndex = _getIndexOfValidators(recoveredAddress);
  says: a recovered address counts only if it is in the stored validator list, once
  for:
  - evidence-1
  - what
- id: approve
  source: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  file: contracts/ForceBridge.sol
  line: 278
  has: validatorsApprove(msgHash, signatures, multisigThreshold_);
  says: unlock requires the stored threshold of validator signatures
  for:
  - what
- id: release
  source: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  file: contracts/ForceBridge.sol
  lines:
  - 280
  - 286
  has: IERC20(r.token).safeTransfer(r.recipient, r.amount);
  says: after approval, unlock sends each record's tokens to its recipient
  for:
  - action
  - justification
  - what
- id: unlock-any
  source: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  file: contracts/ForceBridge.sol
  lines:
  - 261
  - 263
  has: function unlock(UnlockRecord[] calldata records, uint256 nonce, bytes calldata signatures)
  says: unlock checks no caller, so whoever submits a signed batch carries the validators' signatures
  for:
  - justification
  - what
- id: rotate
  source: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  file: contracts/ForceBridge.sol
  lines:
  - 181
  - 184
  has: validators_ = validators;
  says: changeValidators installs a new validator list after the current threshold of validators signs it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  fn: multisigThreshold_()(uint256)
  is: '3'
  says: 3 validator signatures are needed at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: count
  storage: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: the validator list holds 4 addresses at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lock
  source: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  file: contracts/ForceBridge.sol
  line: 320
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: the tokens it holds are deposits that users lock to bridge
  for:
  - justification
  - what
  - whose
- id: v0
  code: '0x982dd6fd877198663a9ebb2bd30c20fc9e63e4d8'
  is: empty
  says: validator 0 (validators_ slot 0xb10e…0cf6) has no code
  for:
  - notes
- id: v1
  code: '0x054cf0c7208569b0798498ecf611d657da07ca3b'
  is: empty
  says: validator 1 (slot 0xb10e…0cf7) has no code
  for:
  - notes
- id: v2
  code: '0x8615a48150d8dbaaa35968cdb1274d07636e71c8'
  is: empty
  says: validator 2 (slot 0xb10e…0cf8) has no code
  for:
  - notes
- id: v3
  code: '0x7dc39cd7b4d4975f4c5c1c19a28315d38a53dc74'
  is: empty
  says: validator 3 (slot 0xb10e…0cf9) has no code
  for:
  - notes
- id: slot0
  storage: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6'
  is: '0x000000000000000000000000982dd6fd877198663a9ebb2bd30c20fc9e63e4d8'
  says: validators_[0]
  for:
  - notes
- id: slot1
  storage: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7'
  is: '0x000000000000000000000000054cf0c7208569b0798498ecf611d657da07ca3b'
  says: validators_[1]
  for:
  - notes
- id: slot2
  storage: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8'
  is: '0x0000000000000000000000008615a48150d8dbaaa35968cdb1274d07636e71c8'
  says: validators_[2]
  for:
  - notes
- id: slot3
  storage: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf9'
  is: '0x0000000000000000000000007dc39cd7b4d4975f4c5c1c19a28315d38a53dc74'
  says: validators_[3]
  for:
  - notes
- id: no1271
  bytecode: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no1271old
  bytecode: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: nonces
  call: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  fn: latestUnlockNonce_()(uint256)
  is: '1898'
  says: 1,898 unlocks have passed
  for:
  - notes
- id: cvnonce
  call: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  fn: latestChangeValidatorsNonce_()(uint256)
  is: '5'
  says: 5 validator changes have passed
  for:
  - notes
- id: n0
  nonce: '0x982dd6fd877198663a9ebb2bd30c20fc9e63e4d8'
  is: 0
  says: validator 0 has sent no transaction
  for:
  - notes
- id: n1
  nonce: '0x054cf0c7208569b0798498ecf611d657da07ca3b'
  is: 0
  says: validator 1 has sent no transaction
  for:
  - notes
- id: n2
  nonce: '0x8615a48150d8dbaaa35968cdb1274d07636e71c8'
  is: 0
  says: validator 2 has sent no transaction
  for:
  - notes
- id: n3
  nonce: '0x7dc39cd7b4d4975f4c5c1c19a28315d38a53dc74'
  is: 0
  says: validator 3 has sent no transaction
  for:
  - notes
- id: lasttx
  tx: '0x81b196927643dbab927b9548edfcb4c3f98aed95b7636020911b66c7cbc9c121'
  to: '0x63a993502e74828ddba5710327afc6dc78d661b2'
  ok: false
  says: the transaction to the address at block 22,613,712, the public table's last recovery, reverted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63a99350, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ForceBridge: unlock and changeValidators both need 3 of the 4 stored validators'' ECDSA signatures,
    with no owner, pause or upgrade path; if 2 validators move to real code first, about $212 of users'' tokens
    lock. Stays an INFORMATIONAL PQ-17 migration notice because the lock needs validators to migrate; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatorsApprove (ForceBridge.sol:237-253) counts only stored validators; unlock and changeValidators need threshold 3 of 4 (node), no owner, 1271 or other exit"
  claims: "c2bbdb0e21b47ed0ece8aa42cd6965d29a9eef4c5f950a85a20d5e319a6d4a8c"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock (ForceBridge.sol:261-296) and changeValidators (130-185) both need 3 of 4 stored validators via ecrecover (237-253); unlock has no caller check, so users who lose cannot make validators vouch"
  claims: "12e3c84769734c8c1215c4d9665f7c36a5f731c9bcc286fe7c324ea31c0973ec"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (changeValidators), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "a91ebc9c571f7c87aea9e5cda1d22a309e200ebb243d6fcbbcc101023fed8146"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and header facts re-ran ok: ecrecover-only three-of-four validator quorum for unlock and changeValidators, no owner or upgrade, about $212 held; no other card covers it."
  claims: "a91ebc9c571f7c87aea9e5cda1d22a309e200ebb243d6fcbbcc101023fed8146"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (changeValidators); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "2c4d64a32fed5cfd808fead704211fb2b42eb2a1b1f0f08bfbc7f0a656d3761c"
related: []
---

## What happens

Users or a relayer submit unlocks carrying 3 of the 4 validators' signatures to get locked tokens back; only that quorum replaces a validator. If 2 validators' accounts take real code, users lose the tokens: a warm signer does not help, and only the validators' own accounts can vouch.

## Evidence

- [validatorsApprove](https://etherscan.io/address/0x63a993502e74828ddba5710327afc6dc78d661b2#code) recovers each signature with ecrecover and counts it only for a stored validator.
- [changeValidators](https://etherscan.io/address/0x63a993502e74828ddba5710327afc6dc78d661b2#code) installs a new set signed by the current quorum; at the block 3 of 4 validators must sign.

## Reviewer notes

### Mechanism

unlock (lines 261-296) checks the unlock nonce, builds an EIP-712 hash of the records and calls validatorsApprove with multisigThreshold_, then transfers each record's token or ETH to its recipient. validatorsApprove (lines 208-259) recovers every 65-byte signature with ecrecover, rejects the zero address, and counts each recovered address once if it is in validators_, until the threshold is met. changeValidators (lines 130-185) installs a new validator list and threshold when the current threshold of validators signs it. There is no owner, no admin and no upgrade path; unlock is the only function that moves tokens out. At block 26,438,999 the threshold is 3 and validators_ holds 4 addresses (slot 1); none of them has code and none has sent a transaction. The unlock nonce is 1,898 and the validator-change nonce is 5. The tool's 90-day read found no transaction calling the address; a public table records its last recovery at block 22,613,712 (June 2025), in a transaction to the address that reverted; when the last unlock passed was not read. If two validators' accounts take real code, their signatures stop counting, only 2 of 4 remain and neither unlock nor changeValidators can pass; the tokens it holds stay locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: validatorsApprove has none, and the runtime code holds neither ERC-1271 selector.
- Ruled out: a key already unusable: all 4 validators have no code and nonce 0 at the block.
- Ruled out: an exit without validator signatures: no owner or admin function exists; lockETH and lockToken only take deposits.
- Ruled out: a rated issue: the signatures are checked in the same call that uses them, and recovery gets all remaining gas (no fixed gas amount).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3439: kept with unfixed: third-party: users depend on validator signatures and the key setter needs the same signatures; users cannot make validators vouch.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: a quorum that needs no single key replaces keys (changeValidators).
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
