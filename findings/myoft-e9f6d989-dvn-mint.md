---
id: myoft-e9f6d989-dvn-mint
format: 2
title: "Forged bridge messages mint vTAO without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close the route to SubTensor EVM before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  fn: "symbol()(string)"
  is: "vTAO"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  fn: "totalSupply()(uint256)"
  is: 362909000000000000
  says: "the supply here is 0.3629 vTAO"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000058ea2bb193b1429cb90d24195e6ac4ccb0b27a12"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e9f6d9898f9269b519e1435e6ebaff766c7f46bf0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"]
  is: "0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e9f6d9898f9269b519e1435e6ebaff766c7f46bf000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e9f6d9898f9269b519e1435e6ebaff766c7f46bf000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0"
  min: 11
  says: "transactions it has sent"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  fn: "owner()(address)"
  is: "0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/MintersBelow30.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "peer-subtensor"
  call: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  fn: "peers(uint32)(bytes32)"
  args: [30374]
  is: "0x00000000000000000000000079ce842deaa61d7668a2f31d964502f0d777ba89"
  says: "a sender is set for SubTensor EVM, so its messages are accepted"
  for: [what, notes]
- id: "library-subtensor"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf", 30374]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from SubTensor EVM counts"
  for: [evidence-2, notes]
- id: "verifiers-subtensor"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e9f6d9898f9269b519e1435e6ebaff766c7f46bf00000000000000000000000000000000000000000000000000000000000076a6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from SubTensor EVM counts with one required verifier, and one of 1 optional"
  for: [what, evidence-2, justification]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "every route's verifier set and the fewest keys each app needs"
  for: [what, notes]
- id: "home-peer"
  call: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  fn: "peers(uint32)(bytes32)"
  args: [30374]
  is: "0x00000000000000000000000079ce842deaa61d7668a2f31d964502f0d777ba89"
  says: "the contract on SubTensor EVM that this one sends vTAO to"
  for: [what, notes]
- id: "home-lock"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "the contract on SubTensor EVM locks 86.830055 vTAO and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: "route-owner"
  call: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  fn: "owner()(address)"
  is: "0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: "route-close"
  call: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076a60000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0"
  is: "0x"
  says: "called by that account, it clears the route to SubTensor EVM"
  for: [action, notes]
- id: "route-close-other"
  call: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076a60000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "route-closed"
  source: "0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: "if (peer == bytes32(0)) revert NoPeer(_eid);"
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5fd-af62-70d6-9e9f-158174d9f9ef, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,740,000: the SubTensor EVM route needs three keys, the delegate is one plain key, and its lockbox pays 86.830055 vTAO (minter-routes-7546)."
  claims: "d1074b81d72cb00e35017331db0aa548ddd37e63930d914b635632ba9a69faff"
related: []
---

## What happens

This LayerZero bridge mints vTAO on a message from another chain. Three forged verifier keys on the route from SubTensor EVM are enough, or one forged key of the delegate 0xd716bfc7, a plain key, which can switch the verifiers first. Forged vTAO sent home takes the 86.83 vTAO locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from SubTensor EVM through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt) on the BNB Chain route, test keys in the verifiers' place mint 0.3629 vTAO, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 10 chains; the run uses BNB Chain. The route from TON, Berachain or SubTensor EVM needs three keys (589dedbd quorum 2 and a59ba433 quorum 1); BNB Chain, Polygon, Arbitrum, Optimism, Gnosis and Base need four (589dedbd quorum 2 and d56e4eab quorum 2); Avalanche needs five. Who can change it: 0xd716bfc7, a plain account that has sent 11 transactions, is both the owner and the delegate and sets the verifiers.

A shorter way in: one forged key of that account switches the verifiers first (switch).

Where forged vTAO can go: the contract on SubTensor EVM locks 86.830055 vTAO and pays it out on a genuine message from here (home-lock). The TON peer's jetton wallet holds 0.

Guards: no pause, cap or rate limit on the bridge mint; the team can clear a route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xd716bfc71f274e6a3aab6c6adf1e062d1e0160f0
- Sourcify for 0xe9f6d9898f9269b519e1435e6ebaff766c7f46bf: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: TON, Berachain and SubTensor EVM need three keys; BNB Chain, Polygon, Arbitrum, Optimism, Gnosis and Base four; Avalanche five. The fewest is three (peer-subtensor, verifiers-subtensor, quorum-589dedbd, quorum-a59ba433); the delegate 0xd716bfc7 needs one key (delegate, switch).
- Not run: a pause by the team.
- Where forged vTAO can go: the contract on SubTensor EVM locks 86.830055 vTAO and pays it out when vTAO is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- Closing the route: 0xd716bfc7 can clear it in one call (route-owner, route-close). Honest vTAO can't go home either until it is reopened.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected: three forged verifier keys on the route from SubTensor EVM, the fewest of its routes, or one forged key of the delegate 0xd716bfc7, which can switch the verifiers first; names the 86.830055 vTAO locked there (#7194, #7302, #7528).
