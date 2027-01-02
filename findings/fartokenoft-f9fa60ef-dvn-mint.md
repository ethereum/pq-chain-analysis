---
id: fartokenoft-f9fa60ef-dvn-mint
format: 2
title: "Forged bridge messages mint FAR without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"
  name: "FarTokenOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x59d8e70a74ebed2247814c648b79dac507ae7ba8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"
  file: "contracts/FarTokenOFT.sol"
  line: 52
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states, in the token's own _credit"
  for: [what, evidence-1]
- id: "cap-rule"
  source: "0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"
  file: "contracts/FarTokenOFT.sol"
  line: 48
  has: "require(totalSupply() + _amountLD <= MAX_SUPPLY"
  says: "a mint must keep the supply within the cap"
  for: [what, notes]
- id: "cap"
  call: "0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"
  fn: "maxSupply()(uint256)"
  is: 5000000000000000000000000000
  says: "the cap is 5,000,000,000 FAR, so about 4,546,000,000 more can be minted here"
  for: [what, notes]
- id: "symbol"
  call: "0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"
  fn: "symbol()(string)"
  is: "FAR"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"
  fn: "totalSupply()(uint256)"
  is: 453558498797773000000000000
  says: "the supply here is 453,558,498 FAR"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000dc816b6bd4786720e91eb17d4dabf0e1eef5ee91"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f9fa60ef4f23f00cce403cc4d2c11baf4880a0d60000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"]
  is: "0x59d8e70a74ebed2247814c648b79dac507ae7ba8"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f9fa60ef4f23f00cce403cc4d2c11baf4880a0d6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x59d8e70a74ebed2247814c648b79dac507ae7ba8"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f9fa60ef4f23f00cce403cc4d2c11baf4880a0d6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x59d8e70a74ebed2247814c648b79dac507ae7ba8"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0x59d8e70a74ebed2247814c648b79dac507ae7ba8"
  min: 32
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"
  fn: "owner()(address)"
  is: "0x59d8e70a74ebed2247814c648b79dac507ae7ba8"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "home-peer"
  call: "0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x0000000000000000000000001a53f62a8eeee5cea2aa822dd0c8b5ed1ff20159"
  says: "the contract on Polygon that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8853f2d842c7bbb8f53feb86e68f061dbede18a2/minter-homes-3/README.md"
  says: "the contract on Polygon locks 3.76 billion FAR and pays all of it out on a genuine message from here"
  for: [what, notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FAR: four verifiers, six keys, within a fixed cap; the key 0x59d8e70a can switch them; the run mints the supply again; Polygon's contract pays out its locked tokens"
  claims: "c6d043791e4ba5cec1e7d807b8b56c38636239d14423de70b79ac1da3024bd5a"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the owner's plain key 0x59d8e70a as the one switch key; switch passes from it and reverts from another; four verifiers give six keys; the one-key run mints."
  claims: "85bcee5328501ffd452342b27a14b1e78a8e00b854959a4577724650f5aefb9d"
related: []
---

## What happens

This LayerZero bridge mints FAR on messages from BNB Chain. One counts once four verifiers sign it with ECDSA keys. With six keys, or its owner's plain key, which can first switch the verifiers, a quantum attacker mints FAR up to its cap and takes the 3.76 billion FAR locked on Polygon.

## Evidence

- [Its code](https://etherscan.io/address/0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt), test keys in the verifiers' place mint 453,558,498 FAR, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints in its own `_credit` (FarTokenOFT.sol line 52, which replaces the library's), once the supply stays within the cap (line 48). The cap is 5,000,000,000 FAR against 453,558,498 minted here; the cap is a constant, with no setter.

Peers are set for 3 chains; the run uses BNB Chain. Who can change it: 0x59d8e70a, a plain account that has sent 32 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,605 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x59d8e70a74ebed2247814c648b79dac507ae7ba8
- Sourcify for 0xf9fa60ef4f23f00cce403cc4d2c11baf4880a0d6: verified, name FarTokenOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the six keys the verifiers need.
- Where forged FAR can go: its home contract on Polygon locks 3.76 billion FAR and pays out to whoever sends FAR home. That message is genuine, so no further key is needed (home, read on that chain on 2 January 2027). So a forger takes the originals too, not only new tokens.
- Fewest keys: one. 0x59d8e70a owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added where the forged tokens can go and another way in (#7391).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
