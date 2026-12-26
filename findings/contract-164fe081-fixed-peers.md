---
id: contract-164fe081-fixed-peers
format: 2
title: Bridge withdrawals lock for good if its one fixed peer takes real code
status: confirmed
severity: CRITICAL
justification: Works until a peer's account takes real code; no function replaces a peer, and users can't make a peer vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x164fe081694ccf1963060f3d1ae34ced15629416#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 30
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Have the peers sign out every pending withdrawal and empty the contract before any peer's account takes real code; EIP-7702 is safe.
evidence_level: bytecode
checks:
- id: sel-withdraw
  selector: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  fn: withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)
  says: the runtime code has the withdraw selector, the function that pays out ETH and tokens
  for:
  - what
  - evidence-1
- id: peer-check
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: 6040016000205460ff161515600114
  says: a recovered address counts only when its entry in the peers mapping is 1
  for:
  - what
  - evidence-1
- id: peers-count
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the contract counts 1 peer
  for:
  - what
  - evidence-1
- id: peer-1
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0xc3d1ccaefbc6ee8a7f7b9cd014176c1ed3e29bfadb6d404b237e16a528fecb23"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x7432fc60 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-1-code
  code: "0x7432fc601d81362f9924ded6d4a670bcd25970d0"
  is: empty
  says: the peer 0x7432fc60 has no code
  for:
  - evidence-3
- id: peer-1-nonce
  nonce: "0x7432fc601d81362f9924ded6d4a670bcd25970d0"
  is: 0
  says: the peer 0x7432fc60 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-write
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: 600160a060020a03166000908152600160208190526040909120805460ff191682179055
  says: the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer
  for:
  - what
  - justification
  - evidence-2
- id: flag
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the adding-disabled flag in slot 8 is set
  for:
  - what
  - evidence-2
- id: flag-write
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: 6008805460ff19166001179055
  says: the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it
  for:
  - what
  - justification
  - evidence-2
- id: addpeer-closed
  call: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  fn: addPeer(address)(uint256)
  args:
  - "0x000000000000000000000000000000000000dEaD"
  from: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  reverts: true
  says: addPeer reverts even for the owner now that adding is disabled
  for:
  - what
  - justification
  - evidence-2
- id: owner
  storage: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  slot: "0x0"
  is: "0x000000000000000000000000180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  says: the owner in slot 0, which may only add tokens now
  for:
  - notes
- id: prefix
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the withdrawal hash carries the Ethereum Signed Message prefix
  for:
  - notes
- id: pay
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: 156108fc02
  says: withdraw sends ETH to the recipient with a 2,300-gas transfer
  for:
  - notes
- id: no1271
  bytecode: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: live
  call: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000ffef454230bd8ae8d13060d02729047fc68db62a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001104d768f632aa73aa117f7a3e7d476eb412f9ff4d1961ec36ed31e2d7d2b482100000000000000000000000000000000000000000000000000000000000000016021e0e9722e0984b52229afb825dbecb324a41cf996d85e7927db2f205be336"
  from: "0x1111111111111111111111111111111111111111"
  is: 0x
  override:
    "0x164fe081694ccf1963060f3d1ae34ced15629416":
      stateDiff:
        "0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a withdrawal of 1e12 wei signed by a test key passes when the peers mapping marks it
  for:
  - what
  - notes
- id: deployed
  call: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000ffef454230bd8ae8d13060d02729047fc68db62a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001104d768f632aa73aa117f7a3e7d476eb412f9ff4d1961ec36ed31e2d7d2b482100000000000000000000000000000000000000000000000000000000000000016021e0e9722e0984b52229afb825dbecb324a41cf996d85e7927db2f205be336"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: the same withdrawal reverts with the deployed peers
  for:
  - what
  - notes
- id: paid
  tx: "0x3f2e8e077606ed838b1292464d6893dde48f191dccc0b9073ef5511104ae3ec3"
  to: "0xffef454230bd8ae8d13060d02729047fc68db62a"
  ok: true
  says: a withdrawal signed by the peers paid out in 2018
  for:
  - what
  - notes
- id: deposit
  tx: "0x56e7f1330cc7e939067a12349d842821dd2947791943ca8e4696203a9a5cde5b"
  to: "0xdced78b0dc4ab68194693b31969d1ab0dcd5af79"
  ok: true
  says: a deposit reached the contract from a user's relay
  for:
  - whose
  - notes
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x164fe081694ccf1963060f3d1ae34ced15629416"
  is: "20000000000000000"
  says: the contract holds 0.02 ETH
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
- id: addpeer-tx
  tx: "0x95612655f29eefae9c71d9403d21256664844d827f5b5b056b78596ae076cf95"
  to: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  ok: true
  says: the owner added the one peer in 2018
  for:
  - notes
- id: disable-tx
  tx: "0xaf6ec1444cdab8016cdc238c090b6e4fd655d1bbd45bc1c332d5f280a5e9337a"
  to: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  ok: true
  says: the owner disabled adding peers in 2018
  for:
  - evidence-2
