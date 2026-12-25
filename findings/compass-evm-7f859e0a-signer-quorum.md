---
id: compass-evm-7f859e0a-signer-quorum
format: 2
title: Compass bridge moves tokens on validators' forgeable ECDSA keys
status: confirmed
severity: CRITICAL
justification: Forged validator keys release tokens and run calls; nobody can change the check, and the validators' payout isn't a fix.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  name: CompassEVM
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f859e0a7a365c58a6b71673ab2d48325576d21a#code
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
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: each validator signature is recovered with ecrecover and compared with the expected address
  line: 105
  for:
  - evidence-1
  - what
- id: match
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: the signature at each index must come from the validator at that index
  line: 115
  for:
  - evidence-1
- id: power
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530'
  says: the threshold is 2,863,311,530, two thirds of 2^32
  line: 13
  for:
  - evidence-1
  - what
  - justification
  - action
- id: threshold
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: the matched validators must hold at least POWER_THRESHOLD of the power
  line: 120
  for:
  - evidence-1
- id: rotate
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: self.check_validator_signatures(consensus, new_checkpoint)
  says: update_valset installs a new set only when the current validators sign it
  lines:
  - 142
  - 164
  for:
  - evidence-2
  - justification
  - action
- id: batch
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "Tr fail"
  says: submit_batch transfers tokens out after the validator signatures pass
  lines:
  - 196
  - 215
  for:
  - what
- id: logic
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: raw_call(args.logic_contract_address, args.payload)
  says: submit_logic_call makes an arbitrary call after the validator signatures pass
  lines:
  - 169
  - 183
  for:
  - what
- id: checkpoint
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert self.last_checkpoint == self.make_checkpoint(consensus.valset), "Incorrect Checkpoint"
  says: the supplied current set must match the stored checkpoint
  line: 155
  for:
  - what
- id: upd
  tx: '0xc9782e79a4ce3bbeca176eb8c696ffb40b9eb32ab13ed85be597bcfe8ae7405f'
  to: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  ok: 'true'
  says: the last update_valset transaction, mined in June 2024, succeeded
  for:
  - evidence-3
  - notes
- id: vsid
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: last_valset_id()(uint256)
  is: '11'
  says: the stored validator set is number 11
  for:
  - evidence-3
  - notes
- id: title
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: '@title Compass-EVM'
  says: the verified source titles the contract Compass-EVM; the identifier drops the hyphen
  line: 5
  for:
  - name
- id: skip
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: 'if sig.v != 0:'
  says: a validator that does not sign is skipped, so the others can still reach the threshold
  line: 114
  for:
  - action
  - what
- id: cp
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: last_checkpoint()(bytes32)
  is: '0x0986289b533114ce7340c331bee032152c52c0cfacc6717825350c4e7051ef88'
  says: a validator set checkpoint is stored at the block
  for:
  - evidence-3
  - what
- id: evid
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: last_event_id()(uint256)
  is: '1'
  says: the event counter is 1 at the block, the value the June 2024 update logged
  for:
  - evidence-3
  - what
- id: updlog
  logs: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  topic: '0xb7ca5e46e360950244488bf096bf742a1f63183cf1ee5b3b0c53045b6247bf5b'
  from: 20033223
  to: 20033223
  count: 1
  has: 0986289b533114ce7340c331bee032152c52c0cfacc6717825350c4e7051ef88000000000000000000000000000000000000000000000000000000000000000b0000000000000000000000000000000000000000000000000000000000000001
  says: the one ValsetUpdated log of that block carries checkpoint 0x0986..., set 11 and event 1
  for:
  - evidence-3
  - what
- id: cid
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: compass_id()(bytes32)
  is: '0x3832303435390000000000000000000000000000000000000000000000000000'
  says: the compass identifier is the bytes32 the checkpoint hash was built with
  for:
  - notes
- id: noowner
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: owner()(address)
  reverts: 'true'
  says: 'owner() reverts at the block: the contract has no owner'
  for:
  - what
  - justification
- id: noadmin
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: admin()(address)
  reverts: 'true'
  says: 'admin() reverts at the block: the contract has no admin'
  for:
  - what
  - justification
