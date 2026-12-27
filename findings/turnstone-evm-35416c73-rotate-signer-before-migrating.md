---
id: turnstone-evm-35416c73-rotate-signer-before-migrating
format: 2
title: Bridged tokens lock if a third of validators move to real code
status: candidate
severity: CRITICAL
justification: If over a third of validator power takes real code, escrowed tokens lock; only those validators can
  replace keys.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  name: Turnstone_EVM
  code: verified
  code_url: https://etherscan.io/address/0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have validators move escrowed tokens to a bridge whose checks can change, or rotate out any validator before
  its account takes real code.
evidence_level: source
checks:
- id: name-src
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 3
  has: '@title Turnstone-EVM'
  says: the verified source titles the contract Turnstone-EVM
  for:
  - name
- id: recover
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 98
  has: return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)
  says: each signature is recovered with ecrecover and compared with the validator address
  for:
  - evidence-1
  - justification
  - what
- id: check
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  lines:
  - 103
  - 113
  has: assert self.verify_signature(consensus.valset.validators[i], hash, sig), "Invalid Signature"
  says: a signature that does not recover its validator reverts; matching ones add that validator's power
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 11
  has: 'POWER_THRESHOLD: constant(uint256) = 2_863_311_530'
  says: the power threshold is 2,863,311,530, two thirds of 2^32
  for:
  - evidence-1
  - what
- id: power
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 113
  has: assert cumulative_power >= POWER_THRESHOLD, "Insufficient Power"
  says: the signatures must reach the power threshold or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: checkpoint
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 148
  has: assert self.last_checkpoint == self.make_checkpoint(consensus.valset), "Incorrect Checkpoint"
  says: the supplied validator set must match the stored checkpoint
  for:
  - evidence-2
- id: update
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  lines:
  - 135
  - 155
  has: self.check_validator_signatures(consensus, new_checkpoint)
  says: update_valset installs a new set only on signatures of the current set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: checkpoint-write
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 153
  has: self.last_checkpoint = new_checkpoint
  says: update_valset writes the new checkpoint after the signature check
  for:
  - evidence-2
  - justification
- id: anyone
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 130
  has: '# Anyone can call this function, but they must supply valid signatures'
  says: the code states anyone may send update_valset with the current set's signatures
  for:
  - what
- id: batch
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  lines:
  - 207
  - 218
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_batch, external with no caller gate, checks the validators' signatures before paying
  for:
  - justification
  - what
- id: batch-pay
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 223
  has: self._safe_transfer(token, args.receiver[i], args.amount[i])
  says: a signed batch transfers tokens to the receivers it names
  for:
  - what
- id: logic
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  lines:
  - 160
  - 169
  has: self.check_validator_signatures(consensus, args_hash)
  says: submit_logic_call, external with no caller gate, checks the validators' signatures first
  for:
  - action
  - justification
  - what
- id: logic-call
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 171
  has: raw_call(args.logic_contract_address, args.payload)
  says: a signed logic call makes an arbitrary call from the contract, which can move its tokens
  for:
  - action
- id: deposit
  source: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  file: Turnstone-EVM.vy
  line: 189
  has: self._safe_transfer_from(token, msg.sender, self, amount)
  says: send_token_to_paloma pulls the depositing user's tokens into the contract
  for:
  - what
  - whose
- id: valset-id
  call: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  fn: last_valset_id()(uint256)
  is: 12536
  says: the last validator set id at the block is 12,536
  for:
  - evidence-3
- id: checkpoint-call
  call: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  fn: last_checkpoint()(bytes32)
  is: '0x16601954a23b11319d6b29068d3ef37368cfb31d6c0d737c36594a2a8d85d49e'
  says: the stored checkpoint is set at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: code
  code: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  is: contract
  bytes: 6563
  says: the address runs 6,563 bytes of contract code
  for:
  - evidence-2
- id: no-proxy
  storage: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero
  for:
  - evidence-2
  - justification
  - what
- id: no-owner
  call: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner function
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: all-gas
  bytecode: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  has: 60015afa
  says: the call to the ecrecover precompile passes all remaining gas
  for:
  - notes
