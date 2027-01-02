---
id: gbpa-bbe6aab0-dvn-mint
format: 2
title: "Forged bridge messages mint GBPA without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b"
  name: "GBPA"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b#code
  proxy_of: "0x4b55cc51901ef212a6cb4fa5e5daa6575afdd3f0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2ebc550927191e2ef13cedbcf2886dcd810dabc9"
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
- id: mint
  source: "0x4b55cc51901ef212a6cb4fa5e5daa6575afdd3f0"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b"
  fn: "token()(address)"
  is: "0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b"
  fn: "symbol()(string)"
  is: "GBPA"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b"
  fn: "totalSupply()(uint256)"
  is: 1004727500000
  says: "the supply here is 1,004,728 GBPA"
  for: [evidence-3, notes]
- id: peer
  call: "0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000bbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000bbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff40000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-373a6e5c
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-3a4636e9
  call: "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-58249a2e
  call: "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b"]
  is: "0xbecf04e2348d00885c62d97d9629c99e581fe00f"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff40000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbecf04e2348d00885c62d97d9629c99e581fe00f"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff40000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0xbecf04e2348d00885c62d97d9629c99e581fe00f"
  is: empty
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0xbecf04e2348d00885c62d97d9629c99e581fe00f"
  min: 36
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
- id: app-owner
  call: "0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b"
  fn: "owner()(address)"
  is: "0xbecf04e2348d00885c62d97d9629c99e581fe00f"
  says: "that account owns this contract too"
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
  claims: "639d43d97373be48cc165cec56e900ea19ccdbb8d3719932b3253411104e15b2"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4 routes re-read: all 4 keys, as the front says; delegate = owner 0xbecf04e2 is a plain key (nonce 36, checked), switch works, stranger reverts; run-one-key mints with that one key."
  claims: "8c0a65d9f2f0717367fc825bbc6b1a90b5df5d5fa1b03a41b420da6bcee1abea"
related: [dvn-373a6e5c-dvn-ecdsa-signers, dvn-373a6e5c-rotate-signer-before-migrating, dvn-3a4636e9-dvn-ecdsa-signers, dvn-3a4636e9-rotate-signer-before-migrating, dvn-58249a2e-dvn-ecdsa-signers, dvn-58249a2e-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating]
---

## What happens

GBPA is a LayerZero token: it mints GBPA when a message from Base says so. The message counts once four verifiers have signed it with ECDSA keys. With four keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker doubles the supply, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x4b55cc51901ef212a6cb4fa5e5daa6575afdd3f0#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 1,004,728 GBPA. Before, the supply was 1,004,728.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, Base, that takes four required verifiers, no optional one: 0x373a6e5c, 0x3a4636e9, 0x58249a2e, 0xa4fe5a5b. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xbecf04e2, a plain account, sets the verifiers. It has sent 36 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 2,227 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x4b55cc51901ef212a6cb4fa5e5daa6575afdd3f0
- EIP-1967 admin slot at block 26,738,500: 0x2ebc550927191e2ef13cedbcf2886dcd810dabc9
- Sourcify for 0xbbe6aab0ed76e90aea0d1cd978ec231c8adcdf8b: verified, name TransparentUpgradeableProxy
- Etherscan for 0x4b55cc51901ef212a6cb4fa5e5daa6575afdd3f0: verified, name GBPA
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 1,004,728 GBPA; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0xbecf04e2 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
