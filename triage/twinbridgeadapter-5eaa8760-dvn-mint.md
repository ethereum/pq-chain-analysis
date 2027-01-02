---
id: twinbridgeadapter-5eaa8760-dvn-mint
format: 2
title: "Forged bridge messages mint ARGt without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"
  name: "TwinBridgeAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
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
  source: "0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"
  file: "src/contracts/TwinBridgeAdapter.sol"
  line: 121
  has: "TWIN_TOKEN.mint(_to, _amountLd);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"
  fn: "token()(address)"
  is: "0x59863989d080b22476db95656d0c3cc18be92214"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x59863989d080b22476db95656d0c3cc18be92214"
  fn: "symbol()(string)"
  is: "ARGt"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x59863989d080b22476db95656d0c3cc18be92214"
  fn: "totalSupply()(uint256)"
  is: 3790920000000000000000
  says: "the supply here is 3,790 ARGt"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x0000000000000000000000004821fbf47b261f0d52ba0f941cf67b8648f82691"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005eaa8760c3290eb78a2be5e33b6696be42e47dd9000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-c9ca319f"
  call: "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8"
  fn: "quorum()(uint64)"
  is: 3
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
  args: ["0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"]
  is: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005eaa8760c3290eb78a2be5e33b6696be42e47dd9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005eaa8760c3290eb78a2be5e33b6696be42e47dd9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 5 owners"
  for: [notes]
- id: "owner"
  call: "0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"
  fn: "owner()(address)"
  is: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of ARGt: it mints ARGt when a message from Avalanche says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers seven keys mints ARGt at will.

## Evidence

- [Its code](https://etherscan.io/address/0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 3,790 ARGt, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at TwinBridgeAdapter.sol line 121.

Peers are set for 4 chains; the run uses Avalanche. Who can change it: 0x1c1f3cd3, a Safe that needs 2 of 5 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,073 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64
- Sourcify for 0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9: verified, name TwinBridgeAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
