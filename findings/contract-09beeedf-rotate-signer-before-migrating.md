---
id: contract-09beeedf-rotate-signer-before-migrating
format: 2
title: "Users' tokens stay locked if two of this bridge's validators take real code"
status: confirmed
severity: CRITICAL
justification: "Users' deposits would be locked for good: a payout and a new validator set both need the same validators to sign."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  code: bytecode
  code_url: https://etherscan.io/address/0x09beeedf51aa45718f46837c94712d89b157a9d3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 67
  whose: users
  basis: held
activity:
  txs_90d: 136
impact: funds-locked
unfixed: third-party
action: "Sign new keys into the set with updateValset before a second validator's account takes real code."
evidence_level: bytecode
checks:
- id: prefix
  bytecode: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes signed data with the Ethereum Signed Message prefix before recovering it
  for:
  - justification
  - what
- id: threshold
  bytecode: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  has: 63aaaaaaaa
  says: the power threshold 0xaaaaaaaa, two thirds of 2^32, is pushed in the signature check
  for:
  - what
- id: batch
  selector: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  fn: submitBatch((address[],uint256[],uint256,uint256,address),(uint8,bytes32,bytes32)[],uint256[],address[],uint256[],uint256,address,uint256)
  says: the code has the Gravity bridge's signed batch payout
  for:
  - what
- id: valset
  selector: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  fn: updateValset((address[],uint256[],uint256,uint256,address),(address[],uint256[],uint256,uint256,address),(uint8,bytes32,bytes32)[])
  says: the code has the Gravity bridge's validator set update, signed by the current set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: valset-nonce
  call: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  fn: state_lastValsetNonce()(uint256)
  is: 80
  says: the validator set has been replaced, the latest at nonce 80
  for:
  - action
  - evidence-2
  - justification
- id: deposit
  selector: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  fn: sendToCosmos(address,string,uint256)
  says: users deposit tokens to the bridge with sendToCosmos
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  is: 34011476
  says: the bridge holds about 34 USDT of bridged tokens
  for:
  - whose
- id: no1271
  bytecode: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) call
  for:
  - evidence-2
  - what
- id: no1271-legacy
  bytecode: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) call
  for:
  - evidence-2
  - what
- id: admin
  call: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  fn: getAdminAddress()(address)
  is: '0xd7f771664541b3f647cba2be9ab1bc121beec913'
  says: the admin is the Safe 0xd7f7...c913
  for:
  - what
- id: admin-safe
  call: '0xd7f771664541b3f647cba2be9ab1bc121beec913'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin is a Safe with a threshold of 3
  for:
  - notes
- id: admin-withdraw
  call: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  data: '0x9e281a98000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd7f771664541b3f647cba2be9ab1bc121beec913'
  is: 0x
  says: withdrawToken (0x9e281a98) from the admin Safe moves USDT out
  for:
  - what
- id: other-withdraw
  call: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  data: '0x9e281a98000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x10049c176e29f1ab862cfd9595b743ccbc5f6e09'
  reverts: true
  says: withdrawToken from anyone but the admin reverts
  for:
  - what
- id: tx
  tx: '0x36b9edf535d47558d358793fc4f370520845e2e47ab92446c0f093b69c542e2c'
  to: '0x09beeedf51aa45718f46837c94712d89b157a9d3'
  ok: true
  says: a signed batch payout succeeded at block 26,421,213
  for:
  - evidence-1
  - what
- id: v1
  code: '0x10049c176e29f1ab862cfd9595b743ccbc5f6e09'
  is: empty
  says: validator 0x10049c...6e09 has no code
  for:
  - evidence-1
- id: v2
  code: '0x31ff21396b24326a7a0f0798f14a8fd3456908ac'
  is: empty
  says: validator 0x31ff21...08ac has no code
  for:
  - evidence-1
- id: v3
  code: '0xe72623eb39e8994069d9e7ac6419d6888eecaabd'
  is: empty
  says: validator 0xe72623...cabd has no code
  for:
  - evidence-1
- id: "x-deposit"
  selector: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  fn: "sendToCosmos(address,string,uint256)"
  says: "users deposit tokens to the bridge with sendToCosmos"
  at: 26700000
  for:
  - what
  - justification
  - notes
- id: "x-admin-withdraw"
  call: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  data: "0x9e281a98000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd7f771664541b3f647cba2be9ab1bc121beec913"
  is: "0x"
  says: "withdrawToken (0x9e281a98) from the admin Safe moves USDT out"
  at: 26700000
  for:
  - what
  - justification
  - notes
