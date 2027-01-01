---
id: compass-evm-b01cc20f-rotate-signer-before-migrating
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
  address: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  name: Compass_EVM
  code: verified
  code_url: https://etherscan.io/address/0xb01cc20fe02723d43822819ec57fcbadf31f1537#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Have the validators replace a member with update_valset before its account takes real code; there is no other fix."
evidence_level: source
checks:
- id: deposit-notes
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  line: 188
  has: "assert ERC20(token).transferFrom(msg.sender, self, amount, default_return_value=True), \"TF fail\""
  says: "users send their tokens into the bridge"
  for:
  - what
  - justification
- id: name-src
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  line: 5
  has: '@title Compass-EVM'
  says: the verified source titles the contract Compass-EVM; the identifier uses an underscore
  for:
  - name
- id: ecdsa
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  line: 105
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: each validator signature is recovered with ecrecover and compared with the listed validator
  for:
  - evidence-1
  - justification
  - what
- id: check
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  lines:
  - 110
  - 120
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: a mismatched signature reverts and matching signatures add validator power
  for:
  - evidence-1
  - what
- id: threshold
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  line: 13
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530'
  says: the power threshold is 2,863,311,530, two thirds of 2^32
  for:
  - action
  - justification
  - what
- id: power
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  line: 120
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: signatures below the power threshold revert
  for:
  - action
  - what
- id: checkpoint
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  line: 155
  has: assert self.last_checkpoint == self.make_checkpoint(consensus.valset), "Incorrect Checkpoint"
  says: the supplied validator set must match the stored checkpoint
  for:
  - evidence-1
- id: update
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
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
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  lines:
  - 141
  - 142
  has: 'def update_valset(consensus: Consensus, new_valset: Valset):'
  says: the caller sends the new validator set to this external function
  for:
  - action
  - evidence-2
  - what
- id: logic
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  lines:
  - 168
  - 183
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_logic_call runs its logic call only after the validator signature check
  for:
  - what
- id: logic-decl
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  lines:
  - 168
  - 169
  has: 'def submit_logic_call(consensus: Consensus, args: LogicCallArgs, message_id: uint256, deadline: uint256):'
  says: the caller sends the signed logic call to this external function
  for:
  - justification
  - what
- id: batch
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  lines:
  - 195
  - 215
  has: 'def submit_batch(consensus: Consensus, token: address, args: TokenSendArgs, batch_id: uint256, deadline:
    uint256):'
  says: the caller sends the signed batch to this external function
  for:
  - justification
  - what
- id: batch-pay
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  line: 211
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "Tr fail"
  says: a signed batch transfers tokens to the receivers named in it
  for:
  - what
  - whose
- id: deposit
  source: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  file: Compass-EVM.vy
  line: 188
  has: assert ERC20(token).transferFrom(msg.sender, self, amount, default_return_value=True), "TF fail"
  says: users send their tokens into the bridge
  for:
  - whose
- id: code
  code: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  is: contract
  bytes: 6309
  says: the address runs 6,309 bytes of contract code
  for:
  - notes
- id: impl-slot
  storage: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - notes
- id: owner-absent
  call: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner function
  for:
  - evidence-2
- id: pause-absent
  selector: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  fn: pause()
  absent: true
  says: the runtime code has no pause selector
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: valset-id
  call: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  fn: last_valset_id()(uint256)
  is: 38850
  says: the stored validator set id at the block is 38850
  for:
  - evidence-2
- id: event-id
  call: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  fn: last_event_id()(uint256)
  is: 613
  says: the last event id at the block is 613
  for:
  - evidence-3
- id: checkpoint-call
  call: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  fn: last_checkpoint()(bytes32)
  is: '0xf006307ee11e2593727804b5a57ddbb254694d0d0b6c6dbb47dba5b38491defc'
  says: the stored validator set checkpoint is set at the block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: logic-tx
  tx: '0x7ee25b7ddecd4891e46638d3bceb9f21348c648eafb23e8507a83a181d894098'
  to: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  ok: true
  says: the transaction at block 19,813,039 called this bridge and succeeded
  for:
  - evidence-3
- id: logic-log
  logs: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  topic: '0x0594b174e11e17c2cb4d0d303c2125060bea4f4da113a4e79edce87465592d00'
  from: 19813039
  to: 19813039
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000265'
  says: a LogicCallEvent with event id 613 was emitted at block 19,813,039
  for:
  - evidence-3
