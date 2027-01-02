---
id: usda-8a60e489-dvn-mint
format: 2
title: "Forged bridge messages mint USDa without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8a60e489004ca22d775c5f2c657598278d17d9c2"
  name: "USDa"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a60e489004ca22d775c5f2c657598278d17d9c2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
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
  source: "0x8a60e489004ca22d775c5f2c657598278d17d9c2"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x8a60e489004ca22d775c5f2c657598278d17d9c2"
  fn: "symbol()(string)"
  is: "USDa"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x8a60e489004ca22d775c5f2c657598278d17d9c2"
  fn: "totalSupply()(uint256)"
  is: 86659812998320168967636895
  says: "the supply here is 86,659,812 USDa"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x8a60e489004ca22d775c5f2c657598278d17d9c2"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000ff12470a969dd362eb6595ffb44c82c959fe9acc"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x8a60e489004ca22d775c5f2c657598278d17d9c2", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008a60e489004ca22d775c5f2c657598278d17d9c2000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-8fafae7d"
  call: "0x8fafae7dd957044088b3d0f67359c327c6200d18"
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
  args: ["0x8a60e489004ca22d775c5f2c657598278d17d9c2"]
  is: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000008a60e489004ca22d775c5f2c657598278d17d9c2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000008a60e489004ca22d775c5f2c657598278d17d9c2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "it is a Safe that needs 5 of its 6 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x8a60e489004ca22d775c5f2c657598278d17d9c2"
  fn: "owner()(address)"
  is: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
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
  call: "0x8a60e489004ca22d775c5f2c657598278d17d9c2"
  fn: "peers(uint32)(bytes32)"
  args: [30290]
  is: "0x000000000000000000000000ff12470a969dd362eb6595ffb44c82c959fe9acc"
  says: "a sender is set for Taiko, so its messages are accepted too"
  for: [what, notes]
- id: "library-weak"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x8a60e489004ca22d775c5f2c657598278d17d9c2", 30290]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the same library decides whether a message from Taiko counts"
  for: [evidence-2, notes]
- id: "verifiers-weak"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008a60e489004ca22d775c5f2c657598278d17d9c20000000000000000000000000000000000000000000000000000000000007652"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Taiko counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "delegate-owners"
  call: "0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9"
  fn: "getOwners()(address[])"
  is: ["0xd955f0c167adbf7d553fc4d59a964a1b115cc093", "0x351806b55e93a8bcb47be3acaf71584dedeab324", "0x85af4b64a0d98fd9a0ef9b473dd50008f8624b8a", "0x2557ac54165134d7efd5ab94b750e9e04147beb1", "0x3b47b6a52e2c5bd4ca23ef7295af7c435e63fc92", "0xe9cd042b659ad5fbdd6627f08ada1ed0608259f6"]
  says: "the six owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0xd955f0c167adbf7d553fc4d59a964a1b115cc093"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x351806b55e93a8bcb47be3acaf71584dedeab324"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0x85af4b64a0d98fd9a0ef9b473dd50008f8624b8a"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0x2557ac54165134d7efd5ab94b750e9e04147beb1"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0x3b47b6a52e2c5bd4ca23ef7295af7c435e63fc92"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-6"
  code: "0xe9cd042b659ad5fbdd6627f08ada1ed0608259f6"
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
  says: "the run on a fork for Taiko: minted with three test keys, refused with one verifier missing"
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
  note: "tools/verify_card.py, another model, from --prepare: Nineteen routes read: five need three keys, the fewest. Taiko's run mints with three and is refused one short; the Safe (5 of 6) switches them. The card names the four chains whose side was not read."
  claims: "669eb9da0c68d0df43a3c741c9e5008d344d8f9193b2cd401fdfe2d678b034d5"
related: []
---

## What happens

This LayerZero bridge mints USDa when a message from another chain says so. Three forged verifier keys on the route from Taiko are enough, or five of the Safe that can switch the verifiers first. Either way a quantum attacker mints USDa at will.

## Evidence

- [Its code](https://etherscan.io/address/0x8a60e489004ca22d775c5f2c657598278d17d9c2#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9) that needs five owners may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Taiko through once two have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt), a call from that Safe names another verifier, which mints 10,000 USDa. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs: Avalanche, Kaia, zkSync, Base, BOB, Sei, chain 30331, Sonic, Rootstock, Plume, Katana and Botanix: three verifiers, five keys. Taiko, Zircuit, Morph, Movement and Berachain: two verifiers, three keys. BNB Chain and Mantle: three verifiers, two with three keys in all and one that relies on Axelar, whose keys were not counted. Who can change it: 0xdfb1b1c0, a Safe that needs 5 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 15,057 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xdfb1b1c0e0f697829af500d73364d863cb3c6ce9
- Sourcify for 0x8a60e489004ca22d775c5f2c657598278d17d9c2: verified, name USDa
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: Avalanche (run), Taiko (run-weak) and the switch (run-switch: the call is sent as the Safe, its signatures are not forged there). Not run: the other routes, and a pause by the team.
- Where forged USDa can go: the contracts on 15 of the 19 other chains lock none; those on Zircuit, Movement, Botanix and chain 30331 were not read. So a forger gets new tokens at least.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7496).
