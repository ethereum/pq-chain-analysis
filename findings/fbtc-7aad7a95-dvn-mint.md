---
id: fbtc-7aad7a95-dvn-mint
format: 2
title: "Forged bridge messages mint WFBTC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4"
  name: "FBTC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4#code
  proxy_of: "0x55e225ece70ea4ae6d97136a11bb8dc2fa4f9fc1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4eca89db1ef9458ae332e5b59ace488f7a832527"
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
  source: "0x55e225ece70ea4ae6d97136a11bb8dc2fa4f9fc1"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4"
  fn: "token()(address)"
  is: "0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4"
  fn: "symbol()(string)"
  is: "WFBTC"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4"
  fn: "totalSupply()(uint256)"
  is: 16600247464
  says: "the supply here is 166 WFBTC"
  for: [evidence-3, notes]
- id: peer
  call: "0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4"
  fn: "peers(uint32)(bytes32)"
  args: [30325]
  is: "0x0eac3fe6113d7172d686382836547ea25d6ddc9a617536f32ff7cfc4a6e26beb"
  says: "a sender is set for Movement, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4", 30325]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Movement counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007aad7a95fcf14b826ac96176590c8e7aad19bbd40000000000000000000000000000000000000000000000000000000000007675"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000753000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Movement counts with two required verifiers, no optional one"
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
  args: ["0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4"]
  is: "0xca05676d376f05d34cfedafcbf5923d9924e4723"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007aad7a95fcf14b826ac96176590c8e7aad19bbd4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca05676d376f05d34cfedafcbf5923d9924e4723"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007aad7a95fcf14b826ac96176590c8e7aad19bbd4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000007530000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0xca05676d376f05d34cfedafcbf5923d9924e4723"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs three of its owners"
  for: [notes]
- id: safe-owners
  call: "0xca05676d376f05d34cfedafcbf5923d9924e4723"
  fn: "getOwners()(address[])"
  is: ["0xaf44d5ea9852e6281e7719c8e3f344dd2a2c4a31", "0x7d201ab766ddb05b8219f9ed91dfb76ee6ceed35", "0xc27ea66b0d887edc095133300f3cbff9d26e477f", "0x4a91ad5778c916c4bb5a9e0602f3454089c42a95"]
  says: "the Safe's 4 owners"
  for: [notes]
- id: safe-used
  call: "0xca05676d376f05d34cfedafcbf5923d9924e4723"
  fn: "nonce()(uint256)"
  is: 26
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
  claims: "de54ca98103e20130490d81669a966b72326677fe7351c4d0ac691920608bb1e"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

WFBTC is a LayerZero token: it mints WFBTC when a message from Movement says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers three keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x55e225ece70ea4ae6d97136a11bb8dc2fa4f9fc1#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Movement through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 166 WFBTC. Before, the supply was 166.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, Movement, that takes two required verifiers, no optional one: 0x589dedbd, 0xa59ba433. Together they need three keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xca05676d, a Safe that needs three of four owners, sets the verifiers. The Safe has sent 26 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 2,739 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x55e225ece70ea4ae6d97136a11bb8dc2fa4f9fc1
- EIP-1967 admin slot at block 26,738,500: 0x4eca89db1ef9458ae332e5b59ace488f7a832527
- Sourcify for 0x7aad7a95fcf14b826ac96176590c8e7aad19bbd4: verified, name TransparentUpgradeableProxy
- Etherscan for 0x55e225ece70ea4ae6d97136a11bb8dc2fa4f9fc1: verified, name FBTC
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 166 WFBTC; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
