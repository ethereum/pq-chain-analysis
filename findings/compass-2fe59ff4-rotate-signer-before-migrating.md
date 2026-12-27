---
id: compass-2fe59ff4-rotate-signer-before-migrating
format: 2
title: Paloma's replaced bridge stops for good if its validators move to real code
status: candidate
severity: CRITICAL
justification: 'Replaced but open: no owner or upgrade, so tokens sent in lock for good if over a third of validator
  power migrates.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  name: Compass
  project: volume-finance
  code: verified
  code_url: https://etherscan.io/address/0x2fe59ff4f13ea42444b3bab28bdd69878d38010f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Tell users to send nothing through this bridge, only through the newer one, before validators move accounts
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  file: Compass.vy
  line: 112
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: each signature is recovered with ecrecover and compared with the validator address, with no other way for
    a signer with code
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  file: Compass.vy
  line: 127
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: the validators that sign must hold the threshold power, two thirds of 2^32 (line 16)
  for:
  - evidence-1
  - what
- id: stored
  source: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  file: Compass.vy
  line: 162
  has: assert self.last_checkpoint == self.make_checkpoint(consensus.valset), "Incorrect Checkpoint"
  says: the supplied validator set must match the stored checkpoint
  for:
  - evidence-2
- id: rotate
  source: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  file: Compass.vy
  lines:
  - 149
  - 167
  has: self.check_validator_signatures(consensus, new_checkpoint)
  says: update_valset stores a new validator set only when the current set signs it
  for:
  - evidence-2
  - justification
  - what
- id: batch
  source: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  file: Compass.vy
  lines:
  - 215
  - 220
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "Tr fail"
  says: submit_batch sends tokens out after the validator signatures are checked
  for:
  - justification
  - what
- id: logic
  source: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  file: Compass.vy
  lines:
  - 185
  - 187
  has: raw_call(args.logic_contract_address, args.payload)
  says: submit_logic_call makes any call after the validator signatures are checked
  for:
  - what
- id: deposit
  source: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  file: Compass.vy
  line: 195
  has: assert ERC20(token).transferFrom(msg.sender, self, amount, default_return_value=True), "TF fail"
  says: send_token_to_paloma escrows deposited tokens in this contract
  for:
  - action
  - justification
  - what
- id: noowner
  call: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner function
  for:
  - justification
  - what
- id: author
  source: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  file: Compass.vy
  line: 8
  has: '@author Volume.Finance'
  says: the verified source names Volume.Finance as its author
  for:
  - project
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  is: '0'
  says: the bridge holds no ETH
  for:
  - notes
- id: evnow
  call: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  fn: last_event_id()(uint256)
  is: '140'
  says: the event counter is 140 at the block
  for:
  - evidence-3
  - what
- id: evbefore
  call: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  fn: last_event_id()(uint256)
  at: 20464421
  is: '139'
  says: the counter was 139 one block before 20,464,422, so no successful call changed it since
  for:
  - evidence-3
  - what
- id: evcount
  source: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  file: Compass.vy
  lines:
  - 188
  - 189
  has: self.last_event_id = event_id
  says: a logic call increments the event counter, as update_valset (169-170), deposits (200-201), batches (222-223)
    and deploy_erc20 (232-233) do
  for:
  - evidence-3
  - what
- id: dep
  call: '0x0314b257811b5496129a42b1d3ee4d409f7a0b4d'
  fn: compass()(address)
  is: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  says: the target of the last logic call still names this bridge as its compass
  for:
  - notes
- id: nodep
  call: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  fn: last_gravity_nonce()(uint256)
  args: []
  is: '0'
  says: the counter that each deposit and each batch raises is 0
  for:
  - evidence-3
  - what
- id: new-id
  call: '0x71956340a586db3afd10c2645dbe8d065dd79ac8'
  fn: compass_id()(bytes32)
  is: '0x3332383138303235000000000000000000000000000000000000000000000000'
  says: Paloma's current Ethereum compass has the later id "32818025"
  for:
  - action
  - justification
  - what
- id: old-id
  call: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  fn: compass_id()(bytes32)
  is: '0x3139333230353434000000000000000000000000000000000000000000000000'
  says: this compass's id is "19320544"
  for:
  - justification
  - what
