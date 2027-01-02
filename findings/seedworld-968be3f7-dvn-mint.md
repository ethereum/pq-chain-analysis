---
id: seedworld-968be3f7-dvn-mint
format: 2
title: "Forged bridge messages mint SWORLD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa"
  name: "Seedworld"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257"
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
  source: "0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa"
  fn: "symbol()(string)"
  is: "SWORLD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa"
  fn: "totalSupply()(uint256)"
  is: 848679447161858000000000000
  says: "the supply here is 848,679,447 SWORLD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000968be3f7bfef0f8edc3c1ad90232ebb0da0867aa"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000968be3f7bfef0f8edc3c1ad90232ebb0da0867aa0000000000000000000000000000000000000000000000000000000000007596"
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
  args: ["0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa"]
  is: "0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000968be3f7bfef0f8edc3c1ad90232ebb0da0867aa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000968be3f7bfef0f8edc3c1ad90232ebb0da0867aa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa"
  fn: "owner()(address)"
  is: "0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/MintersBelow22.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "peer-weak"
  call: "0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x10a96b8fad5d912ce6fddd7b9b2c1bebdf924819859b76cf309a289db359aa30"
  says: "a sender is set for Solana, so its messages are accepted too"
  for: [what, notes]
- id: "library-weak"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the same library decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers-weak"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000968be3f7bfef0f8edc3c1ad90232ebb0da0867aa00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "delegate-owners"
  call: "0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257"
  fn: "getOwners()(address[])"
  is: ["0xb44889a0da462090922f72d7faf69bceb3adb7c6", "0x13d01081ab66a062a7203e111131db468b8dcd75", "0x58ed38ed63f72dae99e59d4790789309727ddcbf", "0xa69cf5811d95b1fe862419731ae31dd45d40d494", "0x6908e903c73a820ac8259db4c16e038b5351174b"]
  says: "the five owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0xb44889a0da462090922f72d7faf69bceb3adb7c6"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x13d01081ab66a062a7203e111131db468b8dcd75"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0x58ed38ed63f72dae99e59d4790789309727ddcbf"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0xa69cf5811d95b1fe862419731ae31dd45d40d494"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0x6908e903c73a820ac8259db4c16e038b5351174b"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt"
  says: "the run on a fork: a call from that Safe names another verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/Min7496.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "run-weak"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt"
  says: "the run on a fork for Solana: minted with three test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five routes read: Solana needs three keys, the others six. Its run mints with three and is refused one verifier short; the Safe (3 of 5 plain keys) switches them in a second run."
  claims: "b0d70ff7ec672aec4268c4c7b889fbb3e3b46e395d2675e6cdb190b73ce1ec97"
related: []
---

## What happens

This LayerZero bridge mints SWORLD when a message from another chain says so. Three forged verifier keys on the route from Solana are enough, or three of the Safe that can switch the verifiers first. Either way a quantum attacker mints SWORLD at will.

## Evidence

- [Its code](https://etherscan.io/address/0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257) that needs three owners may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt), a call from that Safe names another verifier, which mints 10,000 SWORLD. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs: BNB Chain, Avalanche, Arbitrum and Base: four verifiers, six keys. Solana: two verifiers, three keys. Who can change it: 0x3c1765a0, a Safe that needs 3 of 5 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,491 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257
- Sourcify for 0x968be3f7bfef0f8edc3c1ad90232ebb0da0867aa: verified, name Seedworld
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: BNB Chain (run), Solana (run-weak) and the switch (run-switch: the call is sent as the Safe, its signatures are not forged there). Not run: the other routes, and a pause by the team.
- Where forged SWORLD can go: no contract on the other chains was found to lock any, so a forger gets new tokens only.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7496).