- id: set-now
  call: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  data: '0x0ffc0bdb00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000035416c737fe972ec0bb9fb18a0ddd4a24a9990de00000000000000000000000000000000000000000000000000000000000007400000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000030f8000000000000000000000000000000000000000000000000000000000000000900000000000000000000000014aa448c2c918c4427c5671028b63bc17f6132d500000000000000000000000011b6c349d67244e2d62d1cb2f8460226b492cceb0000000000000000000000007b7287710104f4e7f5ff4f6bd2ddd399cab2d099000000000000000000000000a4b0fdd93a1c10be92484dc067d34c627246ca570000000000000000000000007e24006be85dbef1d8bfba862cc9af9f269d35af00000000000000000000000063798ad4eb791a8247bb522bce38062e41f7ce26000000000000000000000000b861a44eaef847652c1d5f3b8afe8661bce58b1600000000000000000000000012e3ac8ac7d8754590eacb0413c91339815cd7b50000000000000000000000001ad90db98da083e117d5f62a1673fc0f3a5930ca00000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000026c090d000000000000000000000000000000000000000000000000000000000265545ae00000000000000000000000000000000000000000000000000000000249c5b7400000000000000000000000000000000000000000000000000000000230025540000000000000000000000000000000000000000000000000000000022fdba83000000000000000000000000000000000000000000000000000000001ebc1b0100000000000000000000000000000000000000000000000000000000116a2b8700000000000000000000000000000000000000000000000000000000105728140000000000000000000000000000000000000000000000000000000007d27f9700000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Insufficient Power
  says: 'the nine validators of set 12,536 match the stored checkpoint: a batch that names them without signatures
    stops only at the power check'
  for:
  - evidence-3
- id: set-tx
  tx: '0x7b0ffd6c92633209a1855565adc267616edadcbd43750a80afb26e09930c911e'
  to: '0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de'
  ok: true
  says: the transaction that installed set 12,536, in block 17,914,135
  for:
  - evidence-3
- id: validator-1
  code: '0x14aa448c2c918c4427c5671028b63bc17f6132d5'
  is: empty
  says: validator 1 of the set, with 15.1% of the power, has no code at the block
  for:
  - evidence-3
- id: validator-2
  code: '0x11b6c349d67244e2d62d1cb2f8460226b492cceb'
  is: empty
  says: validator 2 of the set, with 15.0% of the power, has no code at the block
  for:
  - evidence-3
- id: validator-3
  code: '0x7b7287710104f4e7f5ff4f6bd2ddd399cab2d099'
  is: empty
  says: validator 3 of the set, with 14.3% of the power, has no code at the block
  for:
  - evidence-3
- id: validator-4
  code: '0xa4b0fdd93a1c10be92484dc067d34c627246ca57'
  is: empty
  says: validator 4 of the set, with 13.7% of the power, has no code at the block
  for:
  - evidence-3
- id: validator-5
  code: '0x7e24006be85dbef1d8bfba862cc9af9f269d35af'
  is: empty
  says: validator 5 of the set, with 13.7% of the power, has no code at the block
  for:
  - evidence-3
- id: validator-6
  code: '0x63798ad4eb791a8247bb522bce38062e41f7ce26'
  is: empty
  says: validator 6 of the set, with 12.0% of the power, has no code at the block
  for:
  - evidence-3
- id: validator-7
  code: '0xb861a44eaef847652c1d5f3b8afe8661bce58b16'
  is: empty
  says: validator 7 of the set, with 6.8% of the power, has no code at the block
  for:
  - evidence-3
- id: validator-8
  code: '0x12e3ac8ac7d8754590eacb0413c91339815cd7b5'
  is: empty
  says: validator 8 of the set, with 6.4% of the power, has no code at the block
  for:
  - evidence-3
