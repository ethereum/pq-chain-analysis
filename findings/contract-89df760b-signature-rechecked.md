---
id: contract-89df760b-signature-rechecked
format: 2
title: Payment channel peers moving to real code can void co-signed channel states
status: confirmed
severity: CRITICAL
justification: "No update path: a peer that disputes with an old state and takes real code voids the newer co-signed state."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x89df760bd428687c8b9548ba18f4c25b5d3bf15e"
  name:
  project:
  label:
  code: decompiled
  code_url: code/653494a265cc243439ee83dc6fd68ee8eea1247b0543502e2e63007129b6d078.sol
  proxy_of:
  copies: 6
  family: "0x653494a265cc243439ee83dc6fd68ee8eea1247b0543502e2e63007129b6d078"
  upgradeable: "no"
  admin: "0x4d5f5ff50cc7fdbdc995d837ed467f6e99ca5d03"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Peers should snapshot or settle their channels' latest co-signed states before EIP-8151 activates."
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
  has: 90945282518083039094018452605c909101909152815191012090565b60008060008084516041146155755760009350505050611703565b50505060208201516040830151606084015160001a601b81101561559757601b015b8060ff16601b141580156155af57508060ff16601c14155b156155c05760009350505050611703565b6040805160008152602080820180845289905260ff8416828401526060820186905260808201859052915160019260a0808401939192601f1981019281900390910190855afa
  says: the runtime recovers state signers with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: intend
  selector: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
  fn: intendSettle(bytes)
  says: a peer starts a unilateral settlement with co-signed simplex states
  for:
  - what
  - evidence-1
- id: confirm
  selector: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
  fn: confirmSettle(uint64)
  says: after the challenge window the stored balances are paid
  for:
  - what
  - justification
- id: snapshot
  selector: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
  fn: snapshotStates(bytes)
  says: peers can record co-signed states on chain
  for:
  - action
  - notes
- id: coop
  selector: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
  fn: cooperativeSettle(bytes)
  says: a cooperative close also needs both peers' signatures
  for:
  - what
  - notes
- id: owner
  call: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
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
  selector: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
  fn: setDepositLimits(address[],uint256[])
  says: the owner can only set deposit limits
  for:
  - admin
  - upgradeable
  - evidence-2
- id: no-upgrade
  selector: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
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
  bytecode: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
  has: 306040516020018083805190602001908083835b602083106129c85780518252
  says: openChannel packs the contract's own address (ADDRESS) into the bytes it hashes for the channel id
  for:
  - notes
- id: id-unique
  bytecode: '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
  has: 4f63637570696564206368616e6e656c4964
  says: openChannel refuses a channel id already in use ("Occupied channelId")
  for:
  - notes
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89df760bd428687c8b9548ba18f4c25b5d3bf15e'
  at: 26670000
  is: '0'
  says: the contract's ETH at block 26,670,000
  for:
  - notes
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: intendSettle 0x130d33fe (L318) takes an old co-signed or one-signed null state; the answer, intendSettle with higher seqNum (L398), needs both co-sigs by ecrecover; owner sets only limits"
  claims: "1714cfc81c6974d45c9ead29c3cd33bbfe0f525cf897474241df07c9238ca42f"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth-now reads 0 ETH, the 64-bit id is the decompiled openChannel's uint64(keccak256), and the channel sentence is a stated limit; intendSettle answers need both peers' ecrecover"
  claims: "78d32e5e5bdd0c15ff59a3ad236fb78bb4b077ea2fce643e1c62ef0c6907f680"
related: []
---

## What happens

A payment channel settles a dispute on the last simplex states both peers signed. A peer can put an old co-signed state on chain in its own call; the answer is a newer state, which needs that peer's signature too. If it takes real code, the answer fails and the old balances are paid.

## Evidence

- [intendSettle](code/653494a265cc243439ee83dc6fd68ee8eea1247b0543502e2e63007129b6d078.sol) requires both peers' signatures for every non-null state; confirmSettle pays the stored balances after the challenge window.
- [The contract](https://etherscan.io/address/0x89df760bd428687c8b9548ba18f4c25b5d3bf15e) has an owner that can only set deposit limits; it has no upgrade.

## Reviewer notes

### Mechanism

intendSettle (0x130d33fe) checks _checkCoSignatures for each non-null simplex state: both peers' signatures must recover, in ascending address order, to the stored peer addresses. A null state can be started with one peer's signature. confirmSettle (0x1fe2bcf3) pays the stored balances after the challenge window, and snapshotStates (0x4102b9a8) records co-signed states. A peer whose account has real code can vouch for its own old state in its own call, but the counterparty's newer state carries that peer's signature, which its code gains by refusing; the old balances are paid.
The signed simplex state carries the channel id, which openChannel derives in this code as a 64-bit keccak over bytes that include the contract's own address (id-from-address) and refuses when already in use (id-unique), so a signature binds this contract through its channel id.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by the owner: it can only set deposit limits and transfer ownership; there is no upgrade function.

- Stake (block 26,670,000): the contract holds 0 ETH (eth-now). Its channels are keyed by a 64-bit id; the checks do not enumerate them, so channels in tokens are not read here.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
