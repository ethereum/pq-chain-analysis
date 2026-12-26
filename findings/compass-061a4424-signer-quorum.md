---
id: compass-061a4424-signer-quorum
format: 2
title: Compass token bridge pays out on validators' ECDSA keys
status: confirmed
severity: CRITICAL
justification: Forged validator keys release what it holds; nobody can change the check, and the validators' payout isn't a fix.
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
action: Have the validators send what it holds to a bridge that checks post-quantum signatures.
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
  reverts: 'true'
  says: 'owner() reverts: the contract has no owner'
  for:
  - what
  - justification
- id: noadmin
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: admin()(address)
  reverts: 'true'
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
  absent: 'true'
  says: the code has no upgradeTo selector
  for:
  - what
  - justification
- id: noupgrade2
  selector: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  fn: upgradeToAndCall(address,bytes)
  absent: 'true'
  says: the code has no upgradeToAndCall selector
  for:
  - what
  - justification
- id: pay-any
  source: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  file: Compass.vy
  line: 306
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "failed transfer"
  says: the signed batch sets the receivers and the amounts, with no cap
  for:
  - justification
  - action
  - notes
- id: pay-all
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  data: '0x14fe978f00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000003c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf0000000000000000000000006813eb9362372eef6200f3b1dbc3f819671cba6900000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000057a1eac40000000000000000000000000000000000000000000000000000000055079b7700000000000000000000000000000000000000000000000000000000535679c40000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c5cbd8d66cede53b7bb245c397dafe2efa4445aeb6665c0934361aa7ff2c1a91c6200ab1bdf4344b40f217546724db430b688ca503b1be43e0d417b5323270971000000000000000000000000000000000000000000000000000000000000001b1d46b45478aef6ea39dfad4853a05bc8dc40dbcab27b73e45f09502473c2f45e23a113ab537f6808eff22df5eaa8aa7617d1acc2f5b384dd321edbba53946f76000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x061a44249c2050adcdeb8ab09213b3e6510cd43f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x17be20f259c6c22abc48c88ba60ed2f038090adc1fab9eb45798ad4557f79194'
  says: a batch signed by two test validators with the largest two powers passes when last_checkpoint holds their set
  for:
  - what
  - justification
  - action
  - notes
- id: pay-two
  call: '0x061a44249c2050adcdeb8ab09213b3e6510cd43f'
  data: '0x14fe978f00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000003c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf0000000000000000000000006813eb9362372eef6200f3b1dbc3f819671cba6900000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000057a1eac40000000000000000000000000000000000000000000000000000000055079b7700000000000000000000000000000000000000000000000000000000535679c40000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b1d46b45478aef6ea39dfad4853a05bc8dc40dbcab27b73e45f09502473c2f45e23a113ab537f6808eff22df5eaa8aa7617d1acc2f5b384dd321edbba53946f76000000000000000000000000000000000000000000000000000000000000001bca3c299b8a21a2af0bc7a24bb105dc46533114a988cb8659e1863693c8c9f2540be6db4469102601179d67539537595590b5d23610dde569890b05590bc1968c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x061a44249c2050adcdeb8ab09213b3e6510cd43f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x17be20f259c6c22abc48c88ba60ed2f038090adc1fab9eb45798ad4557f79194'
  reverts_with: Insufficient Power
  says: the two smaller validators alone stay below the threshold and revert Insufficient Power
  for:
  - what
  - justification
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Checks hold: set 44 has three validators; largest needed for quorum; no proxy or owner; fee manager guard passes; deposit counter zero; last update October 2024.'
  claims: 03a3fed2232e11a9fca98a9727758111dee4e73a8267b5e4ab07ee0f1f4e8ab1
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: three validators, two including the largest reach the threshold; a signed batch passes and the two smaller alone revert; rated MEDIUM."
  claims: "ae58809fe7a82997beba728cb4b3411e6331633c3a92b9264db139f37cb3c9ca"
