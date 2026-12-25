---
id: compass-evm-652bf77d-signer-quorum
format: 2
title: Compass bridge releases tokens on validators' ECDSA keys
status: confirmed
severity: CRITICAL
justification: Forged validator keys release tokens and run calls; the code cannot change, and nothing shows the validators still sign.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  name: CompassEVM
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum validator signatures and move users to it.
evidence_level: source
checks:
- id: recover
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 105
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: each signature is recovered with ecrecover and compared with the validator address
  for:
  - evidence-1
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
  - what
- id: threshold
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 13
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530'
  says: the power threshold is 2,863,311,530, two thirds of 2^32
  for:
  - evidence-1
  - what
- id: power
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 120
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: the signatures must reach the power threshold or the call reverts
  for:
  - evidence-1
- id: checkpoint
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 155
  has: assert self.last_checkpoint == self.make_checkpoint(consensus.valset), "Incorrect Checkpoint"
  says: the supplied validator set must match the stored checkpoint
  for:
  - evidence-2
- id: update
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 141
  - 164
  has: self.check_validator_signatures(consensus, new_checkpoint)
  says: update_valset installs a new set only on signatures of the current set
  for:
  - evidence-2
  - justification
  - action
- id: anyone
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 137
  has: must supply valid signatures of constant_powerThreshold
  says: the code states that a caller needs only valid signatures
  for:
  - evidence-2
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
- id: batch
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 195
  - 215
  has: 'def submit_batch(consensus: Consensus, token: address, args: TokenSendArgs, batch_id: uint256, deadline: uint256):'
  says: users or relayers send the signed batch to this external function
  for:
  - what
- id: batch-pay
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 211
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "Tr fail"
  says: a signed batch transfers tokens to the receivers named in it
  for:
  - what
- id: logic
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  lines:
  - 168
  - 183
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_logic_call runs its logic call only after the validator signature check
  for:
  - what
- id: title
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  line: 5
  has: '@title Compass-EVM'
  says: the verified source titles the contract Compass-EVM; the identifier drops the hyphen
  for:
  - name
- id: owner-absent
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: owner()(address)
  reverts: 'true'
  says: the contract has no owner function
  for:
  - what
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
- id: cp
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
  - notes
- id: no-1271
  bytecode: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  has: 1626ba7e
  absent: 'true'
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: skip
  source: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  file: Compass-EVM.vy
  has: 'if sig.v != 0:'
  says: a validator that does not sign is skipped, so the others can still reach the threshold
  for:
  - action
  - what
  line: 114
- id: noadmin
  call: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: admin()(address)
  reverts: true
  says: 'admin() reverts: the contract has no admin'
  for:
  - what
  - justification
- id: upd
  tx: '0x3607d266522fb3c4b856bfdf6004aecec67721ab21b10c487ddc37d634e85ab5'
  to: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  ok: true
  says: the last update_valset transaction, mined in June 2024, succeeded
  for:
  - evidence-3
  - what
- id: updlog
  logs: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  topic: '0xb7ca5e46e360950244488bf096bf742a1f63183cf1ee5b3b0c53045b6247bf5b'
  from: 20161683
  to: 20161683
  says: the ValsetUpdated log of that block carries checkpoint 0xc45d..., set 812 and event 550
  for:
  - evidence-3
  - what
  count: 1
  has: c45d5ffda2dc40b6fe3b1f97f2b308c6d3a1b5f43446a6cd45ebab4d0a0550aa
- id: impl-slot
  storage: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - what
  - justification
- id: admin-slot
  storage: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - what
  - justification
- id: noupgrade
  selector: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - what
  - justification
- id: noupgrade2
  selector: '0x652bf77d9f1bda15b86894a185e8c22d9c722eb4'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall selector
  for:
  - what
  - justification
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: set 812 has 25 validators whose powers reach the threshold; no proxy or owner; last update June 2024; 0 ETH and no priced token held."
  claims: "84364b238ba9420d3a5e611ea97795dacef3dffd5eae440fd55fe33ae48094ca"
related:
- compass-evm-652bf77d-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens and runs calls when validators holding two thirds of the power sign with ECDSA. A quantum attacker who derives enough of those keys can send itself what the bridge holds and install its own validator set.

## Evidence

- [verify_signature](https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code) compares each ECDSA recovery with the validator at its index; power must reach 2,863,311,530.
- [update_valset](https://etherscan.io/address/0x652bf77d9f1bda15b86894a185e8c22d9c722eb4#code) replaces the set only on the current set's signatures; it is not a proxy and has no owner.
- The [last update](https://etherscan.io/tx/0x3607d266522fb3c4b856bfdf6004aecec67721ab21b10c487ddc37d634e85ab5) installed set 812 with 25 validators whose powers can reach the threshold.

## Reviewer notes

### Mechanism

verify_signature (103-105) hashes with the eth_sign prefix and compares ecrecover's answer with the expected validator. check_validator_signatures (110-120) walks the supplied list, skips v = 0 entries, requires each signing validator's signature and sums powers until POWER_THRESHOLD (2,863,311,530, two thirds of 2^32). submit_logic_call (169-183) checks the deadline and message_id_used, compares the supplied set to last_checkpoint, checks signatures, then makes the call; submit_batch (196-215) checks the deadline, last_batch_id[token] < batch_id and matching receiver and amount lengths, compares the checkpoint, checks signatures, then transfers tokens. update_valset (142-164) requires new_valset.valset_id > current, the new set's power >= threshold, the current set matching last_checkpoint and the current set's signatures over the new checkpoint, then stores the checkpoint and increments last_event_id. The signed calls do not check msg.sender. The source has no owner, admin or upgrade function; last_checkpoint is written only in __init__ and update_valset. At the block last_valset_id is 812, last_checkpoint is 0xc45d5ffda2dc40b6fe3b1f97f2b308c6d3a1b5f43446a6cd45ebab4d0a0550aa, last_event_id is 550; the set is the 25 validators of the June 2024 update, powers summing 4,294,967,283: a subset whose powers reach the threshold can sign update_valset. Users deposit tokens through send_token_to_paloma (186-193); a forger sends a batch to itself and users lose the tokens held. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the code, users leave only on these signatures, and the last update was June 2024.

### Checks

- eth_getCode at block 26,700,000: 6,309 bytes
- EIP-1967 implementation and admin slots zero; owner() and admin() revert; no upgradeTo or upgradeToAndCall selector; not a proxy
- Sourcify for 0x652bf77d9f1bda15b86894a185e8c22d9c722eb4: verified, name Compass-EVM
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Last update: block 20,161,683, set 812, checkpoint 0xc45d..., event 550; 25 validators, powers sum 4,294,967,283
- Ruled out: a way to pass the check without the keys: each path compares the recovered address; no ERC-1271.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.
