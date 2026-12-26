---
id: contract-fa7ed6fa-fixed-peers
format: 2
title: Bridge withdrawals lock for good if one of its fixed peers takes real code
status: confirmed
severity: CRITICAL
justification: Works until a peer's account takes real code; no function replaces a peer, and users can't make a peer vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3#code
  proxy_of:
  copies: 2
  family: "0x5262e49b2bc2a8eebc92fc3750d1b5eddbded8878241f0ae422b2a5cd134844d"
  upgradeable: "no"
  admin:
value:
  usd: 90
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
  selector: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  fn: withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)
  says: the runtime code has the withdraw selector, the function that pays out ETH and tokens
  for:
  - what
  - evidence-1
- id: peer-check
  bytecode: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  has: 6040016000205460ff161515600114
  says: a recovered address counts only when its entry in the peers mapping is 1
  for:
  - what
  - evidence-1
- id: peers-count
  storage: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: the contract counts 3 peers, so the quorum peersCount - (peersCount - 1) / 3 is 3
  for:
  - what
  - evidence-1
- id: peer-1
  storage: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  slot: "0xa04592d2739cccd604c6e67e20e818776f7d8131ddc732f002e0f3335c68900b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x90684184 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-1-code
  code: "0x90684184ed68387bb12a449653b549dd57ac0bf1"
  is: empty
  says: the peer 0x90684184 has no code
  for:
  - evidence-3
- id: peer-1-nonce
  nonce: "0x90684184ed68387bb12a449653b549dd57ac0bf1"
  is: 0
  says: the peer 0x90684184 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-2
  storage: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  slot: "0x0897a84c938316b2c6085b4b33fba7b75e13805b022a0ecf1e1a805b6286023e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x50ceea59 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-2-code
  code: "0x50ceea59bf1aa1decbcb81e8f383cc17859bd617"
  is: empty
  says: the peer 0x50ceea59 has no code
  for:
  - evidence-3
- id: peer-2-nonce
  nonce: "0x50ceea59bf1aa1decbcb81e8f383cc17859bd617"
  is: 0
  says: the peer 0x50ceea59 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-3
  storage: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  slot: "0x5d5352269c9f980c6ca2ed41ac31d9191841f836bc9dd226be46158f07701510"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x20643117 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-3-code
  code: "0x206431172b043e48e62955430743e7f6bb3e6c4e"
  is: empty
  says: the peer 0x20643117 has no code
  for:
  - evidence-3
- id: peer-3-nonce
  nonce: "0x206431172b043e48e62955430743e7f6bb3e6c4e"
  is: 0
  says: the peer 0x20643117 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-write
  bytecode: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  has: 600160a060020a03166000908152600160208190526040909120805460ff191682179055
  says: the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer
  for:
  - what
  - justification
  - evidence-2
- id: flag
  storage: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the adding-disabled flag in slot 8 is set
  for:
  - what
  - evidence-2
- id: flag-write
  bytecode: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  has: 6008805460ff19166001179055
  says: the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it
  for:
  - what
  - justification
  - evidence-2
- id: addpeer-closed
  call: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  fn: addPeer(address)(uint256)
  args:
  - "0x000000000000000000000000000000000000dEaD"
  from: "0x86709bddfd0104ddcfa19900521f4e708bdb1297"
  reverts: true
  says: addPeer reverts even for the owner now that adding is disabled
  for:
  - what
  - justification
  - evidence-2
- id: addpeers-closed
  call: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  fn: addPeers(address[])(uint256)
  args:
  - ["0x000000000000000000000000000000000000dEaD"]
  from: "0x86709bddfd0104ddcfa19900521f4e708bdb1297"
  reverts: true
  says: addPeers reverts for the owner too
  for:
  - what
  - evidence-2
- id: owner
  storage: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  slot: "0x0"
  is: "0x00000000000000000000000086709bddfd0104ddcfa19900521f4e708bdb1297"
  says: the owner in slot 0, which may only add tokens now
  for:
  - notes
- id: prefix
  bytecode: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the withdrawal hash carries the Ethereum Signed Message prefix
  for:
  - notes
- id: pay
  bytecode: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  has: 156108fc02
  says: withdraw sends ETH to the recipient with a 2,300-gas transfer
  for:
  - notes
