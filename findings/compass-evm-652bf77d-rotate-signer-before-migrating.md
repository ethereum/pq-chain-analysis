---
id: compass-evm-652bf77d-rotate-signer-before-migrating
format: 2
title: "Compass bridge users' tokens lock if validators take real code unreplaced"
status: confirmed
severity: CRITICAL
justification: "If a third of validator power takes real code, tokens sent here lock; only the validators' signatures change the set."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  name: Compass_EVM
  code: verified
  code_url: https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Have the validators replace a member with update_valset before its account takes real code; there is no other fix."
evidence_level: source
checks:
- id: deposit
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  line: 188
  has: "assert ERC20(token).transferFrom(msg.sender, self, amount, default_return_value=True), \"TF fail\""
  says: "users send their tokens into the bridge"
  for:
  - what
  - justification
- id: name-src
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 5
  has: '@title Compass-EVM'
  says: the verified source titles the contract Compass-EVM
  for:
  - name
- id: recover
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 105
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: each signature is recovered with ecrecover and compared with the validator address
  for:
  - evidence-1
  - justification
  - what
- id: check
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 110
  - 120
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: a mismatched signature reverts and matching signatures add validator power
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 13
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530'
  says: the power threshold is 2,863,311,530, two thirds of 2^32
  for:
  - action
  - evidence-1
  - what
- id: power
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 120
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: the signatures must reach the power threshold or the call reverts
  for:
  - action
  - evidence-1
  - what
- id: checkpoint
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 155
  has: assert self.last_checkpoint == self.make_checkpoint(consensus.valset), "Incorrect Checkpoint"
  says: the supplied validator set must match the stored checkpoint
  for:
  - evidence-2
  - what
- id: update
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 141
  - 164
  has: self.check_validator_signatures(consensus, new_checkpoint)
  says: update_valset installs a new set only on signatures of the current set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-decl
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 141
  - 142
  has: 'def update_valset(consensus: Consensus, new_valset: Valset):'
  says: the caller sends the new validator set to this external function
  for:
  - justification
  - what
- id: batch
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 195
  - 215
  has: 'def submit_batch(consensus: Consensus, token: address, args: TokenSendArgs, batch_id: uint256, deadline:
    uint256):'
  says: users or relayers send the signed batch to this external function
  for:
  - justification
  - what
- id: batch-pay
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 211
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "Tr fail"
  says: a signed batch transfers tokens to the receivers named in it
  for:
  - notes
- id: logic
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 168
  - 183
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_logic_call runs its logic call only after the validator signature check
  for:
  - justification
  - what
- id: logic-decl
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 168
  - 169
  has: 'def submit_logic_call(consensus: Consensus, args: LogicCallArgs, message_id: uint256, deadline: uint256):'
  says: users or relayers send the signed logic call to this external function
  for:
  - justification
  - what
- id: anyone
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 137
  has: '# Anyone can call this function, but they must supply valid signatures'
  says: the code states that anyone may send update_valset with the current set's signatures
  for:
  - evidence-2
  - justification
  - what
- id: checkpoint-write
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 159
  - 160
  has: self.last_checkpoint = new_checkpoint
  says: update_valset writes the new checkpoint only after the current set's signatures pass
  for:
  - evidence-2
  - justification
- id: valset-id
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: last_valset_id()(uint256)
  is: 812
  says: the last validator set id at the block is 812
  for:
  - evidence-3
  - what
- id: event-id
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: last_event_id()(uint256)
  is: 550
  says: the last event id at the block is 550
  for:
  - evidence-3
  - what
- id: checkpoint-call
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: last_checkpoint()(bytes32)
  is: '0xc45d5ffda2dc40b6fe3b1f97f2b308c6d3a1b5f43446a6cd45ebab4d0a0550aa'
  says: the stored checkpoint is set at the block
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: code
  code: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  is: contract
  bytes: 6309
  says: the address runs 6,309 bytes of contract code
  for:
  - action
  - evidence-2
- id: impl-slot
  storage: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - action
  - evidence-2
- id: owner-absent
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner function
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-652bf77d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch is wrong: submit_batch, submit_logic_call and update_valset are external with
    no caller gate (a plain address reaches their checks), so a validator can send the checking transaction itself
    and its account code can vouch first; under the lead''s interim on #209 the amended text covers this row, so
    the card should carry no unfixed and go to fixed/.; what-3/justification: ''users cannot make validators vouch''
    is not a reason to stay unfixed, because the validators can send the signe (the card was edited after this answer)'
