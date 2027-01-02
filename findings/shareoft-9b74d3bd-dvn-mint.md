---
id: shareoft-9b74d3bd-dvn-mint
format: 2
title: "Forged bridge messages mint limUSD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x9b74d3bd96f54de689cffdeb27ee34f68dff086d"
  name: "ShareOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9b74d3bd96f54de689cffdeb27ee34f68dff086d#code
  proxy_of: "0x0631ab29fe888205e3f7322983ba569e064fd23f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf32e7353dba967c426a6f54f9a3bac7dbd26eee4"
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
  source: "0x0631ab29fe888205e3f7322983ba569e064fd23f"
  file: "lib/devtools/packages/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x9b74d3bd96f54de689cffdeb27ee34f68dff086d"
  fn: "symbol()(string)"
  is: "limUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x9b74d3bd96f54de689cffdeb27ee34f68dff086d"
  fn: "totalSupply()(uint256)"
  is: 1362450817000000000000
  says: "the supply here is 1,362 limUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x9b74d3bd96f54de689cffdeb27ee34f68dff086d"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000009b74d3bd96f54de689cffdeb27ee34f68dff086d"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x9b74d3bd96f54de689cffdeb27ee34f68dff086d", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000009b74d3bd96f54de689cffdeb27ee34f68dff086d000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  says: "a message from Arbitrum counts with three required verifiers, and one of 2 optional"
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
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x9b74d3bd96f54de689cffdeb27ee34f68dff086d"]
  is: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000009b74d3bd96f54de689cffdeb27ee34f68dff086d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  from: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000009b74d3bd96f54de689cffdeb27ee34f68dff086d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-delay"
  call: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "it is a timelock: a change it makes waits at least two days"
  for: [notes]
- id: "owner"
  call: "0x9b74d3bd96f54de689cffdeb27ee34f68dff086d"
  fn: "owner()(address)"
  is: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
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
- id: "proposer-1"
  call: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xe4cf02d7657e4f3d124b24c7e574bdc99ebd4571"]
  is: true
  says: "0xe4cf02d7 may order changes through the timelock"
  for: [notes]
- id: "proposer-1-need"
  call: "0xe4cf02d7657e4f3d124b24c7e574bdc99ebd4571"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs two of its three owners"
  for: [notes]
- id: "proposer-1-owners"
  call: "0xe4cf02d7657e4f3d124b24c7e574bdc99ebd4571"
  fn: "getOwners()(address[])"
  is: ["0xcb7dee93b092f6b4a081a6f626670830dd17d2c5", "0x96255781592e1f7cd53cfe61654c2e4391a11eba", "0x3afd7a1a77bf9369654677de99388bd7620c8321"]
  says: "the owners of that Safe"
  for: [notes]
- id: "proposer-1-owner-1"
  code: "0xcb7dee93b092f6b4a081a6f626670830dd17d2c5"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "proposer-1-owner-2"
  code: "0x96255781592e1f7cd53cfe61654c2e4391a11eba"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "proposer-1-owner-3"
  code: "0x3afd7a1a77bf9369654677de99388bd7620c8321"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "proposer-2"
  call: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xcb7dee93b092f6b4a081a6f626670830dd17d2c5"]
  is: true
  says: "0xcb7dee93 may order changes through the timelock"
  for: [notes]
- id: "proposer-2-key"
  code: "0xcb7dee93b092f6b4a081a6f626670830dd17d2c5"
  is: empty
  says: "it is a plain ECDSA key"
  for: [notes]
- id: "executor-1"
  call: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xe4cf02d7657e4f3d124b24c7e574bdc99ebd4571"]
  is: true
  says: "the Safe 0xe4cf02d7 may execute an order once its wait is over"
  for: [notes]
- id: "executor-2"
  call: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xcb7dee93b092f6b4a081a6f626670830dd17d2c5"]
  is: false
  says: "the plain key may not"
  for: [notes]
- id: "executor-open"
  call: "0xa74a3589072a3031bf1bfe0d14619a72328f0aef"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: false
  says: "nor may anyone else: execution is not open"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0d19c22cfabd35ff675bb13fdc56f8d733adbfb/minter-homes-2/README.md"
  says: "the contract on Hyperliquid locks 318,037 limUSD and pays all of it out on a genuine message from here"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: limUSD: four verifiers, five keys; a two-day timelock can switch them, and one plain key can order it; Hyperliquid pays out its 318,037 limUSD"
  claims: "720758946e5469bbf77fe180a4045e395b9a5f625e9cd8b52ec40fe96f14e627"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all re-runnable checks hold; the timelock's role grants, read apart, show the 2-of-3 Safe as its one executor, so the plain key can order the switch but not make it"
  claims: "ed4192cb837edca0cf90d3b9a54956db9dba6ac4608ab3e22c0e666d6291dfb9"
- who: "skylenet:T-01a2d40e-d7d3-76cd-b131-a11c5328fac9, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks hold at block 26,740,000: four ECDSA verifiers (five keys) mint limUSD; the timelock's only executor is the 2-of-3 Safe, so the switch needs its two keys"
  claims: "ed4192cb837edca0cf90d3b9a54956db9dba6ac4608ab3e22c0e666d6291dfb9"
related: []
---

## What happens

This contract is the LayerZero bridge of limUSD: it mints limUSD when a message from Arbitrum says so. It counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers five keys mints limUSD at will. Sent home to Hyperliquid, they release the 318,037 limUSD locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x0631ab29fe888205e3f7322983ba569e064fd23f#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 1,362 limUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Peers are set for 2 chains; the run uses Arbitrum. Who can change it: 0xa74a3589, a timelock whose changes wait at least two days, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 784 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x0631ab29fe888205e3f7322983ba569e064fd23f
- EIP-1967 admin slot at block 26,740,000: 0xf32e7353dba967c426a6f54f9a3bac7dbd26eee4
- Etherscan for 0x9b74d3bd96f54de689cffdeb27ee34f68dff086d: verified, name TransparentUpgradeableProxy
- Sourcify for 0x0631ab29fe888205e3f7322983ba569e064fd23f: verified, name ShareOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The token's own code adds nothing to the library's mint: no cap and no limit.
- Through the timelock: one plain key, 0xcb7dee93, can order other verifiers (proposer-2), and so can a Safe of two in three, 0xe4cf02d7 (proposer-1). Only that Safe can execute the order, after two days (executor-1); the key and anyone else cannot (executor-2, executor-open). So the switch still needs the Safe's two keys.
- Where forged limUSD can go: its home contract on Hyperliquid locks 318,037 limUSD and pays out to whoever sends limUSD home. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027). So a forger takes the originals too, not only new tokens.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
- 2027-01-02: the timelock's executor added: only the Safe executes, so the plain key can order the switch but not make it (skylenet's reading on #7392).