- id: v1
  code: '0x7e24006be85dbef1d8bfba862cc9af9f269d35af'
  is: empty
  says: validator 0x7e24... of the current set has no code at the block
  for:
  - evidence-3
  - notes
- id: v2
  code: '0xf5cd951e42ba1427b2e24af960b32a878c0614ba'
  is: empty
  says: validator 0xf5cd... of the current set has no code at the block
  for:
  - evidence-3
  - notes
- id: v3
  code: '0xa4b0fdd93a1c10be92484dc067d34c627246ca57'
  is: empty
  says: validator 0xa4b0... of the current set has no code at the block
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: deposit
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  has: assert ERC20(token).transferFrom(msg.sender, self, amount, default_return_value=True), "TF fail"
  says: users transfer tokens into the contract to bridge them
  line: 188
  for:
  - whose
- id: impl-slot
  storage: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - what
  - justification
- id: admin-slot
  storage: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - what
  - justification
- id: noupgrade
  selector: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: upgradeTo(address)
  absent: 'true'
  says: the code has no upgradeTo selector
  for:
  - what
  - justification
- id: noupgrade2
  selector: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  fn: upgradeToAndCall(address,bytes)
  absent: 'true'
  says: the code has no upgradeToAndCall selector
  for:
  - what
  - justification
- id: pay-any
  source: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  file: Compass-EVM.vy
  line: 211
  has: assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), "Tr fail"
  says: the signed batch sets the receivers and the amounts, with no cap
  for:
  - justification
  - action
  - notes
- id: pay-all
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  data: '0x0ffc0bdb00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000b00000000000000000000000000000000000000000000000000000000000000030000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf0000000000000000000000006813eb9362372eef6200f3b1dbc3f819671cba6900000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000055555555000000000000000000000000000000000000000000000000000000005555555500000000000000000000000000000000000000000000000000000000555555550000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b6988b01a4d1f267ba3f09c71933ae45ac6847416da00bf8fc806722fe00ddfe908d65b21e27b63caef12b7ddad242505629984ccb329bd0cb30780927857f638000000000000000000000000000000000000000000000000000000000000001bb58dc179ac4be394947487d76fa09de67db1fd65667241b17b7e08ff5cb636a81e36eabedef0072cde3c54eae746d3c0463b811741e319d9e202184e1116031e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x7f859e0a7a365c58a6b71673ab2d48325576d21a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x5ae24d34f8c72567666fcddaa9f28a6addeba2e066e35d1852ffe931bdee7393'
  says: a batch signed by two test validators passes when last_checkpoint holds their set
  for:
  - what
  - justification
  - action
  - notes
- id: pay-real
  call: '0x7f859e0a7a365c58a6b71673ab2d48325576d21a'
  data: '0x0ffc0bdb00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000b00000000000000000000000000000000000000000000000000000000000000030000000000000000000000007e24006be85dbef1d8bfba862cc9af9f269d35af000000000000000000000000f5cd951e42ba1427b2e24af960b32a878c0614ba000000000000000000000000a4b0fdd93a1c10be92484dc067d34c627246ca5700000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000055555555000000000000000000000000000000000000000000000000000000005555555500000000000000000000000000000000000000000000000000000000555555550000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient Power
  says: an unsigned batch over the stored three-validator set reverts Insufficient Power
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
  note: 'tools/verify_card.py, another model, from --prepare: Checks hold: three equal-power validators, two reach the threshold; no proxy or owner; a June 2024 update installed set 11; 0 ETH and no priced token held.'
  claims: da17969b06c77d6d021fea72fe890b0d6d2bcaa32cbc205624ffa83195c53a7b
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: three validators, two reach the threshold; a signed batch passes with test validators and the stored set reverts unsigned; rated MEDIUM."
  claims: "c1ef6c085f10444520f1a6fd0306bf8269627c79689f67cb6f4080b4719c0b62"
- who: "skylenet:T-01a2aca1-578f-77c1-9bc8-b12b279626e9, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three equal validators, two reach the threshold; no owner, admin or upgrade; a two-validator test batch passes and the stored set reverts unsigned"
  claims: "067bc8a93cca041d285ee4ca7bd12dd1bad75de1e3bc624dd4cf1751068439ec"
