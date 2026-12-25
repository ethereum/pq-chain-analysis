---
id: compass-061a4424-signer-quorum
format: 2
title: Compass token bridge pays out on validators' ECDSA keys
status: confirmed
severity: CRITICAL
justification: Forged validator keys release what it holds; the code cannot change, and nothing shows the validators still sign.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  name: Compass
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the validators sign out any tokens left, and retire this bridge.
evidence_level: source
checks:
- id: ecdsa
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  line: 171
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: a signature counts when ecrecover returns the listed validator's address; there is no other test
  for:
  - evidence-1
  - what
- id: match
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 179
  - 186
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: each signature must come from the validator at its place in the set; one with v = 0 is skipped and adds no power
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  line: 17
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530 # 2/3 of 2^32'
  says: the power that must sign is two thirds of 2^32
  for:
  - evidence-1
  - evidence-2
  - what
- id: power
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  line: 163
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: less than the threshold reverts
  for:
  - evidence-1
  - justification
  - action
- id: checkpoint
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_checkpoint()(bytes32)
  is: '0x4a11dce86ee7f8f1eea675cf87764d94e5e503597f0c684eb56f98b500169528'
  says: the hash of the validator set in force
  for:
  - evidence-2
- id: setid
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_valset_id()(uint256)
  is: '44'
  says: the set in force is number 44
  for:
  - evidence-2
- id: set
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  data: '0x14fe978f00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000a4b0fdd93a1c10be92484dc067d34c627246ca570000000000000000000000007e24006be85dbef1d8bfba862cc9af9f269d35af000000000000000000000000f5cd951e42ba1427b2e24af960b32a878c0614ba00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000057a1eac40000000000000000000000000000000000000000000000000000000055079b7700000000000000000000000000000000000000000000000000000000535679c400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient Power
  says: the set of 1470229188, 1426561911 and 1398176196 power is the stored one; an unsigned batch stops only at the power check
  for:
  - evidence-2
- id: rotate
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 225
  - 247
  has: self.check_validator_signatures(consensus, args_hash)
  says: update_valset stores a new set after the current set's signatures pass
  for:
  - evidence-3
  - justification
  - action
- id: anyone
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  line: 221
  has: must supply valid signatures of constant_powerThreshold
  says: the code states that a caller needs only valid signatures
  for:
  - evidence-3
  - what
- id: batch
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 289
  - 306
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_batch sends the tokens out after the validators' signatures pass; it has no check of the caller
  for:
  - what
- id: logic
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 254
  - 268
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_logic_call makes any call from the bridge after the validators' signatures pass; it has no check of the caller
  for:
  - notes
  - what
