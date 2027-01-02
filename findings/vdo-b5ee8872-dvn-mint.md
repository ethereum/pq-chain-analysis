---
id: vdo-b5ee8872-dvn-mint
format: 2
title: "Forged bridge messages mint VDO without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb5ee887259f792e613edbd20dde8970c10fefda1"
  name: "VDO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb5ee887259f792e613edbd20dde8970c10fefda1#code
  proxy_of: "0x55aec841272274b4244867efb3a56061e8db1adf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x29e07c3107f4bced1b57dc68bb19d67d109c96f6"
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
  source: "0x55aec841272274b4244867efb3a56061e8db1adf"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xb5ee887259f792e613edbd20dde8970c10fefda1"
  fn: "symbol()(string)"
  is: "VDO"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xb5ee887259f792e613edbd20dde8970c10fefda1"
  fn: "totalSupply()(uint256)"
  is: 2581604380903000000000000
  says: "the supply here is 2,581,604 VDO"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xb5ee887259f792e613edbd20dde8970c10fefda1"
  fn: "peers(uint32)(bytes32)"
  args: [30367]
  is: "0x000000000000000000000000b5ee887259f792e613edbd20dde8970c10fefda1"
  says: "a sender is set for HyperEVM, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xb5ee887259f792e613edbd20dde8970c10fefda1", 30367]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from HyperEVM counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000b5ee887259f792e613edbd20dde8970c10fefda1000000000000000000000000000000000000000000000000000000000000769f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from HyperEVM counts with two required verifiers, no optional one"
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
  args: ["0xb5ee887259f792e613edbd20dde8970c10fefda1"]
  is: "0x1b5236777977ea23e85d87bdccf0ecf7eb38b395"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b5ee887259f792e613edbd20dde8970c10fefda1000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1b5236777977ea23e85d87bdccf0ecf7eb38b395"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b5ee887259f792e613edbd20dde8970c10fefda1000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0x1b5236777977ea23e85d87bdccf0ecf7eb38b395"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x1b5236777977ea23e85d87bdccf0ecf7eb38b395"
  min: 25
  says: "transactions it has sent"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xb5ee887259f792e613edbd20dde8970c10fefda1"
  fn: "owner()(address)"
  is: "0x2574ac3027edf0a16660af176f1e92e8762ce7eb"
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
- id: "owner-threshold"
  call: "0x2574ac3027edf0a16660af176f1e92e8762ce7eb"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 6 owners"
  for: [notes]
- id: "owner-owners"
  call: "0x2574ac3027edf0a16660af176f1e92e8762ce7eb"
  fn: "getOwners()(address[])"
  is: ["0x00029d35cb7ae09d38037355a046791d7b5e1645", "0xb9ef41ca4647127e32c1e1d8fc0aa3341510e0e3", "0x6431d15685eb28e0ffa9675f92cb39d6b8302b8e", "0xbe024281392e51d39b9939436c23d03380712b37", "0x00000358a0a224d3d0d89f0c7a408a261fc61ab2", "0xfdd9e40260418fdb5872a9eeacbedbddbea97a64"]
  says: "the Safe's six owners"
  for: [notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "every route's verifier set and the fewest keys each app needs"
  for: [what, notes]
- id: "route-owner"
  call: "0xb5ee887259f792e613edbd20dde8970c10fefda1"
  fn: "owner()(address)"
  is: "0x2574ac3027edf0a16660af176f1e92e8762ce7eb"
  says: "this account sets which contract on each chain counts"
  for: [notes]
- id: "route-close"
  call: "0xb5ee887259f792e613edbd20dde8970c10fefda1"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2574ac3027edf0a16660af176f1e92e8762ce7eb"
  is: "0x"
  says: "called by that account, it clears the route to HyperEVM"
  for: [notes]
- id: "route-close-other"
  call: "0xb5ee887259f792e613edbd20dde8970c10fefda1"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "route-closed"
  source: "0x55aec841272274b4244867efb3a56061e8db1adf"
  file: "@layerzerolabs/oapp-evm-upgradeable/contracts/oapp/OAppCoreUpgradeable.sol"
  line: 90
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,740,000: the HyperEVM route needs three keys, and the delegate is one plain key that can switch the verifiers."
  claims: "b3de6633a236534f8255add5abcfbf8ad8dcf48de33e2bb77599abb09b62ca7f"
related: []
---

## What happens

This LayerZero bridge mints VDO on a message from HyperEVM. Three forged verifier keys are enough, or one forged key of the delegate 0x1b523677, a plain key, which can switch the verifiers first. Either way a quantum attacker mints VDO at will.

## Evidence

- [Its code](https://etherscan.io/address/0x55aec841272274b4244867efb3a56061e8db1adf#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0x1b5236777977ea23e85d87bdccf0ecf7eb38b395) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from HyperEVM through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt), test keys in the verifiers' place mint 2,581,604 VDO, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

A sender is set for one chain, HyperEVM. Two verifiers sign a message (589dedbd quorum 2, a59ba433 quorum 1): three keys. Who can change it: 0x1b523677, a plain account that has sent 25 transactions, sets the verifiers; its owner 0x2574ac30, a Safe that needs 3 of 6 owners, sets the senders and the delegate.

A shorter way in: one forged key of the delegate switches the verifiers first (switch).

Guards: no pause, cap or rate limit on the bridge mint; the owner can clear the route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x55aec841272274b4244867efb3a56061e8db1adf
- EIP-1967 admin slot at block 26,740,000: 0x29e07c3107f4bced1b57dc68bb19d67d109c96f6
- Sourcify for 0xb5ee887259f792e613edbd20dde8970c10fefda1: verified, name TransparentUpgradeableProxy
- Sourcify for 0x55aec841272274b4244867efb3a56061e8db1adf: verified, name VDO
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: HyperEVM needs three keys (peer, verifiers, quorum-589dedbd, quorum-a59ba433); the delegate 0x1b523677 needs one key (delegate, switch).
- Not run: a pause by the team.
- Closing the route: 0x2574ac30 can clear it in one call (route-owner, route-close).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected: three forged verifier keys on the route from HyperEVM, or one forged key of the delegate 0x1b523677, which can switch the verifiers first (#7194, #7528).