- id: new-gn
  call: '0x71956340a586db3afd10c2645dbe8d065dd79ac8'
  fn: last_gravity_nonce()(uint256)
  is: '502'
  says: the current compass has taken deposits and batches
  for:
  - action
  - evidence-3
  - what
- id: new-valset
  call: '0x71956340a586db3afd10c2645dbe8d065dd79ac8'
  fn: last_valset_id()(uint256)
  is: '18585'
  says: the current compass's validator set has moved on to id 18585
  for:
  - notes
- id: valset-id
  call: '0x2fe59ff4f13ea42444b3bab28bdd69878d38010f'
  fn: last_valset_id()(uint256)
  is: '1875'
  says: this bridge's validator set is still id 1875
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fe59ff4, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Refuter agrees after the card was rewritten: replaced by 0x71956340 but open, CRITICAL, dormant.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submit_batch and submit_logic_call need validators' ecrecover power of two thirds; only that set replaces itself; deposits stay open though a newer bridge has 502 events and this one none"
  claims: "85672bbe86840f055be1b6f4b3d40af36749251fb0aa514688504ee9d5832eb7"
- who: "reader-192, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submit_batch and submit_logic_call need validators' ecrecover power of two thirds; only that set replaces itself; deposits stay open though a newer bridge has 502 events and this one none"
  claims: "52fdeb900c90c384c37f815ed2a1fed83807fad8ee852aee09db6ab017ef215f"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: all 20 checks pass; batch and logic calls need the validators' ECDSA quorum, and the replaced bridge stays open."
  claims: "52fdeb900c90c384c37f815ed2a1fed83807fad8ee852aee09db6ab017ef215f"
related: []
---

## What happens

This older bridge to Paloma acts only on ECDSA signatures of validators with two thirds of the power. If over a third moves to real code it stops for good: no owner or upgrade, and users cannot make them vouch. A newer bridge replaced it; it never took a deposit, but nothing closes it.

## Evidence

- The [verified source](https://etherscan.io/address/0x2fe59ff4f13ea42444b3bab28bdd69878d38010f#code) recovers each validator signature with ecrecover and needs two thirds of the power to act.
- In the [verified source](https://etherscan.io/address/0x2fe59ff4f13ea42444b3bab28bdd69878d38010f#code), update_valset takes a new validator set only on signatures of the current one.
- The [newer bridge](https://etherscan.io/address/0x71956340a586db3afd10c2645dbe8d065dd79ac8) took 502 deposits and batches; this one took none and last acted in block 20,464,422.

## Reviewer notes

### Mechanism

verify_signature (lines 110-112) compares the validator address with ecrecover of an Ethereum-signed digest. check_validator_signatures (117-127) sums the power of signing validators and requires POWER_THRESHOLD, two thirds of 2^32. The validator set is stored only as last_checkpoint and every signed function first checks the supplied set against it (162, 181, 211). update_valset (149-171) installs a new checkpoint only when the current set signs it. submit_batch (205-226) transfers escrowed tokens and submit_logic_call (176-190) makes any call, both on the same signatures; send_token_to_paloma (193-202) escrows deposits. Paloma's current Ethereum compass is 0x71956340 (id 32818025, validator set 18,585; here id 19320544, set 1,875), so this one is dormant; send_token_to_paloma still takes any caller's tokens. No owner, no admin, no upgrade: Compass is not a proxy, owner() reverts, and the only self-call target, deploy_erc20 (229-234), deploys a token. Anyone can send these transactions, so the users waiting on them cannot make a migrated validator's account vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for validators with code: verify_signature (lines 110-112) has none.
- Ruled out: an owner or upgrade that could change the verification: owner() reverts, the tool read no proxy slot and no admin, and a logic call to itself reaches only deploy_erc20 (line 230).
- Ruled out: a fixed gas amount for the recovery: Vyper's ecrecover at line 112 forwards the gas it needs; no rated gas issue was found.
- Ruled out: use: last_event_id, which every successful external call increments, is 140 at the block and was 139 at block 20,464,421; last_gravity_nonce is 0, so no deposit or batch ever went through it. Tokens sent to it by a plain transfer were not read, so the card says nothing about its token balances.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