- id: validator-9
  code: '0x1ad90db98da083e117d5f62a1673fc0f3a5930ca'
  is: empty
  says: validator 9 of the set, with 3.1% of the power, has no code at the block
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Turnstone-EVM, a bridge to Paloma: payouts, calls and set updates need two thirds of the stored
    validators'' power, and only those validators can replace the set. Depositors lose if more than a third of the
    power migrates, and no upgrade exists, so CRITICAL by the owner''s ruling of 2026-12-25 on signers who replace
    their own keys; issue changed to rotate-signer-before-migrating. The refuter was unsure only about the validators
    and the use. I decoded set 12,536 from its installing transaction: nine accounts, none with code, matching the
    checkpoint. The last call was in August 2023 and XATU lists no token sent to it, but deposits stay open. Both
    answers are on the card.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify_signature compares ecrecover with each validator; update_valset needs the current set's signatures; the set of tx 0x7b0ffd6c still matches the checkpoint; no owner or proxy"
  claims: "bf0c200f252b5ac8ef1c97b33d03e1cf18715f23f58f7d64283604d93361107b"
- who: "reader-192, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify_signature compares ecrecover with each validator; update_valset needs the current set's signatures; the set of tx 0x7b0ffd6c still matches the checkpoint; no owner or proxy"
  claims: "b4e4d25db6514549d5c518adb72529b81298f1107aa43f4845b972db46d5464a"
related: []
---

## What happens

Token batches, logic calls and validator-set updates need signatures of two thirds of validator power; anyone sends them. A validator whose account has real code fails (an EIP-7702 delegation still recovers); submitters can't make it vouch. If over a third of power migrates, deposits lock for good.

## Evidence

- [verify_signature](https://etherscan.io/address/0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de#code) compares each ECDSA recovery with the validator at its index; signed power must reach 2,863,311,530 of 2^32.
- [update_valset](https://etherscan.io/address/0x35416c737fe972ec0bb9fb18a0ddd4a24a9990de#code) replaces the validator set only on signatures of the current set; the contract is not a proxy and has no owner.
- [Its validator set](https://etherscan.io/tx/0x7b0ffd6c92633209a1855565adc267616edadcbd43750a80afb26e09930c911e) is number 12,536, installed in August 2023: nine accounts, none with code at the block. It holds no ETH.

## Reviewer notes

### Mechanism

Turnstone-EVM is a bridge to Paloma. send_token_to_paloma (lines 187-192) pulls the caller's tokens into the contract. They leave only by submit_batch (207-224), which transfers tokens to the receivers a signed batch names, or submit_logic_call (160-172), which makes an arbitrary call; deploy_erc20 (227-228) only the contract itself can call. Both, and update_valset (135-155), require the supplied valset to hash to last_checkpoint (148, 165, 214) and call check_validator_signatures (103-113): for each signature with v != 0, verify_signature (96-98) recovers the address over the eth-signed digest with ecrecover and asserts it equals validators[i], adding powers[i]; the sum must reach POWER_THRESHOLD 2,863,311,530 (line 11), two thirds of 2^32. Under EIP-8151 a validator whose account has real code recovers nothing; the submitter can skip it (v = 0), so the path fails only when more than a third of power has real code. update_valset writes a new checkpoint only on the current set's signatures (152-153). No proxy, no owner, TURNSTONE_ID immutable, so no other update path exists. The three functions have no caller gate (line 130), so users or relayers submit validator signatures and cannot make a validator vouch: unfixed third-party. ecrecover gets all remaining gas (PUSH1 1, GAS, STATICCALL).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: verify_signature compares the ecrecover result only (line 98), and the runtime code has no ERC-1271 selector.
- Ruled out: a fixed-gas failure with nobody migrating: the code calls the precompile with all remaining gas (bytes 60015afa).
- Ruled out: an update path besides the validators: no EIP-1967 implementation, owner() reverts, and last_checkpoint is written only in the constructor (84) and update_valset (153).
- Ruled out: a closed path: there is no pause, and deposits stay open. The nine validators of set 12,536 match the checkpoint, and none has code. The bridge is dormant: a public trace table lists eight calls to it, the last in block 17,914,135 (August 2023), and no ERC-20 transfer to it.
- Ruled out: a direct exit for depositors: no function moves tokens out without the validators' signatures; deploy_erc20 asserts msg.sender == self (line 228).
- Ruled out: the row's root issue fixed-signer: the set is stored as a checkpoint that update_valset replaces, so the root issue is rotate-signer-before-migrating, as on the Compass-EVM cards of the same team's code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