- id: update-log
  logs: '0xb01cc20fe02723d43822819ec57fcbadf31f1537'
  topic: '0xb7ca5e46e360950244488bf096bf742a1f63183cf1ee5b3b0c53045b6247bf5b'
  from: 19527065
  to: 19527065
  count: 1
  has: f006307ee11e2593727804b5a57ddbb254694d0d0b6c6dbb47dba5b38491defc
  says: the ValsetUpdated event at block 19,527,065 carries the stored checkpoint
  for:
  - evidence-2
- id: val-delegation
  code: '0x19f5911e4ca69e30449ad6bb71de341f01f118bb'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: validator 0x19f5911e has an EIP-7702 delegation at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-b01cc20f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from fixed-signer to rotate-signer-before-migrating (PQ-17) INFORMATIONAL, impact liveness,
    unfixed: third-party: Compass-EVM bridge pays out only when validators holding two thirds of power sign with
    ECDSA against a stored checkpoint; update_valset replaces the set only with the current validators'' signatures,
    so the key is replaced by the keys it replaces (not fixed in code). Bridge users submit the signed message and
    cannot make a validator vouch. Validators who move to real code can rotate first; a lost quorum needs a new
    deployment. State at the block: 31 validators, none with real code (one EIP-7702 delegation), last signed call
    at block 19,813,039, 0 ETH held. Author moved the issue; refuter agreed with no objection; no correction by
    the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: update_valset and the signed calls recover validator signatures with ecrecover against the stored checkpoint; the set changes only by the current validators' signatures, so validators must rotate first and users cannot make them vouch."
  claims: "ddd5956217ff65b08d228d7ef0788094af78d756933690beb4c93f616780206c"
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover validators need 2/3 power, update_valset needs current signatures, checkpoint set at valset 38850/event 613, no owner/pause, last call 2024."
  claims: "9d2d339ef3bb8e643c1f1319a412a33f5c9fc131c576d66d78b6574225ddb07b"
---

## What happens

Users send tokens into this bridge, and it pays them out only on validators' signatures worth two thirds of the power. If more than a third of the power takes real code, payouts and changes of the set stop for good, and users can't make a validator vouch. There is no owner or upgrade. It is open.

## Evidence

- The [verified source](https://etherscan.io/address/0xb01cc20fe02723d43822819ec57fcbadf31f1537#code) recovers each validator signature with ecrecover and requires the supplied set to match the stored checkpoint; an EIP-7702 delegation still works.
- In the [verified source](https://etherscan.io/address/0xb01cc20fe02723d43822819ec57fcbadf31f1537#code), update_valset installs a new set only with the current validators' signatures; the stored checkpoint is set at valset 38850 and there is no owner or pause.
- The [last signed call](https://etherscan.io/tx/0x7ee25b7ddecd4891e46638d3bceb9f21348c648eafb23e8507a83a181d894098) is at block 19,813,039; the contract holds no ETH at the block.

## Reviewer notes

### Mechanism

update_valset (141-164), submit_logic_call (168-183) and submit_batch (195-215) are external and check no msg.sender. Each requires consensus.valset to hash to last_checkpoint (155, 174, 202) and calls check_validator_signatures (110-120) over the signed hash: for each sig with v != 0, verify_signature (103-105) requires signer == ecrecover(eth-sign digest), else reverts Invalid Signature, adding powers[i] until POWER_THRESHOLD = 2,863,311,530 (line 13), below which it reverts Insufficient Power. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so a validator whose account takes real code cannot match. update_valset installs a new checkpoint only on signatures of the current set (159-160); with no quorum a new deployment is the only other path. A user or relayer sends a signed call, not the validator whose signature is checked, so the submitter cannot make that account vouch first and the validator does not lose. At the block checkpoint set, valset 38850, event 613; the set decoded from the update_valset tx at block 19,527,065 has 31 validators, none with real code; validator 0x19f5... has an EIP-7702 delegation to 0x63c0.... Not a proxy; no owner or admin; no pause; holds 0 ETH.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): nothing can be updated without the validators' quorum. compass-061a4424, compassevm-7f859e0a and compassevm-bcd0f2fb, the same design, are rated CRITICAL too.

### Checks

- Ruled out: a direct setter: last_checkpoint is written only in the constructor (95) and update_valset (160), which needs the current set's signatures; owner() reverts, the EIP-1967 slot is zero, no upgrade.
- Ruled out: a caller gate for the signers: the three signed functions read no msg.sender; the last sender was a validator, but bridge users who submit cannot make a validator vouch and the validator does not lose.
- Ruled out: a closed path: no pause; checkpoint set, last_valset_id 38850, last_event_id 613; the last signed call was a submit_logic_call at block 19,813,039 (2024-05-06).
- Ruled out: a validator already with real code: the 31 validators decoded from the update_valset transaction at block 19,527,065 have no code; validator 0x19f5... has an EIP-7702 delegation to 0x63c0....

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