- id: no1271
  bytecode: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: live
  call: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000c9fbc1d4cb27b520e94769188b8d49cc19ccee5abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000003210fc02219c901d85e637f421153a8c1d1b4c5d0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000394e0e31ca464d6de84d4e0063ab0bfd9202d736264e1636d448792cba141f485f65d0655c831b09a7e559d3bb5aa1e1a6ec33af351c9efbbaffdf73e6717ade07e21cbff83a4ee74105fb245183c9349017c1408a3891bc865b06540662d290900000000000000000000000000000000000000000000000000000000000000036b14ba9a1bb4be77cc37f5966f27ded31c982c768d324522eb0eb2917025c9c3598ce5b8e959d2902bb49a9cf4211bacd3df4bfac63bfc61baf63ad1a69579c57c536c662313d660d253b23d3124747bf8e2e1d0faa5d2e830cf65989a0967e5"
  from: "0x1111111111111111111111111111111111111111"
  is: 0x
  override:
    "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3":
      stateDiff:
        "0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xcce53676fa63a2bae457cd7275a6d9dcab66e5d3e8f497d46839f64f5f53527c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xdad1829e1879dc5c352d0ace0ad0d38f50682aa23ae54fe6c93f1d1638d10e4c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a withdrawal of 1e12 wei signed by three test keys passes when the peers mapping marks them
  for:
  - what
  - notes
- id: deployed
  call: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000c9fbc1d4cb27b520e94769188b8d49cc19ccee5abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000003210fc02219c901d85e637f421153a8c1d1b4c5d0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000394e0e31ca464d6de84d4e0063ab0bfd9202d736264e1636d448792cba141f485f65d0655c831b09a7e559d3bb5aa1e1a6ec33af351c9efbbaffdf73e6717ade07e21cbff83a4ee74105fb245183c9349017c1408a3891bc865b06540662d290900000000000000000000000000000000000000000000000000000000000000036b14ba9a1bb4be77cc37f5966f27ded31c982c768d324522eb0eb2917025c9c3598ce5b8e959d2902bb49a9cf4211bacd3df4bfac63bfc61baf63ad1a69579c57c536c662313d660d253b23d3124747bf8e2e1d0faa5d2e830cf65989a0967e5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: the same withdrawal reverts with the deployed peers
  for:
  - what
  - notes
- id: paid
  tx: "0xe912feddecd84799fb550cf61937dce0859b838bebedfb7604c4dd8cd9bd909f"
  to: "0x3210fc02219c901d85e637f421153a8c1d1b4c5d"
  ok: true
  says: a withdrawal signed by the peers paid out in 2018
  for:
  - what
  - notes
- id: deposit
  tx: "0x270071a5528ed376ceaec6284b99a28ab89d75b77a61830fc0c13b1704703211"
  to: "0x719a54154e5a9cae5a6038b8b1e02623ebcd7273"
  ok: true
  says: a deposit reached the contract from a user's relay
  for:
  - whose
  - notes
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  is: "60259199000000000"
  says: the contract holds 0.06 ETH
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
- id: direct
  tx: "0xd60993144065eaf74177176560cdcb5c8e418bb3f9700590b1a4a7dca2776e62"
  to: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  ok: true
  says: 0x0c9fbc1d sent 0.05 ETH straight to the contract, not through a relay
  for:
  - whose
  - notes
- id: owner-funded
  tx: "0xcb625ee4ff4de2c461b894e13c29f251a4aaa722f562d91457a37ce704318a7a"
  to: "0x86709bddfd0104ddcfa19900521f4e708bdb1297"
  ok: true
  says: 0x0c9fbc1d funded the owner's account before the owner deployed this contract
  for:
  - whose
  - notes
- id: direct-2
  tx: "0x7f6cea5cc85a132c1a5d1baab67ff441316ce4caac9316e17fd9f4f747002044"
  to: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  ok: true
  says: 0x0c9fbc1d sent another 0.01 ETH straight to the contract
  for:
  - whose
  - notes
- id: owner-nonce
  nonce: "0x86709bddfd0104ddcfa19900521f4e708bdb1297"
  is: 162
  says: the owner's nonce is 162
  for:
  - notes