- who: "skylenet:T-01a2acd2-5a17-7158-8b52-a99a52c26cc1, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block 26,700,000: two of three validators' ecrecover signatures pass the threshold; no owner, admin or upgrade; CRITICAL under R1/R2."
  claims: "067bc8a93cca041d285ee4ca7bd12dd1bad75de1e3bc624dd4cf1751068439ec"
related:
- compassevm-7f859e0a-rotate-signer-before-migrating
---

## What happens

This bridge pays out tokens and runs calls when validators with two thirds of the power sign with ECDSA. Its three validators can sign a batch of the whole balance to any address and move it to a new bridge. A quantum attacker who derives two keys can take what it holds and install its own set.

## Evidence

- The [verified source](https://etherscan.io/address/0x7f859e0a7a365c58a6b71673ab2d48325576d21a#code) compares each recovered signer with the validator at its index and needs two thirds of the power.
- In the [verified source](https://etherscan.io/address/0x7f859e0a7a365c58a6b71673ab2d48325576d21a#code), update_valset replaces the set only when the current validators sign the new one.
- The [last update](https://etherscan.io/tx/0xc9782e79a4ce3bbeca176eb8c696ffb40b9eb32ab13ed85be597bcfe8ae7405f) installed set 11 with three equal-power validators; two reach the threshold.

## Reviewer notes

### Mechanism

verify_signature (103-105) hashes with the eth_sign prefix and compares ecrecover's answer with the expected validator. check_validator_signatures (110-120) walks the list, skips v = 0 entries, requires each signing validator's signature and sums powers until POWER_THRESHOLD (2,863,311,530, two thirds of 2^32). submit_logic_call (169-183) checks the deadline and message_id_used, the checkpoint and signatures, then makes the call; submit_batch (196-215) checks the deadline, last_batch_id[token] < batch_id and matching receiver and amount lengths, compares the checkpoint, checks signatures, then transfers tokens to the receivers and amounts the signed batch names, with no cap. update_valset (142-164) requires new_valset.valset_id > current, the new set's power >= threshold, the current set matching last_checkpoint and the current set's signatures over the new checkpoint, then stores the checkpoint and increments last_event_id. The signed calls do not check msg.sender. No owner, admin or upgrade; last_checkpoint is written only in __init__ and update_valset. At the block last_valset_id is 11, last_checkpoint is 0x0986289b533114ce7340c331bee032152c52c0cfacc6717825350c4e7051ef88, last_event_id is 1; the set is the three validators of the June 2024 update, power 1,431,655,765 each: two reach the threshold exactly, so two can rotate the third out. A batch signed by two test validators passes when last_checkpoint holds their set; an unsigned batch over the stored set reverts Insufficient Power. Users deposit tokens through send_token_to_paloma (186-193); a forger sends a batch to itself. Rated CRITICAL (R1/R2, the owner, 2026-12-25): nobody who administers it can change the check. Two of its three validators could sign the whole balance to a new bridge, but the forgeable signers paying out the pool isn't a fix.

### Checks

- eth_getCode at block 26,700,000: 6,309 bytes
- EIP-1967 implementation and admin slots zero; owner() and admin() revert; no upgradeTo or upgradeToAndCall selector; not a proxy
- Sourcify for 0x7f859e0a7a365c58a6b71673ab2d48325576d21a: verified, name Compass-EVM
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Last update: block 20,033,223, set 11, checkpoint 0x0986..., event 1; validators 0x7e24..., 0xf5cd... and 0xa4b0..., no code, power 1,431,655,765 each
- Ruled out: a way to pass the check without the keys; no ERC-1271.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.
- 2026-12-25: re-rated CRITICAL to MEDIUM (step 3, the lead's ruling on live signers on #5187): two of its three validators can sign a batch of the whole balance to any address; the code itself cannot change.
- 2026-12-25: re-rated MEDIUM to CRITICAL (R1/R2, the owner, 2026-12-25): the signers paying out the pool is not a fix.
