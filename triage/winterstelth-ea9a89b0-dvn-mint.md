---
id: winterstelth-ea9a89b0-dvn-mint
format: 2
title: "Forged bridge messages mint WS without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  name: "WinterStelth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156#code
  proxy_of: "0x18cf2876ef6d0d8658fba0fe059febc0717be254"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x02a64a57eb78523fa26aa1552906e02338de0a35"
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
  source: "0x18cf2876ef6d0d8658fba0fe059febc0717be254"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "symbol()(string)"
  is: "WS"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "totalSupply()(uint256)"
  is: 1782874550
  says: "the figure totalSupply() reports is 1,782 WS; the vault overrides it"
  for: [evidence-3, notes]
- id: "actual-supply"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "actualTotalSupply()(uint256)"
  is: 70315127
  says: "the tokens that exist on Ethereum add up to 70 WS"
  for: [evidence-3, notes]
- id: "supply-override"
  source: "0x18cf2876ef6d0d8658fba0fe059febc0717be254"
  file: "WinterStelth.sol"
  lines: [90, 92]
  has: "return $.SHARE.balanceOf(address(this));"
  says: "totalSupply() returns another token's balance, not the tokens minted here"
  for: [notes]
- id: "peer"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000ea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ea9a89b0ca8a321ec04ccbcca4f680461b5bd156000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with two required verifiers, no optional one"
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
  args: ["0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"]
  is: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ea9a89b0ca8a321ec04ccbcca4f680461b5bd156000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ea9a89b0ca8a321ec04ccbcca4f680461b5bd156000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: "delegate-sent"
  nonce: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
  min: 54
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156"
  fn: "owner()(address)"
  is: "0xd73e844755b3d09db80a277adca00f9b4b2833e5"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of WS: it mints WS when a message from Avalanche says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers three keys mints WS at will.

## Evidence

- [Its code](https://etherscan.io/address/0x18cf2876ef6d0d8658fba0fe059febc0717be254#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 1,782 WS, the figure totalSupply() reports, where 70 existed. One verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Peers are set for 5 chains; the run uses Avalanche. Who can change it: 0xd73e8447, a plain account that has sent 54 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 793 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x18cf2876ef6d0d8658fba0fe059febc0717be254
- EIP-1967 admin slot at block 26,740,000: 0x02a64a57eb78523fa26aa1552906e02338de0a35
- Etherscan for 0xea9a89b0ca8a321ec04ccbcca4f680461b5bd156: verified, name TransparentUpgradeableProxy
- Sourcify for 0x18cf2876ef6d0d8658fba0fe059febc0717be254: verified, name WinterStelth
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted as many as totalSupply() reports; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- The run's "supply grew" line reads the overridden totalSupply(), so it shows 0; the stranger's balance rose by 1,782 WS, which actualTotalSupply() counts.
- Not read: how a holder turns WS into the vault's assets.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
