---
id: token-915424ac-dvn-mint
format: 2
title: "Forged bridge messages mint PROS without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x915424ac489433130d92b04096f3b96c82e92a9d"
  name: "Token"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x915424ac489433130d92b04096f3b96c82e92a9d#code
  proxy_of: "0x2e09021eb5e7a9f874eb5ed59355816f4334e4e5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8fbb932524311fad5692fa3dcf7f00433d18eb9c"
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x2e09021eb5e7a9f874eb5ed59355816f4334e4e5"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x915424ac489433130d92b04096f3b96c82e92a9d"
  fn: "token()(address)"
  is: "0x915424ac489433130d92b04096f3b96c82e92a9d"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x915424ac489433130d92b04096f3b96c82e92a9d"
  fn: "symbol()(string)"
  is: "PROS"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x915424ac489433130d92b04096f3b96c82e92a9d"
  fn: "totalSupply()(uint256)"
  is: 52216829495329380717082019
  says: "the supply here is 52,216,829 PROS"
  for: [evidence-3, notes]
- id: peer
  call: "0x915424ac489433130d92b04096f3b96c82e92a9d"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000915424ac489433130d92b04096f3b96c82e92a9d"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x915424ac489433130d92b04096f3b96c82e92a9d", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000915424ac489433130d92b04096f3b96c82e92a9d0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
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
  args: ["0x915424ac489433130d92b04096f3b96c82e92a9d"]
  is: "0x06c7d8111325d5080443e811499847b6115ce0bb"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000915424ac489433130d92b04096f3b96c82e92a9d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x06c7d8111325d5080443e811499847b6115ce0bb"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000915424ac489433130d92b04096f3b96c82e92a9d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0x06c7d8111325d5080443e811499847b6115ce0bb"
  is: empty
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0x06c7d8111325d5080443e811499847b6115ce0bb"
  min: 43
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
- id: sent-1
  logs: "0x8e870d67f660d95d5be530380d0ec0bd388289e1"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9d1e08c7793af67e9d92fe308d5697fb81d3e43", "0x000000000000000000000000915424ac489433130d92b04096f3b96c82e92a9d"]
  from: 22676854
  to: 22676854
  count: 1
  has: "0000000000000000000000000000000000000000000000006f4185469b8b5c00"
  says: "8.02 of its 12.69 USDP came from this account"
  for: [whose, notes]
- id: sent-2
  logs: "0x8e870d67f660d95d5be530380d0ec0bd388289e1"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9d1e08c7793af67e9d92fe308d5697fb81d3e43", "0x000000000000000000000000915424ac489433130d92b04096f3b96c82e92a9d"]
  from: 22698479
  to: 22698479
  count: 1
  has: "0000000000000000000000000000000000000000000000002f020ba1f723e800"
  says: "3.39 more came from it"
  for: [whose, notes]
- id: sent-3
  logs: "0x8e870d67f660d95d5be530380d0ec0bd388289e1"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9d1e08c7793af67e9d92fe308d5697fb81d3e43", "0x000000000000000000000000915424ac489433130d92b04096f3b96c82e92a9d"]
  from: 22668463
  to: 22668463
  count: 1
  has: "00000000000000000000000000000000000000000000000011ccd0a2716d0c00"
  says: "and 1.28 more"
  for: [whose, notes]
- id: owner-not-sender
  call: "0x915424ac489433130d92b04096f3b96c82e92a9d"
  fn: "owner()(address)"
  is: "0x8fbb932524311fad5692fa3dcf7f00433d18eb9c"
  says: "the token's owner is another account"
  for: [whose, notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mint line, required verifiers and quorums, the delegate that switches them, the pinned fork run, and whose: transfers from non-owner accounts (deposit code for the vault), all re-read"
  claims: "2e8663a7d27bd37e8e0b329b565a6d2ade9f756e3ac82a7ce463508855cd3ace"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BNB and Base both need 6 keys, the minimum; delegate 0x06c7d811 is a plain key (nonce 43), switch passes and stranger reverts; run-one-key mints."
  claims: "cf50b9400a77ec2869da54febd541f4a19c5744a34c6f0e1e4d3ec21a79e33d9"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

PROS is a LayerZero token: it mints PROS when a message from BNB Chain says so. The message counts once four verifiers sign it with ECDSA keys. With six keys, or just the plain key 0x06c7d811, which can first switch the verifiers, a quantum attacker doubles the supply, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x2e09021eb5e7a9f874eb5ed59355816f4334e4e5#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 52,216,829 PROS. Before, the supply was 52,216,829.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, BNB Chain, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x06c7d811, a plain account, sets the verifiers. It has sent 43 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 163 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x2e09021eb5e7a9f874eb5ed59355816f4334e4e5
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,738,500: 0x8fbb932524311fad5692fa3dcf7f00433d18eb9c
- the verified source of 0x2e09021eb5e7a9f874eb5ed59355816f4334e4e5 can upgrade: _authorizeUpgrade in Token does not always revert
- Sourcify for 0x915424ac489433130d92b04096f3b96c82e92a9d: verified, name ERC1967Proxy
- Sourcify for 0x2e09021eb5e7a9f874eb5ed59355816f4334e4e5: verified, name Token
- value at block 26,738,500: 0.00 ETH + 1 priced token = $13
- `value.usd` is what the contract itself holds. The run minted 52,216,829 PROS; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The stablecoins here were sent by accounts that are not the owner, to a token contract that keeps no deposits. So the money is read as theirs (`users`).
- Fewest keys: one. 0x06c7d811 can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: whose money it holds shown from the transfers; the sentence on other routes dropped (#6579).
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
