---
id: vaulttoken-07c898e7-dvn-mint
format: 2
title: "Forged bridge messages mint zvUSDC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x07c898e77310870770f88d18a01009cb65a1c1a9"
  name: "VaultToken"
  project: zircuit
  label:
  code: verified
  code_url: https://etherscan.io/address/0x07c898e77310870770f88d18a01009cb65a1c1a9#code
  proxy_of: "0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc0a7c631f50abaaab9942839720803e16a24172d"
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
  source: "0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e"
  file: "contracts/common/layer-zero/OFTUpgradeable.sol"
  line: 116
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x07c898e77310870770f88d18a01009cb65a1c1a9"
  fn: "symbol()(string)"
  is: "zvUSDC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x07c898e77310870770f88d18a01009cb65a1c1a9"
  fn: "totalSupply()(uint256)"
  is: 736931874569000000000000
  says: "the supply here is 736,931 zvUSDC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x07c898e77310870770f88d18a01009cb65a1c1a9"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x00000000000000000000000003067bbd0d41e3fe4a0bb6ca67c99e7352da4cae"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x07c898e77310870770f88d18a01009cb65a1c1a9", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000007c898e77310870770f88d18a01009cb65a1c1a900000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001e7800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with 0 required verifiers, and two of 3 optional"
  for: [what, evidence-2, justification]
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
  args: ["0x07c898e77310870770f88d18a01009cb65a1c1a9"]
  is: "0xc0a7c631f50abaaab9942839720803e16a24172d"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000007c898e77310870770f88d18a01009cb65a1c1a9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001e7800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0xc0a7c631f50abaaab9942839720803e16a24172d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000007c898e77310870770f88d18a01009cb65a1c1a9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001e7800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-code"
  code: "0xc0a7c631f50abaaab9942839720803e16a24172d"
  is: "contract"
  says: "that account is a contract"
  for: [what, notes]
- id: "delegate-threshold"
  call: "0xc0a7c631f50abaaab9942839720803e16a24172d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [what, notes]
- id: "owner"
  call: "0x07c898e77310870770f88d18a01009cb65a1c1a9"
  fn: "owner()(address)"
  is: "0xc0a7c631f50abaaab9942839720803e16a24172d"
  says: "the owner, who sets the senders and the delegate"
  for: [what, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/MintersBelow28.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "project"
  call: "0x07c898e77310870770f88d18a01009cb65a1c1a9"
  fn: "name()(string)"
  is: "Zircuit Finance Vault Token: USDC"
  says: "the token names itself a Zircuit Finance vault token"
  for: [project]
- id: "delegate-owners"
  call: "0xc0a7c631f50abaaab9942839720803e16a24172d"
  fn: "getOwners()(address[])"
  is: ["0x0402dded94d0bea5dc5d5c51d8ff4705bb2149ef", "0x0080e79e5f53f7f0e9c186a849d6bd6f246c635f", "0x5de1f4c72148ff67fc3076b69ceb8251fc553c9f", "0x86c2917e56e32815c194f8bdd5edb9f25bcf4180", "0xd97e4fa145cecb3d642130a4ff0bae8a175e9c88"]
  says: "the five owners of that Safe"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5e2-622a-77ab-a89e-00083917df3d, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: the Base route needs two keys and the owner Safe three; the token names Zircuit; the source mints on delivery."
  claims: "34e717f97b4f0d5ebbc437b6f417671288ccb9b614941b1d186105083bc5cf98"
related: ["vaulttoken-07c898e7-rotate-signer-before-migrating"]
---

## What happens

This contract is the LayerZero bridge of zvUSDC: it mints zvUSDC when a message from Base says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers two keys mints zvUSDC at will.

## Evidence

- [Its code](https://etherscan.io/address/0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt), test keys in the verifiers' place mint 736,931 zvUSDC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 116.

A sender is set for one chain, Base; the route needs two keys (no required verifier and two of three optional verifiers with quorums 2, 1 and 1). Who can change it: 0xc0a7c631, a Safe that needs 3 of 5 owners, sets the verifiers; three keys of it are more than the two the route needs.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 965 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0xc0a7c631f50abaaab9942839720803e16a24172d
- the verified source of 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e can upgrade: _authorizeUpgrade in VaultToken does not always revert
- Sourcify for 0x07c898e77310870770f88d18a01009cb65a1c1a9: verified, name ERC1967Proxy
- Sourcify for 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e: verified, name VaultToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: two, on the Base route. The owner Safe needs three keys, so it is not a shorter way in.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader; the front names the fewest keys and who can switch the verifiers first (#7535).
