---
id: compassevm-bcd0f2fb-rotate-signer-before-migrating
format: 2
title: Compass bridge stops if its largest validator moves to real code first
status: confirmed
severity: CRITICAL
justification: One validator holds 1,992,561,955 of 4,294,967,294 power; the other two cannot reach the threshold
  without it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  name: CompassEVM
  code: verified
  code_url: https://etherscan.io/address/0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Rotate validator 0xcfa34068 out with update_valset before its account moves to real code; every quorum needs
  it.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  line: 98
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: the signer is recovered with ecrecover and compared with the expected address
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  line: 108
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: each signature must come from the validator at its index
  for:
  - evidence-1
  - what
- id: skip
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  line: 107
  has: 'if sig.v != 0:'
  says: a validator that does not sign is skipped, so the others can still reach the threshold
  for:
  - action
- id: threshold
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  lines:
  - 110
  - 113
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: the matched validators must hold POWER_THRESHOLD, two thirds of the power
  for:
  - evidence-1
  - justification
  - what
- id: batch
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  lines:
  - 218
  - 223
  has: self._safe_transfer(token, args.receiver[i], args.amount[i])
  says: submit_batch sends tokens out after the validator signatures pass
  for:
  - what
  - whose
- id: logic
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  lines:
  - 169
  - 171
  has: raw_call(args.logic_contract_address, args.payload)
  says: submit_logic_call makes an arbitrary call after the validator signatures pass
  for:
  - what
- id: rotate
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  lines:
  - 148
  - 153
  has: self.check_validator_signatures(consensus, new_checkpoint)
  says: update_valset installs a new set only when the current validators sign it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: anyone
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  line: 130
  has: '# Anyone can call this function'
  says: the code states that anyone may send update_valset; the signed functions check no caller
  for:
  - what
- id: deposit
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  line: 189
  has: self._safe_transfer_from(token, msg.sender, self, amount)
  says: users deposit tokens into the contract to bridge them
  for:
  - what
  - whose
- id: cp
  call: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  fn: last_checkpoint()(bytes32)
  is: '0x876460f2029e1f534d49bd440fffb1f0f5cc91eb933f367267974bddd279ea49'
  says: a validator set checkpoint is stored at the block
  for:
  - evidence-2
- id: vsid
  call: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  fn: last_valset_id()(uint256)
  is: '9'
  says: the stored validator set is number 9
  for:
  - notes
- id: powers
  call: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  data: '0x1029ae6f00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000003b9ac9ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000003000000000000000000000000cfa3406843152bbb62d538cf80dfa3aa2b9b90360000000000000000000000008bcd6c5b6a76b0c4d381ba0648d4b343215a8ad80000000000000000000000001a77aaec913bef83990f14a50e885d599a1bc0e000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000076c41523000000000000000000000000000000000000000000000000000000004dd9e04a000000000000000000000000000000000000000000000000000000003b620a910000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient Power
  says: the stored powers are 1,992,561,955, 1,306,124,362 and 996,280,977; an unsigned call passes the checkpoint
    and stops at the power check
  for:
  - justification
  - notes
  - what
- id: title
  source: '0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00'
  file: Compass-EVM.vy
  line: 3
  has: '@title Compass-EVM'
  says: the verified source titles the contract Compass-EVM; the identifier drops the hyphen
  for:
  - name
- id: val1-code
  code: '0xcfa3406843152bbb62d538cf80dfa3aa2b9b9036'
  is: empty
  says: validator 0xcfa3406843152bbb62d538cf80dfa3aa2b9b9036 of the deployed set has no code at the block
  for:
  - notes
- id: val2-code
  code: '0x8bcd6c5b6a76b0c4d381ba0648d4b343215a8ad8'
  is: empty
  says: validator 0x8bcd6c5b6a76b0c4d381ba0648d4b343215a8ad8 of the deployed set has no code at the block
  for:
  - notes