- who: reader-194, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: Compass_EVM bridge: update_valset (Compass-EVM.vy 141-164), submit_logic_call (168-183) and
    submit_batch (195-215) are external; each checks consensus.valset against last_checkpoint (155, 174, 202) and
    calls check_validator_signatures (110-120) over the signed hash, whose verify_signature (103-105) recovers ecrecover
    and requires consensus.valset.validators[i], adding powers[i] to the threshold POWER_THRESHOLD 2,863,311,530.
    The set is stored and update_valset replaces it on the current set''s signatures, so the root issue is rotate-signer-before-migrating
    (PQ-17), not fixed-signer. At the block last_valset_id is 812, last_event_id 550, checkpoint set, contract holds
    no ETH, no proxy/owner/admin, compass_id immutable, no pause. Corrected after refuter r-652bf77d objected: unfixed
    no-vouch removed, because submit_batch, submit_logic_call and update_valset are external with no caller gate,
    so a validator can send the checking transaction itself and its code can vouch first under the lead''s interim
    on #209; what-3, justification, mechanism and ruled-out rewritten to say so. Fix: have validators replace any
    validator whose account takes real code with update_valset; a lost quorum needs a new deployment.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: update_valset, submit_logic_call and submit_batch are external with no caller gate; verify_signature recovers the validators; a validator can send the call itself and vouch; no other card."
  claims: "4d330a7c28fdd7ea7397fa6461bcdc28fa7245cd69c99a6a06f5c8677b4a0cd8"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block (22 ok). submit_batch, submit_logic_call and update_valset are external with no caller gate (batch, logic-decl, update-decl; the source states anyone may call update_valset, line 137), and verify_signature compares each ecrecover result with the validator at its index, with no ERC-1271 path. update_valset writes the new checkpoint only after the current set's signatures pass (update, checkpoint-write), and the contract has no proxy or owner. Users and relayers submit the validators' signatures and cannot make the validators vouch, and the validators do not lose by a failed submission, so under the PQ-17 rulings (#3442, #3437) unfixed: third-party holds, as on the other three Compass cards."
  claims: "24f0941ad468ff739d1801ae9dd63deb467452f717f0f9e0b60bf6038774acd4"
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover validators need 2/3 power, update_valset needs current signatures, checkpoint set at valset 812/event 550, no owner/pause; verified source."
  claims: "d6ef8232fc041914a7e025201f849c68c48b4308964f4cff4052f56a416ab487"
---

## What happens

Users send tokens into this bridge, and it pays them out only on validators' signatures worth two thirds of the power. If more than a third of the power takes real code, payouts and changes of the set stop for good, and users can't make a validator vouch. There is no owner or upgrade. It is open.

## Evidence

- [verify_signature](https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code) compares each ECDSA recovery with the validator at its index; power must reach 2,863,311,530.
- [update_valset](https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code) replaces the validator set only on signatures of the current set, whoever sends it; it is not a proxy and has no owner.
- [The contract](https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4) holds no ETH at the block; its checkpoint is set at valset 812 and event 550.

## Reviewer notes

### Mechanism

Compass-EVM bridge. update_valset (Compass-EVM.vy 141-164), submit_logic_call (168-183) and submit_batch (195-215) are external; each requires the supplied consensus.valset to hash to last_checkpoint (155, 174, 202) and calls check_validator_signatures (110-120) over the signed hash. check_validator_signatures walks signatures in order; for each sig with v != 0, verify_signature (103-105) recovers over the eth-sign-prefixed digest and requires it to equal consensus.valset.validators[i], adding powers[i]; it reverts Invalid Signature on mismatch and Insufficient Power below POWER_THRESHOLD = 2,863,311,530 (line 13). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a validator with real code cannot match and its signature reverts; an EIP-7702 delegation still recovers. update_valset installs a new checkpoint on the current set's signatures (157-160), so a migrated validator can be replaced only while the remaining signatures reach the threshold; with no quorum the set cannot change. It is not a proxy, has no owner or admin, and compass_id is immutable; a new deployment is the only other replacement. The three are external with no caller gate (line 137: anyone may call update_valset), so users or relayers submit the validators' signatures and cannot make them vouch: unfixed: third-party. At the block last_valset_id is 812, last_event_id 550 and the checkpoint is set; no pause function.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): nothing can be updated without the validators' quorum. compass-061a4424, compassevm-7f859e0a and compassevm-bcd0f2fb, the same design, are rated CRITICAL too.

### Checks

- Ruled out: a direct-call setter: last_checkpoint is written only in the constructor (line 95) and update_valset (line 160), which needs the current set's signatures; owner() reverts and the EIP-1967 slot is zero.
- Ruled out: a pause or closed path: no pause function; the checkpoint is set and last_valset_id is 812 at the block.
- Amended EIP-8151: anyone submits (anyone, batch, logic-decl, update-decl), and only the current set's signatures replace the set (update, checkpoint-write): unfixed: third-party under the PQ-17 rulings (#3442, #3437).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: unfixed: third-party added under the PQ-17 rulings (#3442, #3437), as on the other Compass cards.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
