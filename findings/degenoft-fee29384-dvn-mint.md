---
id: degenoft-fee29384-dvn-mint
format: 2
title: "Forged bridge messages mint DEGEN without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xfee293840d23b0b2de8c55e1cf7a9f01c157767c"
  name: "DEGENOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfee293840d23b0b2de8c55e1cf7a9f01c157767c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2448e6487c3603860cf48f0a82f8ab944b761e9b"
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
  source: "0xfee293840d23b0b2de8c55e1cf7a9f01c157767c"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xfee293840d23b0b2de8c55e1cf7a9f01c157767c"
  fn: "symbol()(string)"
  is: "DEGEN"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xfee293840d23b0b2de8c55e1cf7a9f01c157767c"
  fn: "totalSupply()(uint256)"
  is: 30163170216033000000000000
  says: "the supply here is 30,163,170 DEGEN"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xfee293840d23b0b2de8c55e1cf7a9f01c157767c"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000009f07f8a82cb1af1466252e505b7b7ddee103bc91"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xfee293840d23b0b2de8c55e1cf7a9f01c157767c", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000fee293840d23b0b2de8c55e1cf7a9f01c157767c000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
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
  args: ["0xfee293840d23b0b2de8c55e1cf7a9f01c157767c"]
  is: "0x2448e6487c3603860cf48f0a82f8ab944b761e9b"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000fee293840d23b0b2de8c55e1cf7a9f01c157767c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2448e6487c3603860cf48f0a82f8ab944b761e9b"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000fee293840d23b0b2de8c55e1cf7a9f01c157767c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x2448e6487c3603860cf48f0a82f8ab944b761e9b"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x2448e6487c3603860cf48f0a82f8ab944b761e9b"
  min: 48
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xfee293840d23b0b2de8c55e1cf7a9f01c157767c"
  fn: "owner()(address)"
  is: "0x2448e6487c3603860cf48f0a82f8ab944b761e9b"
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
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8853f2d842c7bbb8f53feb86e68f061dbede18a2/minter-homes-3/README.md"
  says: "the other chains that were read mint DEGEN too, or lock next to nothing"
  for: [notes]
- id: "peer-weak"
  call: "0xfee293840d23b0b2de8c55e1cf7a9f01c157767c"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0xc94239dbdfefc83567bc67bc00a097710bdf9eea50210f291535498955bdfefd"
  says: "a sender is set for Solana, so its messages are accepted too"
  for: [what, notes]
- id: "library-weak"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xfee293840d23b0b2de8c55e1cf7a9f01c157767c", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the same library decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers-weak"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000fee293840d23b0b2de8c55e1cf7a9f01c157767c00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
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
- id: "run-setter"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run-setters.txt"
  says: "the run on a fork: that key names a verifier and mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-setter-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/Setters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "run-weak"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt"
  says: "the run on a fork for Solana: minted with three test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-weak-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/WeakRoutes.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: DEGEN: three verifiers, four keys; the key 0x2448e648 can switch them; the run mints the supply again; Base locks only 15 DEGEN, Degen Chain not read"
  claims: "1a21963334d520773a0118f71cb8383d45f0913d4b6f9e2bac125c4caf7daf0e"
- who: "skylenet:T-01a2d4de-20f4-7587-964c-4d45cb859238, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solana's route needs three keys (two verifiers, quorums 2 and 1); the plain-key delegate 0x2448e648 switches verifiers; the fork run mints 1,000,000 DEGEN with three test keys and refuses one short."
  claims: "edcfb7c07d478de9476ae2eff11f9188c1978ac02b0dedd5e546404f90e1e062"
related: []
---

## What happens

This LayerZero bridge mints DEGEN when a message from another chain says so. Three forged verifier keys on the route from Solana are enough, or one forged key of the account that can switch the verifiers first. Either way a quantum attacker mints DEGEN at will.

## Evidence

- [Its code](https://etherscan.io/address/0xfee293840d23b0b2de8c55e1cf7a9f01c157767c#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x2448e6487c3603860cf48f0a82f8ab944b761e9b) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run-setters.txt), that key names a verifier of its own and mints 1,000,000 DEGEN. Three test keys in the two verifiers' place [do the same](https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt); one verifier short, it is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84.

Peers are set for 5 chains. Four of them need three verifiers, four keys; Solana needs two, three keys. Who can change it: 0x2448e648, a plain account that has sent 48 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,383 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x2448e6487c3603860cf48f0a82f8ab944b761e9b
- Sourcify for 0xfee293840d23b0b2de8c55e1cf7a9f01c157767c: verified, name DEGENOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: Arbitrum (run), Solana (run-weak) and the setter (run-setter). Not run: the other routes, and a pause by the team.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the three keys the weakest route needs.
- Where forged DEGEN can go: nowhere found that pays out something else. On Arbitrum, Robinhood Chain and Solana the other ends mint. The one on Base locks originals, but held only 15 DEGEN. The one on Degen Chain could not be read (home). Every burn of it on Ethereum was a bridge send.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added where the forged tokens can go and another way in (#7391).
- 2027-01-02: the weakest open route and the setter's key give the number of keys (#7435).
