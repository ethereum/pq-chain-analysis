---
id: zerogravityoft-4b948d64-dvn-mint
format: 2
title: "Forged bridge messages mint 0G without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4b948d64de1f71fcd12fb586f4c776421a35b3ee"
  name: "ZeroGravityOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4b948d64de1f71fcd12fb586f4c776421a35b3ee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7a0cceb3b172ec11eaff88715ef7246a1abbb4d2"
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
  source: "0x4b948d64de1f71fcd12fb586f4c776421a35b3ee"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x4b948d64de1f71fcd12fb586f4c776421a35b3ee"
  fn: "symbol()(string)"
  is: "0G"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x4b948d64de1f71fcd12fb586f4c776421a35b3ee"
  fn: "totalSupply()(uint256)"
  is: 1935558047155000000000000
  says: "the supply here is 1,935,558 0G"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x4b948d64de1f71fcd12fb586f4c776421a35b3ee"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000004b948d64de1f71fcd12fb586f4c776421a35b3ee"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x4b948d64de1f71fcd12fb586f4c776421a35b3ee", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004b948d64de1f71fcd12fb586f4c776421a35b3ee0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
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
  args: ["0x4b948d64de1f71fcd12fb586f4c776421a35b3ee"]
  is: "0x7a0cceb3b172ec11eaff88715ef7246a1abbb4d2"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004b948d64de1f71fcd12fb586f4c776421a35b3ee000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7a0cceb3b172ec11eaff88715ef7246a1abbb4d2"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004b948d64de1f71fcd12fb586f4c776421a35b3ee000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x7a0cceb3b172ec11eaff88715ef7246a1abbb4d2"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0x7a0cceb3b172ec11eaff88715ef7246a1abbb4d2"
  min: 2
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x4b948d64de1f71fcd12fb586f4c776421a35b3ee"
  fn: "owner()(address)"
  is: "0x7a0cceb3b172ec11eaff88715ef7246a1abbb4d2"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "home-peer"
  call: "0x4b948d64de1f71fcd12fb586f4c776421a35b3ee"
  fn: "peers(uint32)(bytes32)"
  args: [30388]
  is: "0x0000000000000000000000004b948d64de1f71fcd12fb586f4c776421a35b3ee"
  says: "the contract on 0G chain that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "the contract on 0G chain locks 6.9 million 0G and pays all of it out on a genuine message from here"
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
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0G: route, two verifiers and three keys re-read; the key 0x7a0cceb3 can switch them; the run mints the supply again; the 0G chain's contract pays out its locked coins"
  claims: "90ba217dca8c85e672050793beb380b2464f396a0be5ea310b2e37bf2176678d"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the owner's plain key 0x7a0cceb3 as the one switch key; switch passes from it and reverts from another; two verifiers give three keys; the one-key run mints."
  claims: "f972a6c4266771b8f6868051318a9e012e0d2ada6f70ffdcd7b579c4a529dfb0"
related: []
---

## What happens

This LayerZero bridge mints 0G on messages from BNB Chain. One counts once two verifiers sign it with ECDSA keys. With three keys, or its owner's plain key, which can first switch the verifiers, a quantum attacker mints 0G at will, and takes the 6.9 million 0G locked on the 0G chain.

## Evidence

- [Its code](https://etherscan.io/address/0x4b948d64de1f71fcd12fb586f4c776421a35b3ee#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 1,935,558 0G, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains; the run uses BNB Chain. Who can change it: 0x7a0cceb3, a plain account that has sent 2 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,860 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x7a0cceb3b172ec11eaff88715ef7246a1abbb4d2
- Sourcify for 0x4b948d64de1f71fcd12fb586f4c776421a35b3ee: verified, name ZeroGravityOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the three keys the verifiers need.
- Where forged 0G can go: its home contract on the 0G chain locks 6.9 million 0G and pays out to whoever sends 0G home. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027). So a forger takes the originals too, not only new tokens.
- Fewest keys: one. 0x7a0cceb3 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
