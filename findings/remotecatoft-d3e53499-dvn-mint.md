---
id: remotecatoft-d3e53499-dvn-mint
format: 2
title: "Forged bridge messages mint CAT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd3e53499e23d44807343056378fb13ebc56827ac"
  name: "RemoteCatOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd3e53499e23d44807343056378fb13ebc56827ac#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb21fd2a619c1c94c00b07f5214d6a30d6d313724"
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
  source: "0xd3e53499e23d44807343056378fb13ebc56827ac"
  file: "RemoteCatOFT.sol"
  line: 3155
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xd3e53499e23d44807343056378fb13ebc56827ac"
  fn: "symbol()(string)"
  is: "CAT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xd3e53499e23d44807343056378fb13ebc56827ac"
  fn: "totalSupply()(uint256)"
  is: 146793387831131000000000000
  says: "the supply here is 146,793,387 CAT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xd3e53499e23d44807343056378fb13ebc56827ac"
  fn: "peers(uint32)(bytes32)"
  args: [30339]
  is: "0x000000000000000000000000fc9ac8d85b400686b195d06cba0004758a99e3e0"
  says: "a sender is set for Ink, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd3e53499e23d44807343056378fb13ebc56827ac", 30339]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Ink counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d3e53499e23d44807343056378fb13ebc56827ac0000000000000000000000000000000000000000000000000000000000007683"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Ink counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd3e53499e23d44807343056378fb13ebc56827ac"]
  is: "0xb21fd2a619c1c94c00b07f5214d6a30d6d313724"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d3e53499e23d44807343056378fb13ebc56827ac000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076830000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb21fd2a619c1c94c00b07f5214d6a30d6d313724"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d3e53499e23d44807343056378fb13ebc56827ac000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076830000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xb21fd2a619c1c94c00b07f5214d6a30d6d313724"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0xb21fd2a619c1c94c00b07f5214d6a30d6d313724"
  min: 21
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xd3e53499e23d44807343056378fb13ebc56827ac"
  fn: "owner()(address)"
  is: "0xb21fd2a619c1c94c00b07f5214d6a30d6d313724"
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
  call: "0xd3e53499e23d44807343056378fb13ebc56827ac"
  fn: "peers(uint32)(bytes32)"
  args: [30339]
  is: "0x000000000000000000000000fc9ac8d85b400686b195d06cba0004758a99e3e0"
  says: "the contract on Ink that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "the contract on Ink locks 146.8 million CAT and pays all of it out on a genuine message from here"
  for: [what, notes]
- id: "no-impl"
  storage: "0xd3e53499e23d44807343056378fb13ebc56827ac"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is set: this address runs its own code"
  for: [upgradeable, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: CAT: two verifiers, three keys; the key 0xb21fd2a6 can switch them; the run mints the supply again; Ink's contract pays out its locked tokens"
  claims: "6284c0f94d2e65305fec83b93d9d17fcc62763c0c5e5c93e06a91cbddf56f526"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the owner's plain key 0xb21fd2a6 as the one switch key; switch passes from it and reverts from another; two verifiers give three keys; the one-key run mints."
  claims: "01dbc3e105d4fab17285d894deff1312cec3cbae5f5256edf1e28c448f044caf"
related: []
---

## What happens

This LayerZero bridge mints CAT on messages from Ink. One counts once two verifiers sign it with ECDSA keys. With three keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker mints CAT at will. Sent home to Ink, they release the 146.8 million CAT locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xd3e53499e23d44807343056378fb13ebc56827ac#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Ink through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 146,793,387 CAT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at RemoteCatOFT.sol line 3155.

A sender is set for one chain; the run uses Ink. Who can change it: 0xb21fd2a6, a plain account that has sent 21 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 13,333 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,740,000: 0xb21fd2a619c1c94c00b07f5214d6a30d6d313724
- Sourcify for 0xd3e53499e23d44807343056378fb13ebc56827ac: verified, name RemoteCatOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the three keys the verifiers need.
- Where forged CAT can go: its home contract on Ink locks 146.8 million CAT and pays out to whoever sends CAT home. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027). So a forger takes the originals too, not only new tokens.
- Fewest keys: one. 0xb21fd2a6 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
