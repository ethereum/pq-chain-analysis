---
id: wolf-044fe338-dvn-mint
format: 2
title: "Forged bridge messages mint WOLF without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  name: "Wolf"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x044fe33895cb7c6e4566da8e24420c1110933a63#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9e6bbd2204ef8df16b5e6db01d13f8a339f82d55"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close the route to Arbitrum before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  fn: "token()(address)"
  is: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  fn: "symbol()(string)"
  is: "WOLF"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  fn: "totalSupply()(uint256)"
  is: 73187083260836147000000000000
  says: "the supply here is 73,187,083,261 WOLF"
  for: [evidence-3, notes]
- id: peer
  call: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x0b161d5fc835f6e3901ffcc39403bfd68b3cbefe4b6abac4a90dc0a61ddb3291"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x044fe33895cb7c6e4566da8e24420c1110933a63", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000044fe33895cb7c6e4566da8e24420c1110933a6300000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x044fe33895cb7c6e4566da8e24420c1110933a63"]
  is: "0x9e6bbd2204ef8df16b5e6db01d13f8a339f82d55"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000044fe33895cb7c6e4566da8e24420c1110933a63000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9e6bbd2204ef8df16b5e6db01d13f8a339f82d55"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000044fe33895cb7c6e4566da8e24420c1110933a63000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0x9e6bbd2204ef8df16b5e6db01d13f8a339f82d55"
  is: empty
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0x9e6bbd2204ef8df16b5e6db01d13f8a339f82d55"
  min: 292
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: home-peer
  call: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000000829b87d4f8b4c347a0643248d3017d7bc7fa0b0"
  says: "the contract on Arbitrum that this one sends WOLF to"
  for: [what, notes]
- id: home-lock
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b6a6c92faf061e5c8959f110eb22309222d81196/minter-homes-lock/README.md"
  says: "the contract on Arbitrum locks 100.0 billion WOLF and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: route-owner
  call: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  fn: "owner()(address)"
  is: "0x9e6bbd2204ef8df16b5e6db01d13f8a339f82d55"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9e6bbd2204ef8df16b5e6db01d13f8a339f82d55"
  is: "0x"
  says: "called by that account, it clears the route to Arbitrum"
  for: [action, notes]
- id: route-close-other
  call: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0x044fe33895cb7c6e4566da8e24420c1110933a63"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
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
  claims: "a05efd61a17705587802d8424abe3333005755460ae9fa4fec9fedb3052cacad"
- who: "skylenet:T-01a2d4b2-f5fe-76cb-8faa-c5b343e9113e, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint line, Solana route's one verifier (two keys), owner key that switches it and clears the route; Arbitrum lock of 100.0B WOLF pays out on a delivered message (re-read at Arbitrum block 538853201)"
  claims: "0b8ab4cf50e407f7af608380f57c6b4c5ea27a17521d65ce7a1ca66e78743f5c"
- who: "skylenet:T-01a2d512-8a78-7778-81d7-e575aa0addb4, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass: Solana route's one verifier (two keys) and the owner key that switches it (refused from another); 100.0B WOLF locked on Arbitrum pays on a genuine message; one route home."
  claims: "930e13105db8039c8f1a081d2e4e2ec00db09bcdd8086912ace5911cd4d21a5c"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

WOLF is a LayerZero token, minted on messages from Solana. One counts once one verifier signs it with ECDSA keys. With two keys, or the owner's one key, which can first switch the verifiers, a quantum attacker mints WOLF at will, sends it home to Arbitrum, and takes the 100.0 billion locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x044fe33895cb7c6e4566da8e24420c1110933a63#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifier's place mint 73,187,083,261 WOLF. Before, the supply was 73,187,083,261.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, Solana, that takes one required verifier, no optional one: 0x589dedbd. Together they need two keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x9e6bbd22, a plain account, sets the verifiers. It has sent 292 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,167 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x9e6bbd2204ef8df16b5e6db01d13f8a339f82d55
- Etherscan for 0x044fe33895cb7c6e4566da8e24420c1110933a63: verified, name Wolf
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 73,187,083,261 WOLF; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Where forged WOLF can go: the contract on Arbitrum locks 100.0 billion WOLF and pays them out when WOLF is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- What it is worth: about $387 million at a market price that no feed here checks, and nobody could sell it at that price: no market was found on that chain. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the route: 0x9e6bbd22 can clear it in one call (route-owner, route-close). Honest WOLF can't go home either until it is reopened.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: names the WOLF locked on Arbitrum that forged WOLF takes, and the route its team can close (#7391).
- 2027-01-02: the front counts the fewest forged keys by either path, the verifiers' or those that can switch them (#7194).
