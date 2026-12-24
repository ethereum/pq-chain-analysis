---
id: compass-evm-7f859e0a-signer-quorum
format: 2
title: "Compass bridge moves tokens on validators' forgeable ECDSA keys"
status: candidate
severity: CRITICAL
justification: "Forged validator keys release tokens and run calls; nobody can change the code, no sign the validators still sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  name: "CompassEVM"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f859e0a7a365c58a6b71673ab2d48325576d21a#code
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
action: "Deploy a bridge that checks post-quantum validator signatures and move users to it."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  file: "Compass-EVM.vy"
  has: "return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)"
  says: "each validator signature is recovered with ecrecover and compared with the expected address"
  line: 105
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  file: "Compass-EVM.vy"
  has: "assert self.verify_signature(consensus.valset.validators[i], hash, sig), \"Invalid Signature\""
  says: "the signature at each index must come from the validator at that index"
  line: 115
  for:
  - evidence-1
- id: "power"
  source: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  file: "Compass-EVM.vy"
  has: "POWER_THRESHOLD: constant(uint256) = 2_863_311_530"
  says: "the threshold is 2,863,311,530, two thirds of 2^32"
  line: 13
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "threshold"
  source: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  file: "Compass-EVM.vy"
  has: "assert cumulative_power >= POWER_THRESHOLD, \"Insufficient Power\""
  says: "the matched validators must hold at least POWER_THRESHOLD of the power"
  line: 120
  for:
  - evidence-1
- id: "rotate"
  source: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  file: "Compass-EVM.vy"
  has: "self.check_validator_signatures(consensus, new_checkpoint)"
  says: "update_valset installs a new set only when the current validators sign it"
  lines: [142, 164]
  for:
  - evidence-2
  - justification
  - action
- id: "batch"
  source: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  file: "Compass-EVM.vy"
  has: "assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), \"Tr fail\""
  says: "submit_batch transfers tokens out after the validator signatures pass"
  lines: [196, 215]
  for:
  - what
- id: "logic"
  source: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  file: "Compass-EVM.vy"
  has: "raw_call(args.logic_contract_address, args.payload)"
  says: "submit_logic_call makes an arbitrary call after the validator signatures pass"
  lines: [169, 183]
  for:
  - what
- id: "checkpoint"
  source: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  file: "Compass-EVM.vy"
  has: "assert self.last_checkpoint == self.make_checkpoint(consensus.valset), \"Incorrect Checkpoint\""
  says: "the supplied current set must match the stored checkpoint"
  line: 155
  for:
  - what
- id: "upd"
  tx: "0xc9782e79a4ce3bbeca176eb8c696ffb40b9eb32ab13ed85be597bcfe8ae7405f"
  to: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  ok: true
  says: "the last update_valset transaction, mined in June 2024, succeeded"
  for:
  - notes
- id: "vsid"
  call: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  fn: "last_valset_id()(uint256)"
  is: "11"
  says: "the stored validator set is number 11"
  for:
  - notes
- id: "title"
  source: "0x7f859e0a7a365c58a6b71673ab2d48325576d21a"
  file: "Compass-EVM.vy"
  has: "@title Compass-EVM"
  says: "the verified source titles the contract Compass-EVM; the identifier drops the hyphen"
  line: 5
  for:
  - name
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- compassevm-7f859e0a-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens and runs calls when validators with two thirds of the power sign with ECDSA. A quantum attacker who derives enough of those keys can send itself what the bridge holds and choose the next validator set.

## Evidence

- The [verified source](https://etherscan.io/address/0x7f859e0a7a365c58a6b71673ab2d48325576d21a#code) compares each recovered signer with the validator at its index and requires two thirds of the power.
- In the [verified source](https://etherscan.io/address/0x7f859e0a7a365c58a6b71673ab2d48325576d21a#code), update_valset replaces the set only when the current validators sign the new one.

## Reviewer notes

### Mechanism

verify_signature (103-105) hashes with the eth_sign prefix and compares ecrecover's answer with the expected validator. check_validator_signatures (110-120) walks the supplied list, skips v = 0 entries, requires each signing validator's signature and sums powers until POWER_THRESHOLD (2,863,311,530, two thirds of 2^32). submit_logic_call (169-183) and submit_batch (196-215) require the supplied set to hash to last_checkpoint, then the signatures, then call or transfer tokens. update_valset (142-164) installs a new checkpoint only when the current set signs it (line 159) and does not read msg.sender. Tokens enter through send_token_to_paloma (186-193). The source has no owner, admin or upgrade function; last_checkpoint is written only in __init__ and update_valset. At the block last_valset_id is 11 and last_checkpoint is the hash of the three validators of the update at block 20,033,223, power 1,431,655,765 each: two reach the threshold exactly, so one can rotate out but two cannot. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and the validators last signed in June 2024.

### Checks

- eth_getCode at block 26,700,000: 6,309 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x7f859e0a7a365c58a6b71673ab2d48325576d21a: verified, name Compass-EVM
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
