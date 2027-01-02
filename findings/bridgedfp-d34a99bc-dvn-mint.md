---
id: bridgedfp-d34a99bc-dvn-mint
format: 2
title: "Forged bridge messages mint IMD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  name: "BridgedFP"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close all three of its routes before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  file: "lib/devtools/packages/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  fn: "token()(address)"
  is: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  fn: "symbol()(string)"
  is: "IMD"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  fn: "totalSupply()(uint256)"
  is: 4193912168476000000000000
  says: "the supply here is 4,193,912 IMD"
  for: [evidence-3, notes]
- id: peer
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x0000000000000000000000005f7bb59365ce557c26dbcaa4ee9d39a4b95b7127"
  says: "a sender is set for chain id 30416, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from chain id 30416 counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d34a99bc0f67ae1bbd63c660e6d0b0dd03e263b700000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from chain id 30416 counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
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
  args: ["0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"]
  is: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076d000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076d000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
  is: empty
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
  min: 2980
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
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000ab152db8aac047b6757ffcf495ffe88d7712690a"
  says: "the contract on Base that this one sends IMD to"
  for: [what, notes]
- id: home-lock
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b6a6c92faf061e5c8959f110eb22309222d81196/minter-homes-lock/README.md"
  says: "the contract on Base locks 4.28 million Fren Pet and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: route-owner
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  fn: "owner()(address)"
  is: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
  is: "0x"
  says: "called by that account, it clears the route to Base"
  for: [action, notes]
- id: route-close-other
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  file: "lib/devtools/packages/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
- id: route-close-30110
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
  is: "0x"
  says: "called by that account, it clears the route to Arbitrum too"
  for: [action, notes]
- id: route-close-30416
  call: "0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076d00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7"
  is: "0x"
  says: "called by that account, it clears the route to chain 30416 too"
  for: [action, notes]
- id: ways-home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6691c4e08d5f8548d20677891d322aede4accea/minter-homes-lock/ways-home.txt"
  says: "the other chains it sends to, and whether each has a route on to Base"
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
  claims: "eca28db3b600d4988957a9caa4f1aca44055c1076aef24c74f280b7e0f4f5e68"
- who: "skylenet:T-01a2d512-8a78-7778-81d7-e575aa0addb4, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass: two chain-30416 verifiers (three keys) and the owner key that switches them (refused from another); all three routes clear in the fork run; 4.28M Fren Pet locked on Base pays on a genuine message."
  claims: "4d86ee7cc1fe7c97b5e46ffc57fb2a22c6e288925b83967baf738b6088cf524d"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

IMD is a LayerZero token, minted on messages from chain 30416. One counts once two verifiers sign it with ECDSA keys. With three keys, or the owner's one key, which can first switch the verifiers, a quantum attacker mints IMD, sends it home to Base, and takes the 4.28 million Fren Pet locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from chain id 30416 through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 4,193,912 IMD. Before, the supply was 4,193,912.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, chain id 30416, that takes two required verifiers, no optional one: 0x589dedbd, 0xa59ba433. Together they need three keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x047f606f, a plain account, sets the verifiers. It has sent 2,980 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 22,990 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x047f606fd5b2baa5f5c6c4ab8958e45cb6b054b7
- Sourcify for 0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7: verified, name BridgedFP
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 4,193,912 IMD; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Where forged IMD can go: the contract on Base locks 4.28 million Fren Pet, its name there, and pays them out when IMD is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- What it is worth: about $3.7 million at a market price that no feed here checks, and nobody could sell it at that price: the liquidity found on that chain was about $0.25 million. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the routes: forged IMD can also reach Base through Arbitrum or chain 30416 (ways-home), so all three have to be cleared. 0x047f606f can do it (route-owner, route-close). Then nothing can be sent or minted (close-all), honest IMD included.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: names the Fren Pet locked on Base that forged IMD takes, and the route its team can close (#7391).
- 2027-01-02: the front counts the fewest forged keys by either path, the verifiers' or those that can switch them (#7194).
- 2027-01-02: the action closes every route (skylenet, #7452).
