---
id: flare-34a4fe53-dvn-mint
format: 2
title: "Forged bridge messages mint FLARE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x34a4fe5397bf2768189ede14fe4adad374b993b8"
  name: "Flare"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x34a4fe5397bf2768189ede14fe4adad374b993b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x95e67464cdab64abc8628d6ecd8946e53ab360a0"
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
  source: "0x34a4fe5397bf2768189ede14fe4adad374b993b8"
  file: "lib/devtools/packages/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x34a4fe5397bf2768189ede14fe4adad374b993b8"
  fn: "symbol()(string)"
  is: "FLARE"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x34a4fe5397bf2768189ede14fe4adad374b993b8"
  fn: "totalSupply()(uint256)"
  is: 717489228024908236464472873962
  says: "the supply here is 717,489,228,024 FLARE"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x34a4fe5397bf2768189ede14fe4adad374b993b8"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000a061f47b9a86e77359d13bf68a74fcec537fc303"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x34a4fe5397bf2768189ede14fe4adad374b993b8", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000034a4fe5397bf2768189ede14fe4adad374b993b800000000000000000000000000000000000000000000000000000000000075e8"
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
  args: ["0x34a4fe5397bf2768189ede14fe4adad374b993b8"]
  is: "0x95e67464cdab64abc8628d6ecd8946e53ab360a0"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000034a4fe5397bf2768189ede14fe4adad374b993b8000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x95e67464cdab64abc8628d6ecd8946e53ab360a0"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000034a4fe5397bf2768189ede14fe4adad374b993b8000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x95e67464cdab64abc8628d6ecd8946e53ab360a0"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x95e67464cdab64abc8628d6ecd8946e53ab360a0"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "it is a Safe that needs 1 of its 5 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x34a4fe5397bf2768189ede14fe4adad374b993b8"
  fn: "owner()(address)"
  is: "0x95e67464cdab64abc8628d6ecd8946e53ab360a0"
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
- id: "delegate-owners"
  call: "0x95e67464cdab64abc8628d6ecd8946e53ab360a0"
  fn: "getOwners()(address[])"
  is: ["0x84150a2c563fe5b580b8c93a26a4111ba98e30b9", "0x2389dabbe2b92ed4e46b9d52a9a1ddbe691d062a", "0xc72c0ca472b0f9cba977a8cfe7ddced82a5b860e", "0x4b6c91c4cfef82ae48d57ca38fcbe7f1e70250dc", "0x9583cc1b444787a466d6b8bf16e1b46923e5cd96"]
  says: "the five owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0x84150a2c563fe5b580b8c93a26a4111ba98e30b9"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x2389dabbe2b92ed4e46b9d52a9a1ddbe691d062a"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0xc72c0ca472b0f9cba977a8cfe7ddced82a5b860e"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0x4b6c91c4cfef82ae48d57ca38fcbe7f1e70250dc"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0x9583cc1b444787a466d6b8bf16e1b46923e5cd96"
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
  note: "tools/verify_card.py, another model, from --prepare: One route (Base): four verifiers, six keys. The delegate is a Safe where one of five plain owners is enough; the run sends the call as the Safe and the card says its signature is not forged there."
  claims: "01fee7ed3a2d1acf4becf98efa28ad4f73903c9da0c36a8713759b9247700a2b"
related: []
---

## What happens

This LayerZero bridge mints FLARE when a message from Base says so. Six forged verifier keys are enough, or one key of the Safe that can switch the verifiers first. Either way a quantum attacker mints FLARE at will.

## Evidence

- [Its code](https://etherscan.io/address/0x34a4fe5397bf2768189ede14fe4adad374b993b8#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0x95e67464cdab64abc8628d6ecd8946e53ab360a0) that needs one owner may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once four have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt), a call from that Safe names another verifier, which mints 10,000 FLARE. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs: Base: four verifiers, six keys. Who can change it: 0x95e67464, a Safe that needs 1 of 5 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,016 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x95e67464cdab64abc8628d6ecd8946e53ab360a0
- Sourcify for 0x34a4fe5397bf2768189ede14fe4adad374b993b8: verified, name Flare
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: Base (run) and the switch (run-switch: the call is sent as the Safe, its signatures are not forged there). Not run: a pause by the team.
- Where forged FLARE can go: no contract on the other chains was found to lock any, so a forger gets new tokens only.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7496).
