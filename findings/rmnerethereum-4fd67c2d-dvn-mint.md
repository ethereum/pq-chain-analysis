---
id: rmnerethereum-4fd67c2d-dvn-mint
format: 2
title: "Forged bridge messages mint RMNER without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  name: "RMNEREthereum"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xffda4f634120e0f9e56228db99475d61b5238a20"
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
  source: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  fn: "symbol()(string)"
  is: "RMNER"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  fn: "totalSupply()(uint256)"
  is: 559901912807000000000000
  says: "the supply here is 559,901 RMNER"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x2de0ebebcfbdddfcf7b113a619af2b0c98ec1a65beea767e044ca9f045db84de"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004fd67c2d9e8c4fdd9c66954bafe124ca50fc181900000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"]
  is: "0xffda4f634120e0f9e56228db99475d61b5238a20"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004fd67c2d9e8c4fdd9c66954bafe124ca50fc1819000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xffda4f634120e0f9e56228db99475d61b5238a20"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004fd67c2d9e8c4fdd9c66954bafe124ca50fc1819000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0xffda4f634120e0f9e56228db99475d61b5238a20"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0xffda4f634120e0f9e56228db99475d61b5238a20"
  min: 84
  says: "transactions it has sent"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  fn: "owner()(address)"
  is: "0xffda4f634120e0f9e56228db99475d61b5238a20"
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
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "every route's verifier set and the fewest keys each app needs"
  for: [what, notes]
- id: "home-peer"
  call: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  fn: "peers(uint32)(bytes32)"
  args: [30266]
  is: "0x000000000000000000000000dbf3d2a6acb69255e39d76ca1837850bfd88052b"
  says: "the contract on Merlin that this one sends RMNER to"
  for: [notes]
- id: "home-lock"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "the contract on Merlin locks 559,902.013712 RMNER and pays it out on a message from here; the Ethereum send to Merlin reverts"
  for: [notes]
- id: "route-owner"
  call: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  fn: "owner()(address)"
  is: "0xffda4f634120e0f9e56228db99475d61b5238a20"
  says: "this account sets which contract on each chain counts"
  for: [notes]
- id: "route-close"
  call: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000763a0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xffda4f634120e0f9e56228db99475d61b5238a20"
  is: "0x"
  says: "called by that account, it clears the route to Merlin"
  for: [notes]
- id: "route-close-other"
  call: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000763a0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "route-closed"
  source: "0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: "if (peer == bytes32(0)) revert NoPeer(_eid);"
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,740,000: the Solana route needs two keys, the delegate is one plain key, and the Merlin lockbox pays but the Ethereum send to Merlin reverts."
  claims: "943c3b862bcdba14832fffad2830457e27a70c678a5622340b45afe3480aba52"
related: []
---

## What happens

This LayerZero bridge mints RMNER on a message from Solana. Two forged verifier keys are enough, or one forged key of the delegate 0xffda4f63, a plain key, which can switch the verifiers first. Either way a quantum attacker mints RMNER at will.

## Evidence

- [Its code](https://etherscan.io/address/0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0xffda4f634120e0f9e56228db99475d61b5238a20) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt), test keys in the verifiers' place mint 559,901 RMNER, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains; the run uses Solana. The route from Solana needs two keys (589dedbd quorum 2); Merlin needs three (589dedbd quorum 2 and a59ba433 quorum 1). Who can change it: 0xffda4f63, a plain account that has sent 84 transactions, is both the owner and the delegate and sets the verifiers.

A shorter way in: one forged key of that account switches the verifiers first (switch).

Where forged RMNER could go: the contract on Merlin locks 559,902.013712 RMNER and pays it out on a message from here (home-lock), but the Ethereum send to Merlin reverts today (Executor_EidNotSupported(30266)), so the outbound send does not pass.

Guards: no pause, cap or rate limit on the bridge mint; the owner can clear the Merlin route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,641 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xffda4f634120e0f9e56228db99475d61b5238a20
- Sourcify for 0x4fd67c2d9e8c4fdd9c66954bafe124ca50fc1819: verified, name RMNEREthereum
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Solana needs two keys; Merlin three. The fewest is two (peer, verifiers, quorum-589dedbd); the delegate 0xffda4f63 needs one key (delegate, switch).
- Not run: a pause by the team.
- Where forged RMNER could go: the contract on Merlin locks 559,902.013712 RMNER and pays it out when RMNER is sent home (home-lock), but the Ethereum send to Merlin reverts with Executor_EidNotSupported(30266), so the outbound send does not pass.
- Closing the route: 0xffda4f63 can clear it in one call (route-owner, route-close).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected: two forged verifier keys on the route from Solana, or one forged key of the delegate 0xffda4f63, which can switch the verifiers first; reads the Merlin lockbox and its route: the Ethereum send to Merlin reverts today, so the outbound send does not pass (#7194, #7302, #7528).
