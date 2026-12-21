---
id: contract-14f699f8-signature-rechecked
format: 2
title: Nitrolite channel parties can void newer states by taking real code
status: candidate
severity: CRITICAL
justification: "No update path: the custody and its adjudicator recover only ECDSA signatures, so a migrated party's answer fails."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x14f699f8b31a84cc38617b8c31b78a271099becd"
  name:
  project:
  label:
  code: decompiled
  code_url: code/ce54a064eae1f65b82b04f70c4d1f1110db0f1d9812745d7d4ccec33d79a98d5.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Parties should checkpoint the latest co-signed states or close channels before EIP-8151 activates."
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  has: 1b1b19169055555f526020525f6040812055600190565b7f4e487b71000000000000000000000000000000000000000000000000000000005f52603160045260245ffd5b615ac2615ab261593e9386613929565b90549060031b1c92839286613929565b90555f528360205260405f20555f8080615a00565b91907f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08411615b5b579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa
  says: the custody recovers state signers with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: challenge
  bytecode: '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  has: 63bc7b456f
  says: the challenge entry point is present
  for:
  - what
  - evidence-1
- id: checkpoint
  bytecode: '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  has: 63d0cce1e8
  says: the checkpoint entry point is present
  for:
  - what
  - evidence-1
  - justification
- id: close
  bytecode: '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  has: 63de22731f
  says: the close entry point is present
  for:
  - what
  - justification
- id: no-1271
  selector: '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not dispatch the ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code does not dispatch the legacy ERC-1271 selector
  for:
  - notes
- id: adjudicator
  code: '0x60f0c4f3c13a05fe37759b736e56dae9853ac0e8'
  is: contract
  says: the channel adjudicator is deployed code
  for:
  - evidence-2
  - notes
- id: adjudicator-ecrecover
  bytecode: '0x60f0c4f3c13a05fe37759b736e56dae9853ac0e8'
  has: 73ffffffffffffffffffffffffffffffffffffffff168652602097880197899750909501946001016106ab565b5050505f90565b6109589261094f73ffffffffffffffffffffffffffffffffffffffff9392849360ff815116604060208301519201519261095f565b909591956109f9565b1691161490565b91907f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a084116109ee579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa
  says: the adjudicator also recovers signers with ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: channel
  call: '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  fn: getOpenChannels(address[])(bytes32[][])
  args:
  - - '0x37258953de68af232e038749821ef3928d32e76a'
    - '0x435d4b6b68e1083cc0835d1f971c4739204c1d2a'
  is:
  - - '0x669b85f794b464e1a18492343481714b7b6c54f5b2c8b1c84c06478e6a940b3e'
  - []
  says: one open channel uses the ECDSA-only adjudicator
  for:
  - evidence-2
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  is: '0'
  says: the custody holds no ETH
  for:
  - evidence-3
  - whose
- id: no-upgrade
  selector: '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: no-owner
  selector: '0x14f699f8b31a84cc38617b8c31b78a271099becd'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - admin
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews: []
related: []
---

## What happens

A Nitrolite custody lets a participant challenge with an old co-signed state. The answer is a newer state signed by both participants. The custody and its adjudicator recover only ECDSA signatures, so if the challenger takes real code, the answer fails and the old state closes the channel.

## Evidence

- [challenge and checkpoint](code/ce54a064eae1f65b82b04f70c4d1f1110db0f1d9812745d7d4ccec33d79a98d5.sol) recover state signers with ecrecover and offer no ERC-1271 path.
- [The channel adjudicator](https://etherscan.io/address/0x60f0c4f3c13a05fe37759b736e56dae9853ac0e8#code) also recovers signers with ecrecover; the single channel is unjoined (INITIAL).
- [The custody](https://etherscan.io/address/0x14f699f8b31a84cc38617b8c31b78a271099becd) holds no ETH and has no owner or upgrade.

## Reviewer notes

### Mechanism

challenge (0xbc7b456f) accepts a state signed by a participant and starts the challenge period; checkpoint (0xd0cce1e8) replaces it only with a newer state accepted by the adjudicator, and close (0xde22731f) pays the last state after the period. Both the custody and the adjudicator at 0x60f0c4f3c13a05fe37759b736e56dae9853ac0e8 recover ECDSA signatures and dispatch no ERC-1271 selector. A challenger whose account has real code can vouch for its own challenge, but the counterparty's newer state carries the challenger's signature, which its code gains by refusing; the old state closes the channel.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: an ERC-1271 path in the custody or the adjudicator: neither dispatches the ERC-1271 selectors.
- Ruled out: a fix by an owner or upgrade: neither exists.
- Open channel 0x669b85f794b464e1a18492343481714b7b6c54f5b2c8b1c84c06478e6a940b3e uses adjudicator 0x60f0c4f3c13a05fe37759b736e56dae9853ac0e8; the custody holds no ETH at the block.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
