---
id: play-7404ac09-dvn-mint
format: 2
title: "Forged bridge messages mint PLAY without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  name: "PLAY"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7404ac09adf614603d9c16a7ce85a1101f3514ba#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5e0fdc32c24a7f2b49ed81abefcc5484775fa4e7"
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
  source: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  fn: "symbol()(string)"
  is: "PLAY"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  fn: "totalSupply()(uint256)"
  is: 296079914679122000000000000
  says: "the supply here is 296,079,914 PLAY"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000007404ac09adf614603d9c16a7ce85a1101f3514ba"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7404ac09adf614603d9c16a7ce85a1101f3514ba", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007404ac09adf614603d9c16a7ce85a1101f3514ba00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with four required verifiers, no optional one"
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
  args: ["0x7404ac09adf614603d9c16a7ce85a1101f3514ba"]
  is: "0x4c6348bf16fea56f3de86553c0653b817bca799a"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007404ac09adf614603d9c16a7ce85a1101f3514ba000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4c6348bf16fea56f3de86553c0653b817bca799a"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007404ac09adf614603d9c16a7ce85a1101f3514ba000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0x4c6348bf16fea56f3de86553c0653b817bca799a"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x4c6348bf16fea56f3de86553c0653b817bca799a"
  min: 26
  says: "transactions it has sent"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  fn: "owner()(address)"
  is: "0x5e0fdc32c24a7f2b49ed81abefcc5484775fa4e7"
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
- id: "owner-key"
  code: "0x5e0fdc32c24a7f2b49ed81abefcc5484775fa4e7"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0x5e0fdc32c24a7f2b49ed81abefcc5484775fa4e7"
  min: 18
  says: "transactions the owner has sent"
  for: [what, evidence-2, notes]
- id: "owner-setdelegate"
  call: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  data: "0xca5eb5e10000000000000000000000005e0fdc32c24a7f2b49ed81abefcc5484775fa4e7"
  from: "0x5e0fdc32c24a7f2b49ed81abefcc5484775fa4e7"
  is: "0x"
  says: "called by the owner, it names itself delegate, which sets the verifiers"
  for: [what, evidence-2, notes]
- id: "owner-setdelegate-other"
  call: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  data: "0xca5eb5e10000000000000000000000005e0fdc32c24a7f2b49ed81abefcc5484775fa4e7"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "every route's verifier set and the fewest keys each app needs"
  for: [what, notes]
- id: "route-owner"
  call: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  fn: "owner()(address)"
  is: "0x5e0fdc32c24a7f2b49ed81abefcc5484775fa4e7"
  says: "this account sets which contract on each chain counts"
  for: [notes]
- id: "route-close"
  call: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5e0fdc32c24a7f2b49ed81abefcc5484775fa4e7"
  is: "0x"
  says: "called by that account, it clears the route to Base"
  for: [notes]
- id: "route-close-other"
  call: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "route-closed"
  source: "0x7404ac09adf614603d9c16a7ce85a1101f3514ba"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppCore.sol"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,740,000: the Base route needs six keys, and the delegate and owner are plain one-key accounts that can set the verifiers first."
  claims: "45aa236f4f71186c0f0109fbdb4474f1035d82c857b6a36b1c151fc035e4cb1c"
related: []
---

## What happens

This LayerZero bridge mints PLAY on a message from Base. Six forged verifier keys are enough, or one forged key of the delegate 0x4c6348bf or its owner 0x5e0fdc32, plain keys, which can switch the verifiers first. Either way a quantum attacker mints PLAY at will.

## Evidence

- [Its code](https://etherscan.io/address/0x7404ac09adf614603d9c16a7ce85a1101f3514ba#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0x4c6348bf16fea56f3de86553c0653b817bca799a) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt), test keys in the verifiers' place mint 296,079,914 PLAY, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84.

A sender is set for one chain, Base. Four verifiers sign a message (38027580 quorum 2, 589dedbd quorum 2, a4fe5a5b quorum 1, a59ba433 quorum 1): six keys. Who can change it: 0x4c6348bf, a plain account that has sent 26 transactions, sets the verifiers; its owner 0x5e0fdc32, another plain account that has sent 18 transactions, sets the senders and the delegate.

A shorter way in: one forged key of the delegate switches the verifiers at once, and one forged key of the owner makes itself delegate first (switch, owner-setdelegate).

Guards: no pause, cap or rate limit on the bridge mint; the owner can clear the route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,472 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x5e0fdc32c24a7f2b49ed81abefcc5484775fa4e7
- Sourcify for 0x7404ac09adf614603d9c16a7ce85a1101f3514ba: verified, name PLAY
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- Closing the route: 0x5e0fdc32 can clear it in one call (route-owner, route-close).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected: six forged verifier keys, or one forged key of the delegate 0x4c6348bf or its owner 0x5e0fdc32, plain keys, which can switch the verifiers first (#7194, #7528).
