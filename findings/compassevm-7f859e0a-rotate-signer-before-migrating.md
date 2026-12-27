---
id: compassevm-7f859e0a-rotate-signer-before-migrating
format: 2
title: Compass bridge stops if validators move to real code without rotating
status: confirmed
severity: CRITICAL
justification: If validators move to real code without rotating, users' releases stop; only their own signatures replace the set.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  name: CompassEVM
  code: verified
  code_url: https://etherscan.io/address/0x7f859e0a7a365c58a6b71673ab2d48325576d21a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Rotate a validator out of the set with update_valset before that validator's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: each validator signature is recovered with ecrecover and compared with the expected address
  line: 105
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: the signature at each index must come from the validator at that index
  line: 115
  for:
  - evidence-1
  - what
- id: skip
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: 'if sig.v != 0:'
  says: a validator that does not sign is skipped, so the others can still reach the threshold
  line: 114
  for:
  - action
  - what
- id: power
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530'
  says: the threshold is 2,863,311,530, two thirds of 2^32
  line: 13
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: the matched validators must hold at least POWER_THRESHOLD of the power
  line: 120
  for:
  - evidence-1
  - what
- id: checkpoint
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert self.last_checkpoint == self.make_checkpoint(consensus.valset), "Incorrect Checkpoint"
  says: the supplied current set must match the stored checkpoint
  line: 155
  for:
  - what
- id: rotate
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: self.check_validator_signatures(consensus, new_checkpoint)
  says: update_valset installs a new set only when the current validators sign it
  lines:
  - 142
  - 164
  for:
  - action
  - evidence-2
  - justification
  - what
- id: logic
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: raw_call(args.logic_contract_address, args.payload)
  says: submit_logic_call makes an arbitrary call after the validator signatures pass
  lines:
  - 169
  - 183
  for:
  - what
- id: batch
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "Tr fail"
  says: submit_batch transfers tokens out after the validator signatures pass
  lines:
  - 196
  - 215
  for:
  - what
  - whose
- id: deposit
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert ERC20(token).transferFrom(msg.sender, self, amount, default_return_value=True), "TF fail"
  says: users transfer tokens into the contract to bridge them
  line: 188
  for:
  - whose
- id: anyone
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: must supply valid signatures of constant_powerThreshold
  says: the source states that a submitter needs only the validator signatures
  line: 137
  for:
  - what
- id: title
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: '@title Compass-EVM'
  says: the verified source titles the contract Compass-EVM; the identifier drops the hyphen
  line: 5
  for:
  - name
- id: cp
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: last_checkpoint()(bytes32)
  is: '0x0986289b533114ce7340c331bee032152c52c0cfacc6717825350c4e7051ef88'
  says: a validator set checkpoint is stored at the block
  for:
  - evidence-3
- id: vsid
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: last_valset_id()(uint256)
  is: '11'
  says: the stored validator set is number 11
  for:
  - evidence-3
- id: cid
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: compass_id()(bytes32)
  is: '0x3832303435390000000000000000000000000000000000000000000000000000'
  says: the compass identifier is the bytes32 the checkpoint hash was built with
  for:
  - notes
- id: evid
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: last_event_id()(uint256)
  is: '1'
  says: the event counter is 1 at the block, the value the June 2024 update logged
  for:
  - evidence-3
  - what
- id: upd
  tx: '0xc9782e79a4ce3bbeca176eb8c696ffb40b9eb32ab13ed85be597bcfe8ae7405f'
  to: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  ok: true
  says: the last update_valset transaction, mined in June 2024, succeeded
  for:
  - evidence-3
  - what
- id: updlog
  logs: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  topic: '0xb7ca5e46e360950244488bf096bf742a1f63183cf1ee5b3b0c53045b6247bf5b'
  from: 20033223
  to: 20033223
  count: 1
  has: 0986289b533114ce7340c331bee032152c52c0cfacc6717825350c4e7051ef88000000000000000000000000000000000000000000000000000000000000000b0000000000000000000000000000000000000000000000000000000000000001
  says: the one ValsetUpdated log of that block carries checkpoint 0x0986..., set 11 and event 1
  for:
  - evidence-3
  - what
- id: inc
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: 'event_id: uint256 = unsafe_add(self.last_event_id, 1)'
  says: update_valset advances last_event_id on every successful update
  lines:
  - 162
  - 163
  for:
  - evidence-3
  - what
- id: inc-logic
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: 'event_id: uint256 = unsafe_add(self.last_event_id, 1)'
  says: submit_logic_call advances last_event_id on every successful call
  line: 181
  for:
  - evidence-3
  - what
- id: inc-deposit
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: 'event_id: uint256 = unsafe_add(self.last_event_id, 1)'
  says: send_token_to_paloma advances last_event_id on every successful deposit
  line: 191
  for:
  - evidence-3
  - what
- id: inc-batch
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: 'event_id: uint256 = unsafe_add(self.last_event_id, 1)'
  says: submit_batch advances last_event_id on every successful batch
  line: 212
  for:
  - evidence-3
  - what
- id: noowner
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: owner()(address)
  reverts: true
  says: 'owner() reverts at the block: the contract has no owner'
  for:
  - what
- id: noadmin
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: admin()(address)
  reverts: true
  says: 'admin() reverts at the block: the contract has no admin'
  for:
  - what
- id: noupgrade
  selector: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - what
- id: noupgrade2
  selector: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall selector
  for:
  - what
- id: v1
  code: '0x7e24006be85dbef1d8bfba862cc9af9f269d35af'
  is: empty
  says: validator 0x7e24... of the current set has no code at the block
  for:
  - notes
