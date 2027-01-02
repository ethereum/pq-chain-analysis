---
id: fxrpoft-ce6170ea-dvn-mint
format: 2
title: "Forged bridge messages mint FXRP without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  name: "FXRPOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce6170ea245dc8d1f275a710a062b70f125f0110#code
  proxy_of: "0x6fbb5888b05b6624f6c4c00d34e2ec0373adfdc3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x93bfc1329d6d4d94825434b2c0b55f56b34695c7"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close all six of its routes before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x6fbb5888b05b6624f6c4c00d34e2ec0373adfdc3"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  fn: "token()(address)"
  is: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  fn: "symbol()(string)"
  is: "FXRP"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  fn: "totalSupply()(uint256)"
  is: 33552209843029
  says: "the supply here is 33,552,210 FXRP"
  for: [evidence-3, notes]
- id: peer
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  fn: "peers(uint32)(bytes32)"
  args: [30295]
  is: "0x000000000000000000000000d70659a6396285bf7214d7ea9673184e7c72e07e"
  says: "a sender is set for Flare, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xce6170ea245dc8d1f275a710a062b70f125f0110", 30295]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Flare counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ce6170ea245dc8d1f275a710a062b70f125f01100000000000000000000000000000000000000000000000000000000000007657"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Flare counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xce6170ea245dc8d1f275a710a062b70f125f0110"]
  is: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ce6170ea245dc8d1f275a710a062b70f125f0110000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076570000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ce6170ea245dc8d1f275a710a062b70f125f0110000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076570000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "that account is a Safe that needs six of its owners"
  for: [notes]
- id: safe-owners
  call: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  fn: "getOwners()(address[])"
  is: ["0xebacb762a5dc1f022fce61be0deb5d2423936508", "0x1ff339f9e01a138201c03a42050973a024d568ee", "0x714783a6e709b878f9181ce43222683fd32eaccd", "0x968631112f9517450b524bed54b39efb8e6cbac6", "0x460a7f465e8e9b4189f2ae22a900cc9e5c7372d0", "0x6bc7dca62010d418eb72ccdc58561e00c5868ef1", "0xe34bb361536610a9dccea5292262e36aff65c06c", "0x2d40222a08f8d1d51e8e9eae640aaa2f00062ac8", "0x6455dc38fdf739b6fe021b30c7d9672c1c6deb5c", "0x49893c5dfc035f4ee4e46fac014f6d4bc80f7f92", "0x5d2f75392ddda69a2818021dd6a64937904c8352"]
  says: "the Safe's 11 owners"
  for: [notes]
- id: safe-used
  call: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  fn: "nonce()(uint256)"
  is: 29
  says: "transactions the Safe has sent"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: home-lock
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b6a6c92faf061e5c8959f110eb22309222d81196/minter-homes-lock/README.md"
  says: "the contract on Flare locks 38.7 million FXRP and pays out 20 million of it a window on a genuine message from here"
  for: [what, action, notes]
- id: route-owner
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  fn: "owner()(address)"
  is: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076570000000000000000000000000000000000000000000000000000000000000000"
  from: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  is: "0x"
  says: "called by that account, it clears the route to Flare"
  for: [action, notes]
- id: route-close-other
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076570000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0x6fbb5888b05b6624f6c4c00d34e2ec0373adfdc3"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
- id: route-close-30102
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000000"
  from: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  is: "0x"
  says: "called by that account, it clears the route to BNB Chain too"
  for: [action, notes]
- id: route-close-30184
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  is: "0x"
  says: "called by that account, it clears the route to Base too"
  for: [action, notes]
- id: route-close-30367
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  is: "0x"
  says: "called by that account, it clears the route to HyperEVM too"
  for: [action, notes]
- id: route-close-30375
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076a70000000000000000000000000000000000000000000000000000000000000000"
  from: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  is: "0x"
  says: "called by that account, it clears the route to Katana too"
  for: [action, notes]
- id: route-close-30390
  call: "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076b60000000000000000000000000000000000000000000000000000000000000000"
  from: "0x42d660c6c871a9176ceb102e9ad9722459aa67d3"
  is: "0x"
  says: "called by that account, it clears the route to Monad too"
  for: [action, notes]
- id: ways-home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6691c4e08d5f8548d20677891d322aede4accea/minter-homes-lock/ways-home.txt"
  says: "the other chains it sends to, and whether each has a route on to Flare"
  for: [action, notes]
- id: close-all
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6691c4e08d5f8548d20677891d322aede4accea/minter-homes-lock/close-all.txt"
  says: "the run on a fork: with every route cleared by the owner, every send and every delivery is refused"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint line, the route's required verifiers and quorums, the setter that switches them (and refuses others), and the pinned fork run, which mints and refuses one verifier short, all re-read"
  claims: "4a3995d5ccd89a1df1bbc7858e612c5cc72fdff0d815bfe1a709482550acfaaf"
- who: "skylenet:T-01a2d512-8a78-7778-81d7-e575aa0addb4, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass: four Flare verifiers (six keys) and the 6-of-11 Safe switch (refused from another); all six routes clear in the fork run; Flare's 38.7M FXRP lock pays 20M a window, two rounds."
  claims: "d3d2d8c4940c3f63e86ec9bdb59588b61aaa2c627ff98b007f9c70f3f474b826"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

FXRP is a LayerZero token: it mints FXRP when a message from Flare says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys mints FXRP, sends it home to Flare, and takes the 38.7 million locked there in two rounds.

## Evidence

- [Its code](https://etherscan.io/address/0x6fbb5888b05b6624f6c4c00d34e2ec0373adfdc3#code) mints whatever amount a delivered message states, up to a limit.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Flare through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 20,000,000 FXRP. Before, the supply was 33,552,210.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, Flare, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x42d660c6, a Safe that needs six of eleven owners, sets the verifiers. The Safe has sent 29 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 2,739 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x6fbb5888b05b6624f6c4c00d34e2ec0373adfdc3
- EIP-1967 admin slot at block 26,738,500: 0x93bfc1329d6d4d94825434b2c0b55f56b34695c7
- Sourcify for 0xce6170ea245dc8d1f275a710a062b70f125f0110: verified, name TransparentUpgradeableProxy
- Sourcify for 0x6fbb5888b05b6624f6c4c00d34e2ec0373adfdc3: verified, name FXRPOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 20,000,000 FXRP; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing, and one above the limit.
- Not run: the other routes, and a pause by the team.
- Where forged FXRP can go: the contract on Flare locks 38.7 million FXRP and pays them out when FXRP is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- Limits: FXRP moves at most 20 million in one window, here and on Flare. Taking all of it needs two rounds.
- What it is worth: about $27.9 million at a market price that no feed here checks, and nobody could sell it at that price: the liquidity found on that chain was about $3.3 million. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the routes: forged FXRP can also reach Flare through BNB Chain, Base, HyperEVM, Katana or Monad (ways-home), so all six have to be cleared. 0x42d660c6 can do it (route-owner, route-close). Then nothing can be sent or minted (close-all), honest FXRP included.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: names the FXRP locked on Flare that forged FXRP takes, and the route its team can close (#7391).
- 2027-01-02: the action closes every route (skylenet, #7452).
