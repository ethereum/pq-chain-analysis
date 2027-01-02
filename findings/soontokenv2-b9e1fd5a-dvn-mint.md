---
id: soontokenv2-b9e1fd5a-dvn-mint
format: 2
title: "Forged bridge messages mint SOON without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  name: "SoonTokenV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721#code
  proxy_of: "0x1d88386607df98af488bbae3fb809052eda09024"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd60feb76e45700cdefd5a0666564dbe8ef70073f"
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
  source: "0x1d88386607df98af488bbae3fb809052eda09024"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  fn: "symbol()(string)"
  is: "SOON"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  fn: "totalSupply()(uint256)"
  is: 233283224000000000000
  says: "the supply here is 233 SOON"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000b9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000b9e1fd5a02d3a33b25a14d661414e6ed6954a7210000000000000000000000000000000000000000000000000000000000007596"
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
  args: ["0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"]
  is: "0x92da5e9bac76ee52c43e97b243cea58db77bf247"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b9e1fd5a02d3a33b25a14d661414e6ed6954a721000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x92da5e9bac76ee52c43e97b243cea58db77bf247"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b9e1fd5a02d3a33b25a14d661414e6ed6954a721000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-code"
  code: "0x92da5e9bac76ee52c43e97b243cea58db77bf247"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, notes]
- id: "delegate-threshold"
  call: "0x92da5e9bac76ee52c43e97b243cea58db77bf247"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  fn: "owner()(address)"
  is: "0x92da5e9bac76ee52c43e97b243cea58db77bf247"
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
- id: "delegate-owners"
  call: "0x92da5e9bac76ee52c43e97b243cea58db77bf247"
  fn: "getOwners()(address[])"
  is: ["0x6437a4b69e0cf59f21d2cdb59ffab9dc115a0643", "0x7b12dc6d2b7f13d1283e9cce9ec818c09cb02432", "0xd1bc675f91c9e54c8ea5adc7b22cae4c6ad39bb8", "0x7bddbdff30073c57c0e749d1336a0d844a7ff23a", "0xd4ab60596cca1c23399c4e34fce79e213b740265"]
  says: "the Safe's five owners"
  for: [what, evidence-2, notes]
- id: "delegate-owner-1"
  code: "0x6437a4b69e0cf59f21d2cdb59ffab9dc115a0643"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-owner-2"
  code: "0x7b12dc6d2b7f13d1283e9cce9ec818c09cb02432"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-owner-3"
  code: "0xd1bc675f91c9e54c8ea5adc7b22cae4c6ad39bb8"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-owner-4"
  code: "0x7bddbdff30073c57c0e749d1336a0d844a7ff23a"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-owner-5"
  code: "0xd4ab60596cca1c23399c4e34fce79e213b740265"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, evidence-2, notes]
- id: "peer-hyperevm"
  call: "0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  fn: "peers(uint32)(bytes32)"
  args: [30367]
  is: "0x000000000000000000000000f6f58c4a961759e4127523224bb0ec0f55460ac8"
  says: "a sender is set for HyperEVM, so its messages are accepted"
  for: [what, notes]
- id: "library-hyperevm"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721", 30367]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from HyperEVM counts"
  for: [evidence-2, notes]
- id: "verifiers-hyperevm"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000b9e1fd5a02d3a33b25a14d661414e6ed6954a721000000000000000000000000000000000000000000000000000000000000769f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from HyperEVM counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "every route's verifier set and the fewest keys each app needs"
  for: [what, notes]
- id: "route-owner"
  call: "0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  fn: "owner()(address)"
  is: "0x92da5e9bac76ee52c43e97b243cea58db77bf247"
  says: "this account sets which contract on each chain counts"
  for: [notes]
- id: "route-close"
  call: "0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x92da5e9bac76ee52c43e97b243cea58db77bf247"
  is: "0x"
  says: "called by that account, it clears the route to HyperEVM"
  for: [notes]
- id: "route-close-other"
  call: "0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "route-closed"
  source: "0x1d88386607df98af488bbae3fb809052eda09024"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,740,000: the HyperEVM route needs three keys, and the 3-of-5 Safe with plain-key owners can switch the verifiers with the same three."
  claims: "127ed317104078466ff6cd804084ed679d2c20b454e7d8453832680f2a50ef71"
related: ["soontokenv2-b9e1fd5a-signed-shortcut-lost"]
---

## What happens

This LayerZero bridge mints SOON on a message from another chain. Three forged verifier keys on the route from HyperEVM are enough, or three keys of the Safe that can switch the verifiers first. Either way a quantum attacker mints SOON at will.

## Evidence

- [Its code](https://etherscan.io/address/0x1d88386607df98af488bbae3fb809052eda09024#code) mints whatever amount a delivered message states.
- [Three keys](https://etherscan.io/address/0x92da5e9bac76ee52c43e97b243cea58db77bf247) of the Safe may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from HyperEVM through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt) on the BNB Chain route, test keys in the verifiers' place mint 233 SOON, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Peers are set for 4 chains; the run uses BNB Chain. The route from HyperEVM needs three keys (589dedbd quorum 2 and 06559ee3 quorum 1); BNB Chain, Base and Solana need four (589dedbd quorum 2 and d56e4eab quorum 2). Who can change it: 0x92da5e9b, a Safe that needs 3 of 5 owners, is both the owner and the delegate and sets the verifiers; its owners are plain keys (delegate-owners).

A shorter way in: three keys of the Safe switch the verifiers first, as many as the HyperEVM route needs (switch).

Guards: no pause or cap on the bridge mint; the owner can blacklist an address and set an inflationary minter (SoonTokenV2.sol lines 61-151), neither of which stops a forged mint to a fresh address; the owner can clear a route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x1d88386607df98af488bbae3fb809052eda09024
- EIP-1967 admin slot at block 26,740,000: 0xd60feb76e45700cdefd5a0666564dbe8ef70073f
- Sourcify for 0xb9e1fd5a02d3a33b25a14d661414e6ed6954a721: verified, name TransparentUpgradeableProxy
- Sourcify for 0x1d88386607df98af488bbae3fb809052eda09024: verified, name SoonTokenV2
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: HyperEVM needs three keys; BNB Chain, Base and Solana four. The fewest is three (peer-hyperevm, verifiers-hyperevm, quorum-589dedbd, quorum-06559ee3); the Safe 0x92da5e9b needs three keys of its five owners (delegate-owners, delegate-threshold, switch).
- Not run: a pause by the team.
- Closing the route: 0x92da5e9b can clear it in one call (route-owner, route-close).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected: three forged verifier keys on the route from HyperEVM, the fewest of its routes, or three keys of the Safe that can switch the verifiers first (#7194, #7528).
