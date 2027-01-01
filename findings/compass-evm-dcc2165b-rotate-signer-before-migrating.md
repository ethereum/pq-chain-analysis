---
id: compass-evm-dcc2165b-rotate-signer-before-migrating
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
  address: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  name: Compass_EVM
  code: verified
  code_url: https://etherscan.io/address/0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b#code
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
  source: "0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b"
  file: "Compass-EVM.vy"
  line: 188
  has: "assert ERC20(token).transferFrom(msg.sender, self, amount, default_return_value=True), \"TF fail\""
  says: "users send their tokens into the bridge"
  for:
  - what
  - justification
- id: ecdsa
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  line: 105
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: a signature counts when ecrecover returns the listed validator's address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  lines:
  - 113
  - 119
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: each signature must come from the validator at its place; one with v = 0 adds no power
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  line: 13
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530 # 2/3 of 2^32'
  says: two thirds of the power must sign
  for:
  - evidence-1
  - what
- id: power
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  line: 120
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: less reverts
  for:
  - evidence-1
  - justification
  - what
- id: batch
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  lines:
  - 195
  - 211
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_batch sends tokens after the signatures pass; it has no check of the caller
  for:
  - what
- id: logic
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  lines:
  - 168
  - 180
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_logic_call makes a call after the signatures pass; it has no check of the caller
  for:
  - what
- id: rotate
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  lines:
  - 141
  - 164
  has: self.check_validator_signatures(consensus, new_checkpoint)
  says: update_valset stores a new set after the current set's signatures pass
  for:
  - action
  - evidence-3
  - justification
  - what
- id: anyone
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  line: 137
  has: '# Anyone can call this function, but they must supply valid signatures'
  says: the code states that anyone may send update_valset
  for:
  - evidence-3
  - what
- id: depositev
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  lines:
  - 191
  - 193
  has: self.last_event_id = event_id
  says: a deposit raises the event counter
  for:
  - what
- id: events
  call: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  fn: last_event_id()(uint256)
  is: 2
  says: two events are counted
  for:
  - what
- id: setid
  call: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  fn: last_valset_id()(uint256)
  is: 15
  says: the set in force is number 15
  for:
  - evidence-2
- id: set
  call: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  data: '0x0ffc0bdb00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000008bcd6c5b6a76b0c4d381ba0648d4b343215a8ad8000000000000000000000000cfa3406843152bbb62d538cf80dfa3aa2b9b90360000000000000000000000001a77aaec913bef83990f14a50e885d599a1bc0e0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000055555555000000000000000000000000000000000000000000000000000000002aaaaaaa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient Power
  says: the set of three validators with 50%, 33.3% and 16.7% is the stored one; an unsigned batch stops only at
    the power check
  for:
  - evidence-2
  - what
- id: update
  tx: '0xbf2dd46773c72c2c068e66e88f245d6cf7fdf6600728e5cda8930fd1facdb021'
  to: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  ok: true
  says: the transaction that installed set 15
  for:
  - evidence-2
  - what
- id: updatelog
  logs: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  topic: '0xb7ca5e46e360950244488bf096bf742a1f63183cf1ee5b3b0c53045b6247bf5b'
  from: 19540652
  to: 19540652
  count: 1
  has: 09a2b28a43d06495d7fb8c4686e49f431526e811a448587b39ddf3ce5f46a734
  says: that block's ValsetUpdated event carries the stored checkpoint
  for:
  - evidence-2
- id: checkpoint
  call: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  fn: last_checkpoint()(bytes32)
  is: '0x09a2b28a43d06495d7fb8c4686e49f431526e811a448587b39ddf3ce5f46a734'
  says: the hash of the set in force
  for:
  - notes
- id: logictx
  tx: '0xc10b4d14df3b25e9cda7780d34366844cb4bcc4f696c332f2f4102bea1e2b614'
  to: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  ok: true
  says: the one logic call
  for:
  - what
