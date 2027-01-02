---
id: twinbridgeadapter-5eaa8760-dvn-mint
format: 2
title: "Forged bridge messages mint ARGt without backing"
status: confirmed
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
- id: "peer-polygon"
  call: "0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x000000000000000000000000d70ad085684b2a9f4b5d54d7bdb2eca37a273216"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [notes]
- id: "library-polygon"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [notes]
- id: "verifiers-polygon"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005eaa8760c3290eb78a2be5e33b6696be42e47dd9000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with 3 required verifiers, no optional one"
  for: [notes]
- id: "peer-arbitrum"
  call: "0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000004821fbf47b261f0d52ba0f941cf67b8648f82691"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [notes]
- id: "library-arbitrum"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [notes]
- id: "verifiers-arbitrum"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005eaa8760c3290eb78a2be5e33b6696be42e47dd9000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with 3 required verifiers, no optional one"
  for: [notes]
- id: "peer-base"
  call: "0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000e80af1d12426db4394b147e04f179a38e7c5dfe7"
  says: "a sender is set for Base, so its messages are accepted"
  for: [notes]
- id: "library-base"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [notes]
- id: "verifiers-base"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005eaa8760c3290eb78a2be5e33b6696be42e47dd900000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with 3 required verifiers, no optional one"
  for: [notes]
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
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005eaa8760c3290eb78a2be5e33b6696be42e47dd9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005eaa8760c3290eb78a2be5e33b6696be42e47dd9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-code"
  code: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, notes]
- id: "delegate-threshold"
  call: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 5 owners"
  for: [what, evidence-2, notes]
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
- id: "delegate-owners"
  call: "0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64"
  fn: "getOwners()(address[])"
  is: ["0x0312b2e199eac7308ffc81aba5ed94fe340fbc32", "0x976d1296d2779f160134e1a4d4ed9cadff6c7340", "0xed035cce3315f65a0c08fdb67b9f8ea9a326c3f5", "0x7b17479e5a570930ec67b42c9d7601b3abb871b6", "0xae4d41df51d47c359177fc25d06f55c5cd7b94ae"]
  says: "the owners of that Safe"
  for: [what, evidence-2, notes]
- id: "delegate-owner-1"
  code: "0x0312b2e199eac7308ffc81aba5ed94fe340fbc32"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x976d1296d2779f160134e1a4d4ed9cadff6c7340"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0xed035cce3315f65a0c08fdb67b9f8ea9a326c3f5"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0x7b17479e5a570930ec67b42c9d7601b3abb871b6"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0xae4d41df51d47c359177fc25d06f55c5cd7b94ae"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "mint-role"
  source: "0xd9eff713da2f9d3785b5187a2f4a5c4a1ef0718e"
  file: "src/TwinToken.sol"
  line: 103
  has: "function mint(address account, uint256 amount) public only2771Role(MINTER_BURNER_ROLE) {"
  says: "only the adapter's role can mint ARGt"
  for: [notes]
- id: "pause-rule"
  source: "0xd9eff713da2f9d3785b5187a2f4a5c4a1ef0718e"
  file: "src/TwinToken.sol"
  line: 130
  has: "require(!paused, \"NumToken: transfers paused\");"
  says: "the token's pause stops transfers, not minting"
  for: [notes]
- id: "paused"
  call: "0x59863989d080b22476db95656d0c3cc18be92214"
  fn: "paused()(bool)"
  is: false
  says: "the token is not paused at the block"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Avalanche, Arbitrum, Polygon and Base the other end mints and burns and holds none; nothing is locked"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-df43-7447-9ae5-19ef0bb62391, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four routes need seven verifier keys (three verifiers), or two keys of the delegate Safe 0x1c1f3cd3, which can switch the verifiers first; the mint needs the adapter's role."
  claims: "0283ea5ca1fecbf702062d2549ca0d6fd7c97706090d4a07d3ed227418dfff59"
related: []
---

## What happens

This contract is the LayerZero bridge of ARGt: it mints ARGt when a message from Avalanche says so. Seven forged verifier keys on the route from Avalanche are enough, or two keys of the delegate Safe 0x1c1f3cd3, which can switch the verifiers first. Either way a quantum attacker mints ARGt at will.

## Evidence

- [Its code](https://etherscan.io/address/0x5eaa8760c3290eb78a2be5e33b6696be42e47dd9#code) mints whatever amount a delivered message states.
- [Two keys of the Safe](https://etherscan.io/address/0x1c1f3cd3bcbcaaf16e9566c686cfd975e49bbd64) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 3,790 ARGt, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at TwinBridgeAdapter.sol line 121.

Peers are set for 4 chains; the run uses Avalanche. Who can change it: 0x1c1f3cd3, a Safe that needs 2 of 5 owners, sets the verifiers; its five owners are plain keys (delegate-owners, delegate-owner-1 to 5).

A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the seven keys the verifiers need.

The adapter's own `_credit` (TwinBridgeAdapter.sol line 121) has the ARGt token mint. The token's `mint` needs the adapter's role (mint-role); its pause stops transfers, not minting (pause-rule), and it is not paused at the block (paused). No cap or rate limit.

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
- Routes read at block 26,740,000: Avalanche, Polygon, Arbitrum and Base each need three verifiers (seven keys).
- Fewest keys: seven, through Avalanche (verifiers, quorum-589dedbd, quorum-c9ca319f, quorum-d56e4eab); the delegate Safe 0x1c1f3cd3 needs two keys, fewer than that (delegate, switch).
- Guards: no cap or rate limit on the bridge mint; the token's pause stops transfers, not minting (pause-rule, paused).
- Where forged ARGt can go: nowhere found that pays out something else. Avalanche, Arbitrum, Polygon and Base mint and burn and hold none (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the Safe's owners, the mint guards and where forged ARGt can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
