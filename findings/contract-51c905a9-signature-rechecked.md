---
id: contract-51c905a9-signature-rechecked
format: 2
title: Payment channel peers moving to real code can void co-signed channel states
status: confirmed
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
action: "Open no channels here: none was ever opened, and nobody can change its signature check."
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
- id: no-channels
  call: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  fn: channelNum()(uint256)
  is: '0'
  says: no channel was ever opened here
  for:
  - what
  - evidence-2
  - action
  - notes
- id: limit-token
  call: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  data: '0xd810e6f8000000000000000000000000c67952ca7ad48655a0c12d45a4472fe05c429adc'
  is: '0x00000000000000000000000000000000000000000000021e19e0c9bab2400000'
  says: the deposit limit for the token GameToken is 10,000
  for:
  - notes
- id: limit-eth
  call: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  data: '0xd810e6f80000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the deposit limit for ETH is zero
  for:
  - notes
- id: open-today
  call: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  data: '0x93b7b3ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e30a5b0a500a1808021214c67952ca7ad48655a0c12d45a4472fe05c429adc12190a14317b0b6b0e320368a3b5deedc58653aa0e342ac612010012190a149add95b696bbbbcab9846eff99b8fa432cbb7ae112010010ffc1d72f186420001241e4ec35eb2bf2bb51d183d5565a16211a02a91eb4cea36d1faad1fde65c83cc112dc5d3604f6616908e008aacf4714daf57525b967815c4e29953346016ad53f31b12410cbf22ba4306c3d45ee20e298b729cb3c2ac8c78b1d5dcf1267beebdddb7a3e60ed4cc3827817ea3f5cb3923c11f524f1d8783aed075d77a1a1b43be6697ccfe1c0000000000000000000000000000000000000000000000000000000000'
  from: '0xbe0eb53f46cd790cd13851d5eff43d12404d33e8'
  is: '0x'
  says: two stand-in peers can open an empty GameToken channel here today
  for:
  - what
  - justification
  - notes
- id: open-other-key
  call: '0x51c905a93e546728eab9f4f916ef4b3721ef38b7'
  data: '0x93b7b3ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000ea0a620a570a1808021214c67952ca7ad48655a0c12d45a4472fe05c429adc12200a14317b0b6b0e320368a3b5deedc58653aa0e342ac612080de0b6b3a764000012190a149add95b696bbbbcab9846eff99b8fa432cbb7ae112010010ffc1d72f1864200012410d6ab022b19236a6df1d14df167074b110928f9f413ec0117573c46ea05ebdea529aa9fbdb6dbee375198c5b0f890ca763581b63f8f59891638b141d4b04d8e91b124141e0caa608f44f13b00f705519e6f558f3cc1afdd252a0577214c6d1b7927c626abdfc8053e454e11ef91a37ef6f1990fcb666d30b57d67dfc462e40ec163ebe1c00000000000000000000000000000000000000000000'
  from: '0xbe0eb53f46cd790cd13851d5eff43d12404d33e8'
  reverts_with: 'Check co-sigs failed'
  says: opening one with a deposit is refused when one signature is another key's
  for:
  - what
  - justification
  - notes
- id: dispute-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/1635899073d1fe2e1e9999fd39d99f18c330ca34/channel-disputes/README.md'
  says: on a fork, the old balances are paid when the disputing peer's signature stops recovering, and the newer ones when both recover
  for:
  - what
  - justification
  - notes
sources:
- who: skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Same runtime as contract-89df760b; a run in GameToken and in ETH pays the old balances when one peer's signature stops recovering. No upgrade; the owner only sets deposit limits."
  claims: "85e74a6b782f7ec009b34b0c1247ce359596bc3ef5c0a32f7b0d2b1131c4cdf4"
related:
- contract-89df760b-signature-rechecked
---

## What happens

A payment channel settles a dispute on the last states both peers signed. A peer can put an old one on chain in its own call; the answer, a newer state, needs that peer's signature too. If it takes real code, the answer fails and the old balances are paid. No channel was ever opened here.

## Evidence

- [intendSettle](code/653494a265cc243439ee83dc6fd68ee8eea1247b0543502e2e63007129b6d078.sol) requires both peers' signatures for every non-null state; confirmSettle pays the stored balances after the challenge window.
- [The contract](https://etherscan.io/address/0x51c905a93e546728eab9f4f916ef4b3721ef38b7) has opened no channel. Its owner can only set deposit limits, and it has no upgrade.

## Reviewer notes

### Mechanism

intendSettle checks both peers' signatures with ecrecover for every non-null simplex state, and takes only a higher sequence number once a dispute is open; a null state can be started with one peer's signature. confirmSettle pays the stored balances after the challenge window. A peer whose account has real code can vouch for its own old state in its own call, but the counterparty's newer state carries that peer's signature, which its code gains by refusing. contract-89df760b-signature-rechecked runs the same code.
Who relies on it: the peer who accepted payments on the newer state. Without migrating, the other peer can't take them back, because the newer state answers an old one (dispute-run). A state put on chain earlier with snapshotStates is safe.

### Checks

- Every other check of that card was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Deposits: today its limits allow only GameToken (0xc67952ca), up to 10,000; the owner, a plain account, can allow others. The dispute was run with GameToken, and with ETH after the owner allows it.

### History

- 2026-12-20: copied by tools/copies.py from the reviewed card of the same code (contract-89df760b-signature-rechecked).
- 2026-12-27: reviewed on its own and confirmed at CRITICAL with checks of its own (#5710), so it no longer follows that card.
- 2026-12-27: confirmed by another reader. Rated by its design, as the owner's census session ruled for unused contracts (#5330): value can still come in, so CRITICAL stands.