- id: direct
  tx: "0xaa76547dafc67373fc967bdbad9560d3c2489debe7aa763b1344f5f74b4e7820"
  to: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  ok: true
  says: 0x0c9fbc1d sent 0.01 ETH straight to the contract, not through a relay
  for:
  - whose
  - notes
- id: owner-funded
  tx: "0x1369903a3da523f34c656f6646be8a849c7c3c843de4bc18211f3545789f4d99"
  to: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  ok: true
  says: 0x0c9fbc1d funded the owner's account before the owner deployed this contract
  for:
  - whose
  - notes
- id: owner-nonce
  nonce: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  is: 48
  says: the owner's nonce is 48
  for:
  - notes
- id: owner-code
  code: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  is: empty
  says: the owner is a plain account
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-da13-7727-97af-f6a0ab72548e, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code's only write to the peers mapping sets an entry to 1 behind addPeer, which now reverts; the one marked peer has no code and nonce 0, and withdraw has no caller check."
  claims: "679c4f04a2c5d87da081a61331f32b41392db31ae0db8c227a7b05bcb5f326a7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The registry's code compares `to` with the relay's own list and returns true when `from` has none, as now written; peers, flag and quorum hold at the block."
  claims: "84b9da5ed5d97bde37432a52262960649cba1a79eb8b2ea9fe4702593d2ac3b9"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "3628b1ff18d18b00f92f8952ffa591c5f9228bbdbe6a8755c026e746a383d018"
related: []
---

## What happens

This bridge pays out ETH and tokens only when its one peer signs the withdrawal, and anyone can submit that signature. Adding peers is switched off and nothing removes one, so if the peer's account takes real code, every withdrawal fails and what the contract holds stays locked.

## Evidence

- [withdraw](https://etherscan.io/address/0x164fe081694ccf1963060f3d1ae34ced15629416#code) recovers each signature with ecrecover and counts only addresses marked as peers; one peer is marked, so its signature is required.
- The owner switched [adding peers](https://etherscan.io/tx/0xaf6ec1444cdab8016cdc238c090b6e4fd655d1bbd45bc1c332d5f280a5e9337a) off for good: addPeer, the only function that marks a peer, now reverts even for the owner.
- The [peer](https://etherscan.io/address/0x7432fc601d81362f9924ded6d4a670bcd25970d0) has no code and has never sent a transaction; the contract holds [0.02 ETH](https://etherscan.io/address/0x164fe081694ccf1963060f3d1ae34ced15629416).

## Reviewer notes

### Mechanism

withdraw(token, amount, to, txHash, v[], r[], s[], from) (selector 0xeea29e3e) requires the adding-disabled flag, an unspent txHash and a yes from the registry in slot 6 to isWhiteListed(from, to), which refuses a registered relay any payee outside that relay's list and passes any from that is not registered. It hashes the prefixed packed (token, amount, to, txHash, from), recovers each signature with ecrecover and counts a recovered address once, only when peers[address] (slot 1) is 1; it needs peersCount - (peersCount - 1) / 3 of them, here 1. It then marks txHash spent and pays to: ETH with a 2,300-gas transfer, tokens with transfer. Peers are marked only by the internal add behind addPeer, which revert once the owner calls disableAdding; the flag has no other writer, and no function unmarks a peer. There is no proxy and no owner path that moves ETH: the owner (0x180b900f, a plain account with nonce 48) can only add tokens. Users deposit to their own relay contract, an operator account sweeps relays into this contract, and withdraw has no caller check: anyone who holds the peers' signatures can send it. Every past one was sent by 0x3ef4e120, through a relay. When a peer does not vouch, the user loses the payout and the peer loses nothing: third-party.

### Checks

- eth_getCode at block 26,660,000: 3,431 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x164fe081694ccf1963060f3d1ae34ced15629416: not verified
- value at block 26,660,000: 0.02 ETH + 0 priced tokens = $30
- Peers at the block: 0x7432fc60; each has no code and nonce 0, so presumed live.
- Disassembly at the block: the peers mapping (slot 1) is written at one SSTORE in the internal add; withdraw writes only slot 3 (spent hashes) and slot 4 (a per-call seen flag it sets and then clears).
- The withdraw path is live: a withdrawal signed by test keys passes when the peers mapping marks them, and reverts as deployed.
- Ruled out: an ERC-1271 path; the code has no 1626ba7e and makes no call to a signer.
- Whose: mixed. 0.01 of the 0.02 ETH left was sent straight to the contract by 0x0c9fbc1d, which funded the owner's account and deployed other contracts with this withdraw function, so it is the operator's; the rest came through relays, as deposits that are taken back by a withdrawal (users, by the lead's reading in #4661).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: judged for #4673 from the disassembly, the state and calls with overrides.
- 2026-12-23: #4701: code read again. whose is mixed, not users: part of the ETH came straight from the team's account. Confirmed.
- 2026-12-23: #4736: the registry is in slot 6, not slot 5.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
