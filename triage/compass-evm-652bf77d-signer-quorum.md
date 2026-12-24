---
id: compass-evm-652bf77d-signer-quorum
format: 2
title: "Compass bridge releases tokens on validators' ECDSA keys"
status: candidate
severity: CRITICAL
justification: "Forged validator keys release tokens and run calls; nobody can change the code, no sign the validators still sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  name: "Compass_EVM"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum validator signatures and move users to it."
evidence_level: source
checks:
- id: "recover"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  line: 105
  has: "return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)"
  says: "each signature is recovered with ecrecover and compared with the validator address"
  for:
  - evidence-1
- id: "check"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  lines: [110, 120]
  has: "assert self.verify_signature(consensus.valset.validators[i], hash, sig), \"Invalid Signature\""
  says: "a mismatched signature reverts and matching signatures add validator power"
  for:
  - evidence-1
  - what
- id: "threshold"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  line: 13
  has: "POWER_THRESHOLD: constant(uint256) = 2_863_311_530"
  says: "the power threshold is 2,863,311,530, two thirds of 2^32"
  for:
  - evidence-1
  - what
- id: "power"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  line: 120
  has: "assert cumulative_power >= POWER_THRESHOLD, \"Insufficient Power\""
  says: "the signatures must reach the power threshold or the call reverts"
  for:
  - evidence-1
- id: "checkpoint"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  line: 155
  has: "assert self.last_checkpoint == self.make_checkpoint(consensus.valset), \"Incorrect Checkpoint\""
  says: "the supplied validator set must match the stored checkpoint"
  for:
  - evidence-2
- id: "update"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  lines: [141, 164]
  has: "self.check_validator_signatures(consensus, new_checkpoint)"
  says: "update_valset installs a new set only on signatures of the current set"
  for:
  - evidence-2
  - justification
  - action
- id: "anyone"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  line: 137
  has: "# Anyone can call this function, but they must supply valid signatures"
  says: "the code states that anyone may send update_valset with the current set's signatures"
  for:
  - evidence-2
- id: "checkpoint-write"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  lines: [159, 160]
  has: "self.last_checkpoint = new_checkpoint"
  says: "update_valset writes the new checkpoint only after the current set's signatures pass"
  for:
  - evidence-2
- id: "batch"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  lines: [195, 215]
  has: "def submit_batch(consensus: Consensus, token: address, args: TokenSendArgs, batch_id: uint256, deadline: uint256):"
  says: "users or relayers send the signed batch to this external function"
  for:
  - what
- id: "batch-pay"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  line: 211
  has: "assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), \"Tr fail\""
  says: "a signed batch transfers tokens to the receivers named in it"
  for:
  - what
- id: "logic"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  lines: [168, 183]
  has: "self.check_validator_signatures(consensus, args_hash)"
  says: "submit_logic_call runs its logic call only after the validator signature check"
  for:
  - what
- id: "title"
  source: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  file: "Compass-EVM.vy"
  line: 5
  has: "@title Compass-EVM"
  says: "the verified source is titled Compass-EVM"
  for:
  - name
- id: "impl-slot"
  storage: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the EIP-1967 implementation slot is zero, so the contract is not a proxy"
  for:
  - justification
  - action
- id: "owner-absent"
  call: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  fn: "owner()(address)"
  reverts: true
  says: "the contract has no owner function"
  for:
  - justification
  - action
- id: "valset-id"
  call: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  fn: "last_valset_id()(uint256)"
  is: 812
  says: "the last validator set id at the block is 812"
  for:
  - notes
- id: "event-id"
  call: "0x652bf77d9f1bda15b86894a185e8c22d9c722eb4"
  fn: "last_event_id()(uint256)"
  is: 550
  says: "the last event id at the block is 550"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- compass-evm-652bf77d-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens and runs calls when validators holding two thirds of the power sign with ECDSA. A quantum attacker who derives enough of those keys can send itself what the bridge holds and install its own validator set.

## Evidence

- [verify_signature](https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code) compares each ECDSA recovery with the validator at its index; power must reach 2,863,311,530.
- [update_valset](https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code) replaces the validator set only on signatures of the current set, whoever sends it; it is not a proxy and has no owner.

## Reviewer notes

### Mechanism

Compass-EVM bridge. update_valset (Compass-EVM.vy 141-164), submit_logic_call (168-183) and submit_batch (195-215) are external; each requires the supplied consensus.valset to hash to last_checkpoint (155, 174, 202) and calls check_validator_signatures (110-120) over the signed hash. check_validator_signatures walks signatures in order; for each sig with v != 0, verify_signature (103-105) recovers over the eth-sign-prefixed digest and requires it to equal consensus.valset.validators[i], adding powers[i]; it reverts Invalid Signature on mismatch and Insufficient Power below POWER_THRESHOLD = 2,863,311,530 (line 13). update_valset installs a new checkpoint on the current set's signatures (157-160), so a migrated validator can be replaced only while the remaining signatures reach the threshold; with no quorum the set cannot change. It is not a proxy, has no owner or admin, and compass_id is immutable; a new deployment is the only other replacement. At the block last_valset_id is 812, last_event_id 550 and the checkpoint is set; no pause function. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and no transaction has reached the bridge since June 2024.

### Checks

- eth_getCode at block 26,700,000: 6,309 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x652bf77d9f1bda15b86894a185e8c22d9c722eb4: verified, name Compass-EVM
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
