---
id: contract-51c905a9-signature-rechecked
format: 2
title: Payment channel peers moving to real code can void co-signed channel states
status: candidate
severity: CRITICAL
justification: 'No update path: a peer that disputes with an old state and takes real code voids the newer co-signed
  state.'
category: voided-by-migration
pattern: PQ-15
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/653494a265cc243439ee83dc6fd68ee8eea1247b0543502e2e63007129b6d078.sol
  proxy_of: null
  copies: 6
  family: '0x653494a265cc243439ee83dc6fd68ee8eea1247b0543502e2e63007129b6d078'
  upgradeable: 'no'
  admin: '0x4d5f5ff50cc7fdbdc995d837ed467f6e99ca5d03'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Peers should snapshot or settle their channels' latest co-signed states before EIP-8151 activates.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  has: 90945282518083039094018452605c909101909152815191012090565b60008060008084516041146155755760009350505050611703565b50505060208201516040830151606084015160001a601b81101561559757601b015b8060ff16601b141580156155af57508060ff16601c14155b156155c05760009350505050611703565b6040805160008152602080820180845289905260ff8416828401526060820186905260808201859052915160019260a0808401939192601f1981019281900390910190855afa
  says: the runtime recovers state signers with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: intend
  selector: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  fn: intendSettle(bytes)
  says: a peer starts a unilateral settlement with co-signed simplex states
  for:
  - what
  - evidence-1
- id: confirm
  selector: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  fn: confirmSettle(uint64)
  says: after the challenge window the stored balances are paid
  for:
  - what
  - justification
- id: snapshot
  selector: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  fn: snapshotStates(bytes)
  says: peers can record co-signed states on chain
  for:
  - action
  - notes
- id: coop
  selector: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  fn: cooperativeSettle(bytes)
  says: a cooperative close also needs both peers' signatures
  for:
  - what
  - notes
- id: owner
  call: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  fn: owner()(address)
  is: '0x4d5f5ff50cc7fdbdc995d837ed467f6e99ca5d03'
  says: the owner address
  for:
  - admin
  - evidence-2
- id: owner-code
  code: '0x4d5f5ff50cc7fdbdc995d837ed467f6e99ca5d03'
  is: empty
  says: the owner is an account, not a contract
  for:
  - admin
- id: limits
  selector: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  fn: setDepositLimits(address[],uint256[])
  says: the owner can only set deposit limits
  for:
  - admin
  - upgradeable
  - evidence-2
- id: no-upgrade
  selector: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
  - evidence-2
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
- id: id-from-address
  bytecode: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  has: 306040516020018083805190602001908083835b602083106129c85780518252
  says: openChannel packs the contract's own address (ADDRESS) into the bytes it hashes for the channel id
  for:
  - notes
- id: id-unique
  bytecode: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  has: 4f63637570696564206368616e6e656c4964
  says: openChannel refuses a channel id already in use ("Occupied channelId")
  for:
  - notes
sources:
- who: skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews: []
related:
- contract-89df760b-signature-rechecked
---

## What happens

A payment channel settles a dispute on the last simplex states both peers signed. A peer can put an old co-signed state on chain in its own call; the answer is a newer state, which needs that peer's signature too. If it takes real code, the answer fails and the old balances are paid.

## Evidence

- [intendSettle](code/653494a265cc243439ee83dc6fd68ee8eea1247b0543502e2e63007129b6d078.sol) requires both peers' signatures for every non-null state; confirmSettle pays the stored balances after the challenge window.
- [The contract](https://etherscan.io/address/0x51c905a93e546728eab9f4f916ef4b3721ef38b7) has an owner that can only set deposit limits; it has no upgrade.

## Reviewer notes

### Mechanism

The same code family as 0x89df760bd428687c8b9548ba18f4c25b5d3bf15e (the same code), whose reviewed card (contract-89df760b-signature-rechecked) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-20: Written by script from the reviewed card of the same code (contract-89df760b-signature-rechecked), by tools/copies.py; no reader has read this address.