- id: v2
  code: '0xf5cd951e42ba1427b2e24af960b32a878c0614ba'
  is: empty
  says: validator 0xf5cd... of the current set has no code at the block
  for:
  - notes
- id: v3
  code: '0xa4b0fdd93a1c10be92484dc067d34c627246ca57'
  is: empty
  says: validator 0xa4b0... of the current set has no code at the block
  for:
  - notes
- id: deploy
  code: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  at: 20027753
  is: contract
  bytes: 6309
  says: the contract code first exists at block 20,027,753
  for:
  - notes
- id: predeploy
  code: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  at: 20027752
  is: empty
  says: the address has no code in the block before
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342, Claude
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f859e0a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CompassEVM releases tokens and runs calls only when validators with two thirds of the power sign
    with ECDSA; update_valset replaces the set on the current validators'' signatures (last set installed June 2024,
    valset 11), so this is rotate-signer-before-migrating (PQ-17), not fixed-signer. INFORMATIONAL funds-locked
    notice, unfixed third-party: if validators with over a third move to real code before rotating, releases stop;
    users submit the releases and cannot make them vouch. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: releases require ECDSA signatures from validators holding two thirds of the power, and update_valset replaces the set only on the current validators' signatures; the last set (valset 11) was installed in June 2024; users submit the releases and cannot make the validators vouch; PQ-17 rotate-signer-before-migrating, unfixed third-party."
  claims: "7f718a4c173fbf343e0fb4f2e02a0653e3307695d64de14dd94501ea2589b21f"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 32 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (update_valset), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "c58aa15288751c8ada7fd20e0b36a7a669344211ece964338b4ac109274a8acd"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 32 checks and header facts re-ran ok: ecrecover-only two-of-three validator quorum of equal powers, update_valset rotates the set, no owner or upgrade; no other card covers it."
  claims: "c58aa15288751c8ada7fd20e0b36a7a669344211ece964338b4ac109274a8acd"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 32 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (update_valset); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "08a8e525c317aeb757e8d8202133f490bb466a7cbdaae09fe80c3c260fe056a8"
related: []
---

## What happens

This bridge releases tokens and runs calls only when validators with two thirds of the power sign with ECDSA. Only their signatures replace the set; it last changed in June 2024. If validators with over a third move to real code first, it stops; users submit the releases and cannot make them vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x7f859e0a7a365c58a6b71673ab2d48325576d21a#code) compares each recovered signer with the validator at its index and requires two thirds of the power.
- In the [verified source](https://etherscan.io/address/0x7f859e0a7a365c58a6b71673ab2d48325576d21a#code), update_valset replaces the set only when the current validators sign the new one.
- The [last update](https://etherscan.io/tx/0xc9782e79a4ce3bbeca176eb8c696ffb40b9eb32ab13ed85be597bcfe8ae7405f) in June 2024 installed validator set 11; the contract has had no state change since.

## Reviewer notes

### Mechanism

verify_signature (103-105) hashes with the eth_sign prefix and compares ecrecover's answer with the expected validator. check_validator_signatures (110-120) walks the supplied list, skips v = 0 entries, requires each signing validator's signature and sums powers until POWER_THRESHOLD (2,863,311,530, two thirds of 2^32). submit_logic_call (169-183) and submit_batch (196-215) require the supplied set to hash to last_checkpoint, then the signatures, then call or transfer tokens. update_valset (142-164) installs a new checkpoint only when the current set signs it (line 159) and does not read msg.sender. Tokens enter through send_token_to_paloma (186-193). The source has no owner, admin or upgrade function; last_checkpoint is written only in __init__ and update_valset. At the block last_valset_id is 11 and last_checkpoint is the hash of the three validators of the update at block 20,033,223, power 1,431,655,765 each: two reach the threshold exactly, so one can rotate out but two cannot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: verify_signature compares only ecrecover's answer (line 105).
- Ruled out: an owner, admin or upgrade: owner() and admin() revert, upgradeTo and upgradeToAndCall are absent, and the verified source has no such function.
- Ruled out: a fixed gas amount: ecrecover is a Vyper builtin that forwards gas.
- Ruled out: signature-rechecked: each signature is checked in the same call that uses it; no party acts on it before an on-chain check.
- Ruled out: validators already on code: the set is the three accounts in the update_valset transaction at block 20,033,223 (0x7e24006b, 0xf5cd951e, 0xa4b0fdd9); all three have no code at the block, and the hash of that set matches last_checkpoint().
- Ruled out: a later state change: last_event_id is 1 and the update at block 20,033,223 logged event_id 1; every successful update, logic call, deposit or batch advances it (lines 162, 181, 191, 212), so nothing changed since June 2024. deploy_erc20 runs only inside submit_logic_call, which already advances it.
- Ruled out: a proxy or copy: no proxy slot, no DELEGATECALL and no upgrade selector; the code first appears at block 20,027,753 (checks) and is 6,309 bytes at the block.
- Ruled out: value and whose: no ETH at the block (check); users deposit tokens through send_token_to_paloma (line 188). Activity in the last 90 days is not established; the last state change is June 2024.
- Ruled out: the signed path's guards: deadline is a caller argument, message_id_used and last_batch_id only block reused ids, and update_valset needs a higher valset_id; nothing pauses the path.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: rewritten from re-run checks.
- 2026-12-25: INFORMATIONAL to HIGH (R4, the lead's reading): a signer quorum replaces keys.
- 2026-12-26: HIGH to CRITICAL by the owner's answer on R4.
