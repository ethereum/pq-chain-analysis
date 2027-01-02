---
id: myoft-0a9e3dde-dvn-mint
format: 2
title: "Forged bridge messages mint MD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x0a9e3dde12e4519c9d89df69bd738490c9466bf4"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a9e3dde12e4519c9d89df69bd738490c9466bf4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfb1fd7048522299d64db0c88c59412e54ccd60c2"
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
  source: "0x0a9e3dde12e4519c9d89df69bd738490c9466bf4"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x0a9e3dde12e4519c9d89df69bd738490c9466bf4"
  fn: "symbol()(string)"
  is: "MD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x0a9e3dde12e4519c9d89df69bd738490c9466bf4"
  fn: "totalSupply()(uint256)"
  is: 12951764242680000000000000
  says: "the supply here is 12,951,764 MD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x0a9e3dde12e4519c9d89df69bd738490c9466bf4"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x106b8e3e89891b1eb0b54570331fac1cb95e4f73ecdad37314ab9bfa7718f81a"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0a9e3dde12e4519c9d89df69bd738490c9466bf4", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000a9e3dde12e4519c9d89df69bd738490c9466bf400000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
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
  args: ["0x0a9e3dde12e4519c9d89df69bd738490c9466bf4"]
  is: "0xfb1fd7048522299d64db0c88c59412e54ccd60c2"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000a9e3dde12e4519c9d89df69bd738490c9466bf4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xfb1fd7048522299d64db0c88c59412e54ccd60c2"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000a9e3dde12e4519c9d89df69bd738490c9466bf4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xfb1fd7048522299d64db0c88c59412e54ccd60c2"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xfb1fd7048522299d64db0c88c59412e54ccd60c2"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "it is a Safe that needs 1 of its 2 owners"
  for: [what, notes]
- id: "owner"
  call: "0x0a9e3dde12e4519c9d89df69bd738490c9466bf4"
  fn: "owner()(address)"
  is: "0xfb1fd7048522299d64db0c88c59412e54ccd60c2"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xfb1fd7048522299d64db0c88c59412e54ccd60c2"
  fn: "getOwners()(address[])"
  is: ["0xfc23ef5dc2ebdde9b9f138bc4c4c5e972b088163", "0x532be72b9a40583714174bedd23365e1d26f807a"]
  says: "the owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0xfc23ef5dc2ebdde9b9f138bc4c4c5e972b088163"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x532be72b9a40583714174bedd23365e1d26f807a"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home-peer"
  call: "0x0a9e3dde12e4519c9d89df69bd738490c9466bf4"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x106b8e3e89891b1eb0b54570331fac1cb95e4f73ecdad37314ab9bfa7718f81a"
  says: "the account on Solana that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8853f2d842c7bbb8f53feb86e68f061dbede18a2/minter-homes-3/README.md"
  says: "the bridge on Solana locks 12.3 million MD for what is minted here; sending home from here passes"
  for: [what, notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
- id: delegate-modules
  call: "0xfb1fd7048522299d64db0c88c59412e54ccd60c2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "that Safe has no module"
  for: [notes]
- id: delegate-guard
  storage: "0xfb1fd7048522299d64db0c88c59412e54ccd60c2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "that Safe has no guard, so one owner's signature is enough"
  for: [what, notes]
- id: delegate-owner-sent
  nonce: "0xfc23ef5dc2ebdde9b9f138bc4c4c5e972b088163"
  min: 14
  says: "transactions this owner has sent, so its public key is on chain"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MD: three verifiers, five keys; a 1-of-2 Safe can switch them; the run mints the supply again; the Solana end locks originals for what is minted here"
  claims: "2a477da189283c5caa5d23b3d27edf7b05553d4c441247f1af7ef65f0c6369dc"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names one key of the owner Safe 0xfb1fd704 (1 of 2, no module or guard); owner key sent 14 transactions; switch passes, another refused; three verifiers give five keys; the one-key run mints."
  claims: "3c1e134ecddc59df3d9c5e6fc59d476d619144846d59594815d64f4994c10c9e"
related: []
---

## What happens

This LayerZero bridge mints MD on messages from Solana. One counts once three verifiers sign it with ECDSA keys. With five keys, or one key of its owner Safe, which can first switch the verifiers, a quantum attacker mints MD at will, and takes the 12.3 million MD locked on Solana.

## Evidence

- [Its code](https://etherscan.io/address/0x0a9e3dde12e4519c9d89df69bd738490c9466bf4#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt), test keys in the verifiers' place mint 12,951,764 MD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain; the run uses Solana. Who can change it: 0xfb1fd704, a Safe that needs 1 of 2 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,493 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xfb1fd7048522299d64db0c88c59412e54ccd60c2
- Sourcify for 0x0a9e3dde12e4519c9d89df69bd738490c9466bf4: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: the one key of that Safe can name other verifiers at once (switch), and is ECDSA too. That is fewer than the five keys the verifiers need.
- Where forged MD can go: its bridge on Solana locks 12.3 million MD for whoever sends MD home. That message is genuine, so no further key is needed (home, read on 1 January 2027; the payout was not run there). So a forger takes the originals too, not only new tokens.
- Fewest keys: one. 0xfb1fd704 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added where the forged tokens can go and another way in (#7391).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