- id: val3-code
  code: '0x1a77aaec913bef83990f14a50e885d599a1bc0e0'
  is: empty
  says: validator 0x1a77aaec913bef83990f14a50e885d599a1bc0e0 of the deployed set has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342, Claude
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-199, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Compass-EVM bridge: releases tokens and runs calls only when validators with two thirds of the power
    sign with ECDSA; only their signatures replace the set (update_valset), so the author moved the row from fixed-signer
    to rotate-signer-before-migrating: PQ-17 INFORMATIONAL, funds-locked, unfixed: third-party (anyone sends; users
    cannot make validators vouch). Correction by the reader on the refuter''s unsure answer (key-state): the three
    validators of the deployed set, read from the constructor arguments and the one later call (XATU), have no code
    at the block; added as checks and a note. Used once after deployment, in 2023 (XATU lead).'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Compass-EVM bridge: releases tokens and runs calls only when validators with two thirds of the power sign with ECDSA; only their signatures replace the"
  claims: "aa47b4bbfcf9fb13d1015f8e1b3e29beba8e1407ceaa09a260bc645b62e8f469"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (update_valset), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "88cbe2a1974d621186a5a19a9ad241312eb0c8963ba70832b0f25d7628d007e7"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks and header facts re-ran ok: ECDSA-only two-thirds power quorum, update_valset replaces the set, no owner; the powers check shows 0xcfa34068 in every quorum."
  claims: "226e797366e1814827c7257581022a48e9e7ec04ff77a8e48d1cd6fff51a3207"
related: []
---

## What happens

This bridge releases tokens and runs calls only when validators with two thirds of the power sign with ECDSA. Only they replace the set; 0xcfa34068 holds 1,992,561,955 of 4,294,967,294 power, so every quorum needs it. If it moves to real code first, nothing passes and users cannot make it vouch.

## Evidence

- The [verified source](https://sourcify.dev/#/lookup/0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00) compares each recovered signer with the validator list and needs two thirds of the power.
- In the [verified source](https://sourcify.dev/#/lookup/0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00), update_valset installs a new set only with the current validators' signatures.

## Reviewer notes

### Mechanism

verify_signature (lines 96-98) recovers an eth_sign digest with ecrecover and compares it with the validator at that index. check_validator_signatures (103-113) skips entries with v = 0, adds the power of each matched validator and requires POWER_THRESHOLD, 2/3 of 2^32. submit_batch (207-224) and submit_logic_call (160-172) check the supplied valset against last_checkpoint, then the signatures, then transfer tokens or make an arbitrary call. update_valset (135-155) replaces the checkpoint only when the current valset signs the new one. Neither function checks msg.sender. Tokens enter through send_token_to_paloma (187-192) from users. The contract is not upgradeable and has no owner or admin. The stored set (valset 9) is 0xcfa34068, 0x8bcd6c5b and 0x1a77aaec with powers 1,992,561,955, 1,306,124,362 and 996,280,977; the other two sum to 2,302,405,339, below the 2,863,311,530 threshold, so every quorum needs 0xcfa34068. If it moves to real code first, neither a release nor a new set can pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: verify_signature has only ecrecover (line 98).
- Ruled out: an owner or admin reset: the scaffold read no proxy, no owner() and no admin(); the source has no such function.
- Ruled out: a gas amount fixed in code: ecrecover is a Vyper builtin that forwards gas, so nothing breaks by itself.
- Ruled out: signature-rechecked: signatures are checked in the same call that uses them.
- Ruled out: no logs from this address in blocks 26,437,000 to 26,438,999; its earlier use is not established. last_valset_id is 9 at the block.
- Ruled out: a validator that already has code: the three validators of the set given at deployment and in the one later call (read from their calldata in XATU) are 0xcfa34068, 0x8bcd6c5b and 0x1a77aaec, and none has code at the block. Use: one call since its deployment at block 18,243,414, at block 18,243,745 (2023), a lead from XATU and not a card fact.
- The stored set (valset 9) has powers 1,992,561,955, 1,306,124,362 and 996,280,977; the other two sum to 2,302,405,339, below the 2,863,311,530 threshold, so every quorum needs 0xcfa34068 (check powers: the checkpoint matches, and a power changed by 1 reverts Incorrect Checkpoint).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25); validator 0xcfa34068 holds 1,992,561,955 of 4,294,967,294 power, the other two 2,302,405,339, below the 2,863,311,530 threshold.
- 2026-12-25: re-rated HIGH to CRITICAL (R4, one validator in every quorum, 2026-12-25).