- id: owner-code
  code: "0x86709bddfd0104ddcfa19900521f4e708bdb1297"
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: disable-tx
  tx: "0x754313221a6a2ef04191f60b1279b782efbd6f2aa5fea9936527e836544d7175"
  to: "0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3"
  ok: true
  says: the owner disabled adding peers
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Peers are written only by the add behind addPeer and addPeers, both of which now revert; three marked peers with count 3, each with no code and nonce 0."
  claims: "7db9bfa7b5f97f05c7c36b0f5a124db52c90d4057dc22d51bd0aef544931fd55"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addPeer and addPeers both mark peers and both revert for the owner, as now written; the registry's code does what the Mechanism says; peers and quorum hold."
  claims: "f7a01c91350e5820004d986225044058120645576ced2b7f056fe1887de27cf0"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "ea6af53e9ff6a79879ecc381b06fd3508a16e26f5f7aa1fc22469d832e5f8e47"
related: []
---

## What happens

This bridge pays out ETH and tokens only when all three of its peers sign the withdrawal, and anyone can submit those signatures. Adding peers is switched off and nothing removes one, so if a peer's account takes real code, every withdrawal fails and what it holds stays locked.

## Evidence

- [withdraw](https://etherscan.io/address/0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3#code) recovers each signature with ecrecover and counts only addresses marked as peers; with three peers marked it needs all three.
- The owner switched [adding peers](https://etherscan.io/tx/0x754313221a6a2ef04191f60b1279b782efbd6f2aa5fea9936527e836544d7175) off for good: addPeer and addPeers, the only functions that mark a peer, now revert even for the owner.
- The three peers have no code and have never sent a transaction; the contract holds [0.06 ETH](https://etherscan.io/address/0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3).

## Reviewer notes

### Mechanism

withdraw(token, amount, to, txHash, v[], r[], s[], from) (selector 0xeea29e3e) requires the adding-disabled flag, an unspent txHash and a yes from the registry in slot 6 to isWhiteListed(from, to), which refuses a registered relay any payee outside that relay's list and passes any from that is not registered. It hashes the prefixed packed (token, amount, to, txHash, from), recovers each signature with ecrecover and counts a recovered address once, only when peers[address] (slot 1) is 1; it needs peersCount - (peersCount - 1) / 3 of them, here 3. It then marks txHash spent and pays to: ETH with a 2,300-gas transfer, tokens with transfer. Peers are marked only by the internal add behind addPeer and addPeers, which revert once the owner calls disableAdding; the flag has no other writer, and no function unmarks a peer. There is no proxy and no owner path that moves ETH: the owner (0x86709bdd, a plain account with nonce 162) can only add tokens. Users deposit to their own relay contract, an operator account sweeps relays into this contract, and withdraw has no caller check: anyone who holds the peers' signatures can send it. Every past one was sent by 0xb3a74a0f, through a relay. When a peer does not vouch, the user loses the payout and the peer loses nothing: third-party.

### Checks

- eth_getCode at block 26,660,000: 3,660 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3: not verified
- value at block 26,660,000: 0.06 ETH + 0 priced tokens = $90
- Peers at the block: 0x90684184, 0x50ceea59, 0x20643117; each has no code and nonce 0, so presumed live.
- Disassembly at the block: the peers mapping (slot 1) is written at one SSTORE in the internal add; withdraw writes only slot 3 (spent hashes) and slot 4 (a per-call flag it sets and clears).
- The withdraw path is live: a withdrawal signed by test keys passes when the peers mapping marks them, and reverts as deployed.
- Ruled out: an ERC-1271 path; the code has no 1626ba7e and makes no call to a signer.
- Whose: mixed. 0.06 ETH, nearly all left, was sent directly by 0x0c9fbc1d, which funded the owner's account and deployed other contracts with this withdraw function: the operator's; the rest came through relays as deposits a withdrawal takes back (users, by the lead's reading in #4661).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: judged for #4673 from the disassembly, the state and calls with overrides.
- 2026-12-23: #4701: code read again. whose is mixed, not users: part of the ETH came straight from the team's account. Confirmed.
- 2026-12-23: #4736: registry slot corrected to 6; addPeers named.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
