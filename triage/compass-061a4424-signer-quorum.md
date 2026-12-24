---
id: compass-061a4424-signer-quorum
format: 2
title: "Compass token bridge pays out on validators' ECDSA keys"
status: candidate
severity: CRITICAL
justification: "Forged validator keys release what it holds; nobody can change the code, no sign the validators still sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  name: "Compass"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the validators sign out any tokens left, and retire this bridge."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  file: "Compass.vy"
  line: 171
  has: "return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)"
  says: "a signature counts when ecrecover returns the listed validator's address; there is no other test"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  file: "Compass.vy"
  lines: [179, 186]
  has: "assert self.verify_signature(consensus.valset.validators[i], hash, sig), \"Invalid Signature\""
  says: "each signature must come from the validator at its place in the set; one with v = 0 is skipped and adds no power"
  for:
  - evidence-1
  - what
- id: "threshold"
  source: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  file: "Compass.vy"
  line: 17
  has: "POWER_THRESHOLD: constant(uint256) = 2_863_311_530 # 2/3 of 2^32"
  says: "the power that must sign is two thirds of 2^32"
  for:
  - evidence-1
  - evidence-2
  - what
- id: "power"
  source: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  file: "Compass.vy"
  line: 163
  has: "assert cumulative_power >= POWER_THRESHOLD, \"Insufficient Power\""
  says: "less than the threshold reverts"
  for:
  - evidence-1
  - justification
  - action
- id: "checkpoint"
  call: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  fn: "last_checkpoint()(bytes32)"
  is: "0x4a11dce86ee7f8f1eea675cf87764d94e5e503597f0c684eb56f98b500169528"
  says: "the hash of the validator set in force"
  for:
  - evidence-2
- id: "setid"
  call: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  fn: "last_valset_id()(uint256)"
  is: "44"
  says: "the set in force is number 44"
  for:
  - evidence-2
- id: "set"
  call: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  data: "0x14fe978f00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000a4b0fdd93a1c10be92484dc067d34c627246ca570000000000000000000000007e24006be85dbef1d8bfba862cc9af9f269d35af000000000000000000000000f5cd951e42ba1427b2e24af960b32a878c0614ba00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000057a1eac40000000000000000000000000000000000000000000000000000000055079b7700000000000000000000000000000000000000000000000000000000535679c400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Insufficient Power"
  says: "the set of 1470229188, 1426561911 and 1398176196 power is the stored one; an unsigned batch stops only at the power check"
  for:
  - evidence-2
- id: "rotate"
  source: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  file: "Compass.vy"
  lines: [225, 247]
  has: "self.check_validator_signatures(consensus, args_hash)"
  says: "update_valset stores a new set after the current set's signatures pass"
  for:
  - evidence-3
  - justification
  - action
- id: "anyone"
  source: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  file: "Compass.vy"
  line: 221
  has: "# Anyone can call this function, but they must supply valid signatures"
  says: "the code states that anyone may send update_valset with the current set's signatures"
  for:
  - evidence-3
- id: "batch"
  source: "0x061a44249c2050adcdeb8ab09213b3e6510cd43f"
  file: "Compass.vy"
  lines: [289, 306]
  has: "self.check_validator_signatures(consensus, args_hash)"
  says: "submit_batch sends the tokens out after the validators' signatures pass; it has no check of the caller"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- compass-061a4424-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens when validators with two thirds of the power have signed with ECDSA; it has three. A quantum attacker who derives enough of those keys can take what the bridge holds and install its own validator set.

## Evidence

- The [verified source](https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code) compares each validator with the address ecrecover returns and needs two thirds of the power.
- The set [installed last](https://etherscan.io/tx/0x6b0f17ee8327c92cc84289507c295ddc180b64c5645e2547664ad55a06d6309f) has three validators, with 34.2%, 33.2% and 32.6% of the power; the two smaller ones together stay below two thirds.
- In the [verified source](https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code), update_valset stores a new set after the current validators' signatures pass, whoever sends it.

## Reviewer notes

### Mechanism

verify_signature (lines 169-171) recovers an eth_sign digest and compares it with the validator at that index. check_validator_signatures (176-186) skips entries with v = 0, adds the power of each match and requires two thirds of 2^32. submit_batch (290-312), submit_logic_call (255-272), compass_update_batch (418-434), deploy_contract (437-452) and bridge_community_tax_to_paloma (391-408) check the supplied set against last_checkpoint, then the signatures. update_valset (226-250) replaces the checkpoint on the same signatures. None checks msg.sender; the relayer argument is signed but not compared with the sender. The set in force is 0xa4b0fdd9 (34.23%), 0x7e24006b (33.21%) and 0xf5cd951e (32.55%), decoded from the update transaction. 0xa4b0fdd9 is needed for any quorum: the other two hold 65.77%. If only one of those two migrates, the remaining pair still reaches the threshold and can replace it. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and the validators last signed in October 2024.

### Checks

- eth_getCode at block 26,700,000: 10,438 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x061a44249c2050adcdeb8ab09213b3e6510cd43f: verified, name Compass
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