- id: deposit
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  lines:
  - 282
  - 287
  has: ERC20(token).transferFrom(msg.sender, self, amount
  says: users send their tokens into the bridge
  for:
  - whose
- id: update
  tx: '0x6b0f17ee8327c92cc84289507c295ddc180b64c5645e2547664ad55a06d6309f'
  to: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  ok: 'true'
  says: the transaction that installed set 44
  for:
  - evidence-2
- id: updatelog
  logs: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  topic: '0xb7ca5e46e360950244488bf096bf742a1f63183cf1ee5b3b0c53045b6247bf5b'
  from: 20891709
  to: 20891709
  has: '0x4a11dce86ee7f8f1eea675cf87764d94e5e503597f0c684eb56f98b500169528'
  count: 1
  says: that block's ValsetUpdated event carries the stored checkpoint
  for:
  - evidence-2
- id: nonce
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_gravity_nonce()(uint256)
  is: '0'
  says: the counter that each token deposit and each batch raises is 0
  for:
  - what
  - notes
- id: events
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: last_event_id()(uint256)
  is: '1'
  says: one event is counted since deployment
  for:
  - notes
- id: feemgr
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: FEE_MANAGER()(address)
  is: '0xf62d5ab8bb6378238c3e67e468809081ad8b77dd'
  says: the fee manager the bridge calls
  for:
  - notes
- id: wired
  call: '0xf62d5ab8bb6378238c3e67e468809081ad8b77dd'
  fn: compass()(address)
  is: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  says: the fee manager names this address as its bridge
  for:
  - notes
- id: val1
  code: '0xa4b0fdd93a1c10be92484dc067d34c627246ca57'
  is: empty
  says: validator 0xa4b0fdd93a1c10be92484dc067d34c627246ca57 has no code
  for:
  - evidence-2
  - notes
- id: val2
  code: '0x7e24006be85dbef1d8bfba862cc9af9f269d35af'
  is: empty
  says: validator 0x7e24006be85dbef1d8bfba862cc9af9f269d35af has no code
  for:
  - evidence-2
  - notes
- id: val3
  code: '0xf5cd951e42ba1427b2e24af960b32a878c0614ba'
  is: empty
  says: validator 0xf5cd951e42ba1427b2e24af960b32a878c0614ba has no code
  for:
  - evidence-2
  - notes
- id: noowner
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: owner()(address)
  reverts: true
  says: 'owner() reverts: the contract has no owner'
  for:
  - what
  - justification
- id: noadmin
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: admin()(address)
  reverts: true
  says: 'admin() reverts: the contract has no admin'
  for:
  - what
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: impl-slot
  storage: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - what
  - justification
- id: admin-slot
  storage: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - what
  - justification
- id: noupgrade
  selector: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - what
  - justification
- id: noupgrade2
  selector: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: set 44 has three validators; largest needed for quorum; no proxy or owner; fee manager guard passes; deposit counter zero; last update October 2024."
  claims: "03a3fed2232e11a9fca98a9727758111dee4e73a8267b5e4ab07ee0f1f4e8ab1"
related:
- compass-061a4424-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens when validators with two thirds of the power sign with ECDSA; it has three. A quantum attacker who derives enough of those keys can take tokens bridged to it and install its own validator set. Its deposit counter is zero.

## Evidence

- The [verified source](https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code) compares each validator with the address ecrecover returns and needs two thirds of the power.
- [Set 44](https://etherscan.io/tx/0x6b0f17ee8327c92cc84289507c295ddc180b64c5645e2547664ad55a06d6309f) has three validators at 34.2%, 33.2% and 32.6% power; the two smaller stay below two thirds.
- In the [verified source](https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code), update_valset stores a new set after the current validators sign it, whoever sends it.

## Reviewer notes

### Mechanism

verify_signature (lines 169-171) recovers an eth_sign digest and compares it with the validator at that index. check_validator_signatures (176-186) skips entries with v = 0, adds the power of each match and requires two thirds of 2^32. submit_batch (290-312) calls reserve_security_fee (msg.gas >= gas_estimate and FeeManager.reserve_security_fee), checks the deadline, last_batch_id[token] < batch_id and matching lengths, compares the supplied set to last_checkpoint, then checks signatures and transfers tokens. submit_logic_call (255-272) calls FeeManager.transfer_fees, checks the deadline and message_id_used, the checkpoint and signatures, sets slc_switch, calls and clears it. update_valset (226-250) calls reserve_security_fee, requires a higher valset_id, the new set's power >= threshold, the checkpoint and signatures, then stores the checkpoint. compass_update_batch (418-434), deploy_contract (437-452) and bridge_community_tax_to_paloma (391-408) check the deadline, replay guard, checkpoint and signatures; deploy_erc20 (323-328) is only callable by itself. send_token_to_paloma (282-287) takes tokens from its caller without a signature. The signed functions do not check msg.sender; the signed relayer is not compared with the sender. The set in force is 0xa4b0fdd9 (34.23%), 0x7e24006b (33.21%) and 0xf5cd951e (32.55%), decoded from the update transaction; all three accounts have no code. 0xa4b0fdd9 is needed for any quorum: the other two hold 65.77%, below two thirds; if one of those two is replaced, the remaining pair still reaches the threshold. At the block last_checkpoint is 0x4a11..., set 44, event 1 and gravity nonce 0; it holds no ETH or priced token, and the deposit counter is zero. The fee manager names this address, and the unsigned-batch check reaches the power check, so the fee guard passes. A forger sends a batch to itself and users lose tokens bridged to the contract. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and the validators last signed in October 2024.

### Checks

- eth_getCode at block 26,700,000: 10,438 bytes
- EIP-1967 implementation and admin slots zero; owner() and admin() revert; no upgradeTo or upgradeToAndCall selector; not a proxy
- Sourcify for 0x061a44249c2050adcdeb8ab09213b3e6510cd43f: verified, name Compass
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0; deposit counter 0
- set 44: validators 0xa4b0fdd9, 0x7e24006b and 0xf5cd951e, powers 1,470,229,188, 1,426,561,911 and 1,398,176,196; all three accounts have no code
- checkpoint 0x4a11..., event 1, gravity nonce 0; the fee manager names this address
- Ruled out: a way to pass the check without the keys: each signature is compared with the stored validator; no ERC-1271.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.