- id: v0
  code: '0x8bcd6c5b6a76b0c4d381ba0648d4b343215a8ad8'
  is: empty
  says: validator 0x8bcd6c5b has no code
  for:
  - notes
- id: v1
  code: '0xcfa3406843152bbb62d538cf80dfa3aa2b9b9036'
  is: empty
  says: validator 0xcfa34068 has no code
  for:
  - notes
- id: v2
  code: '0x1a77aaec913bef83990f14a50e885d599a1bc0e0'
  is: empty
  says: validator 0x1a77aaec has no code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
- id: title
  source: '0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b'
  file: Compass-EVM.vy
  line: 5
  has: '@title Compass-EVM'
  says: the source is titled Compass-EVM; written Compass_EVM here because a name is an identifier
  for:
  - name
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-dcc2165b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Refuter agreed'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter agreed"
  claims: "d8f7aa31c5c0c954f4d41612ed7dfca5e0d27104948b54959c4c9ffc4db14867"
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover validators need 2/3 power, update_valset needs current signatures, stored set 15 is 50/33.3/16.7%, events show no deposit/batch; no owner."
  claims: "0f15fe326fe4910f431f50304cb7f3d5f6621e5953092ae27562ad59e65e9362"
---

## What happens

Users send tokens into this bridge, and it pays them out only on validators' signatures worth two thirds of the power. If more than a third of the power takes real code, payouts and changes of the set stop for good, and users can't make a validator vouch. There is no owner or upgrade. Never used.

## Evidence

- [The source](https://etherscan.io/address/0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b#code) compares each validator with the address ecrecover returns and needs two thirds of the power.
- [The set installed last](https://etherscan.io/tx/0xbf2dd46773c72c2c068e66e88f245d6cf7fdf6600728e5cda8930fd1facdb021) has three validators, with 50%, 33.3% and 16.7% of the power.
- [update_valset](https://etherscan.io/address/0xdcc2165bb534d48aa5abba5e73a7934b895fdd8b#code) stores a new set after the current validators' signatures pass, whoever sends it.

## Reviewer notes

### Mechanism

check_validator_signatures (Compass-EVM.vy lines 110-120) skips entries with v = 0, requires ecrecover to return the validator at that place (103-105), adds its power and needs 2,863,311,530, two thirds of 2^32. submit_batch (195-215), submit_logic_call (168-183) and update_valset (141-164) check the supplied set against last_checkpoint, then the signatures. None reads msg.sender, and update_valset is the one way to change the set.

The set in force, number 15, is 0x8bcd6c5b with 2,147,483,648, 0xcfa34068 with 1,431,655,765 and 0x1a77aaec with 715,827,882, decoded from the update transaction. The first is needed for every quorum: the other two hold half. If only one of the others moves, the first and the remaining one still reach the threshold and can replace it. A user who submits cannot make a validator's account vouch: third-party.

State: open. A batch without signatures passes the deadline, batch number and stored set and stops at the power check. The event counter is 2: the set update and one logic call, both of March 2024. A deposit or a batch would have raised it, so none was made. Whether the team still uses this address is not known.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): nothing can be updated without the validators' quorum. compass-061a4424, compassevm-7f859e0a and compassevm-bcd0f2fb, the same design, are rated CRITICAL too.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call that replaces the set: last_checkpoint is written in the constructor and in update_valset, which needs the signatures; no owner, admin or upgrade path. The row's issue fixed-signer becomes rotate-signer-before-migrating because update_valset exists.
- Ruled out: a caller gate that lets the validators vouch in their own transaction: no signed function reads msg.sender.
- Ruled out: an ERC-1271 path: verify_signature has only ecrecover (line 105).
- Ruled out: a closed path: no pause; the stored set is accepted at the block.
- Ruled out: tokens at stake at the block: no deposit is recorded. Tokens sent by a plain transfer were not listed.
- Ruled out: a signature checked again later: each is checked in the call that uses it.
- Ruled out: a fixed gas amount: ecrecover is the compiler's builtin.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