- id: "x-other-withdraw"
  call: "0x09beeedf51aa45718f46837c94712d89b157a9d3"
  data: "0x9e281a98000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0x10049c176e29f1ab862cfd9595b743ccbc5f6e09"
  reverts: true
  says: "withdrawToken from another account reverts"
  at: 26700000
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09beeedf-r, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: a signature from a validator whose account has real code does not just stop counting;
    relayed, it reverts the whole batch or valset update (''ECDSA: invalid signature''), and counts as absent only
    if relayers drop it (v = 0). Say: ''its signature makes the call revert unless relayers leave it out, and then
    its power no longer counts'' (the card was edited after this answer)'
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified ORAI Gravity-bridge fork: batches and validator-set updates need ECDSA signatures of two
    thirds of the power; updateValset rotates validators (nonce 80); INFORMATIONAL PQ-17, candidate. Refuter objected
    that a validator with code does not just stop counting (an included signature reverts the call); reader reworded
    what-2 to ''can no longer sign''. Check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gravity-fork bytecode with the 2/3 power threshold, signed batch and valset functions and no ERC-1271; the valset has been rotated (nonce 80), so updateValset replaces validators; validators have no code"
  claims: "0eb711e195fd83066e8ab07c7b91617e2f39bedff674a20c01cf2076af4b4eed"
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2/3 power threshold is ~3 of 4; admin Safe withdrawToken is admin-only; no proxy/updater; CRITICAL."
  claims: "ede93ed31174ffd4d6a9a8605b4377522f54925ffcd6ee246f6d8d872dbe155e"
related: []
---

## What happens

This bridge pays users only on ECDSA signatures of validators with two thirds of the power, about three of four. A new set needs the same signatures. If two take real code, both stop for good. The admin Safe can move the tokens, but nothing makes it pay users. A 7702 delegation keeps working.

## Evidence

- A [batch payout](https://etherscan.io/tx/0x36b9edf535d47558d358793fc4f370520845e2e47ab92446c0f093b69c542e2c) carries ECDSA signatures of validators whose accounts have no code.
- The [bytecode](https://etherscan.io/address/0x09beeedf51aa45718f46837c94712d89b157a9d3#code) has updateValset, which takes a set signed by the current one, and no ERC-1271 check.

## Reviewer notes

### Mechanism

Unverified Gravity-bridge code (gravity id oraibridge-1). submitBatch (0x8690ff98), submitLogicCall (0x6941db93) and updateValset (0xaca6b1c1) take the current validator set, check it against the stored checkpoint, and verify signatures over an Ethereum Signed Message hash with ecrecover against each listed validator, summing power until it exceeds 0xaaaaaaaa (two thirds of 2^32). updateValset stores the checkpoint of a new set signed by the current one; the stored valset nonce is 80, so sets have been replaced. No admin function resets the set: the decompiled code shows only updateAdminAddress and withdrawToken (0x9e281a98), both gated on the admin, a Safe 1.3.0 (3 of 5 owners); an eth_call of withdrawToken from the Safe succeeds and from a validator reverts. In the batch of block 26,421,213 the sender 0x10049c...6e09 relays a set of four validators (0x10049c, 0x31ff21, 0xe72623, 0x210359), three of which sign; all four accounts have no code at the block. Each holds about a quarter of the power, so two migrating validators would stop batches and set updates. A relayer brings the validators' signatures; users wait for the payout. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). No update path: the code is not a proxy, and only the validators' signatures change the set. The admin Safe's withdrawToken pays the Safe's choice. An owner's or guardian's own choice to pay is no way out for users (the census on #6055). CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the scan found no gas constant on the precompile call, and no 0x0bb8 push in the code.
- Ruled out: a separate rated issue beside this notice: the batch 0x36b9edf5...2e2c (gas limit 101,091) succeeds today and runs out of gas under EIP-8151 alone at its sender's gas limit; that is a sender-gas-limits finding for this contract, to be linked, not folded in here.
- Ruled out: a past validator 0xdc0509...fec7 with an EIP-7702 delegation: it is not in the set relayed in the latest batch, and a delegation still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: INFORMATIONAL to CRITICAL: the admin's withdrawToken pays the admin's choice, not users, and nothing else replaces the validators (#6055).