- who: "skylenet:T-01a2aca1-578f-77c1-9bc8-b12b279626e9, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: check_validator_signatures needs two thirds of power by ecrecover; no owner, admin or upgrade; a test-validator batch passes, the smaller two alone revert"
  claims: "b48807f0fb74ddabae4ea084838e79249e7d33edb75d0944b350d9f3796b52c3"
- who: "skylenet:T-01a2acd2-5a17-7158-8b52-a99a52c26cc1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block 26,700,000: two of three validators' ecrecover signatures pass the power threshold; no owner, admin or upgrade; CRITICAL under R1/R2."
  claims: "b48807f0fb74ddabae4ea084838e79249e7d33edb75d0944b350d9f3796b52c3"
related:
- compass-061a4424-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens when validators with two thirds of the power sign with ECDSA. Two of its three validators, including the largest, can sign a batch of the whole balance to any address and move it to a new bridge. A quantum attacker who derives their keys can take what it holds.

## Evidence

- [The source](https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code) compares each validator with the address ecrecover returns and needs two thirds of the power.
- [update_valset](https://etherscan.io/address/0x061a44249c2050adcdeb8ab09213b3e6510cd43f#code) stores a new set after the current validators' signatures pass, whoever sends it.
- The [last update](https://etherscan.io/tx/0x6b0f17ee8327c92cc84289507c295ddc180b64c5645e2547664ad55a06d6309f) installed set 44 with three validators; the largest holds 1,470,229,188 power.

## Reviewer notes

### Mechanism

verify_signature hashes with the eth_sign prefix and compares ecrecover's answer with the expected validator. check_validator_signatures walks the list, skips v = 0 entries, requires each signing validator's signature and sums powers until POWER_THRESHOLD (2,863,311,530, two thirds of 2^32). submit_logic_call checks the deadline and message_id_used, the checkpoint and signatures, then makes the call; submit_batch checks the deadline, last_batch_id[token] < batch_id and matching receiver and amount lengths, compares the checkpoint, checks signatures, then transfers tokens to the receivers and amounts the signed batch names, with no cap. update_valset requires a higher valset id, the new set's power >= threshold, the current set matching last_checkpoint and its signatures over the new checkpoint, then stores the checkpoint and increments last_event_id. The signed calls do not check msg.sender. No owner, admin or upgrade; last_checkpoint is written only in __init__ and update_valset. At the block last_valset_id is 44, last_checkpoint is 0x4a11dce86ee7f8f1eea675cf87764d94e5e503597f0c684eb56f98b500169528 in slot 1, last_event_id is 1; the set is the three validators of set 44, powers 1,470,229,188, 1,426,561,911 and 1,398,176,196: the two smaller together stay below the threshold, so the largest is needed for any quorum. A batch signed by two test validators with the largest two powers passes when last_checkpoint holds their set; the two smaller alone revert Insufficient Power; an unsigned batch over the stored set reverts Insufficient Power. Users deposit tokens through send_token_to_paloma; a forger sends a batch to itself and users lose the tokens held. Rated CRITICAL (R1/R2, the owner, 2026-12-25): nobody who administers it can change the check. Two of its three validators could sign the whole balance to a new bridge, but the forgeable signers paying out the pool isn't a fix.

### Checks

- eth_getCode at block 26,700,000: 6,309 bytes
- EIP-1967 implementation and admin slots zero; owner() and admin() revert; no upgradeTo or upgradeToAndCall selector; not a proxy
- Sourcify for 0x061a44249c2050adcdeb8ab09213b3e6510cd43f: verified, name Compass
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Last update: set 44, checkpoint 0x4a11..., event 1; validators 0xa4b0..., 0x7e24... and 0xf5cd..., no code
- Ruled out: a way to pass the check without the keys; no ERC-1271.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.
- 2026-12-25: re-rated CRITICAL to MEDIUM (step 3, the lead's ruling on live signers on #5187): two of its three validators can sign a batch of the whole balance to any address; the code itself cannot change.
- 2026-12-25: re-rated MEDIUM to CRITICAL (R1/R2, the owner, 2026-12-25): the signers paying out the pool is not a fix.
