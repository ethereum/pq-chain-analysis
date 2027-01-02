---
id: xavier-69b1ac63-dvn-mint
format: 2
title: "Forged bridge messages mint xavier without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x69b1ac639c0153b8eae75e4c19a176d07071683c"
  name: "xavier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x69b1ac639c0153b8eae75e4c19a176d07071683c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8f7e5f0d9d6376575e4ef32cfad93da0a98b698c"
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
  source: "0x69b1ac639c0153b8eae75e4c19a176d07071683c"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x69b1ac639c0153b8eae75e4c19a176d07071683c"
  fn: "symbol()(string)"
  is: "xavier"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x69b1ac639c0153b8eae75e4c19a176d07071683c"
  fn: "totalSupply()(uint256)"
  is: 18826615679162000000000000
  says: "the supply here is 18,826,615 xavier"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x69b1ac639c0153b8eae75e4c19a176d07071683c"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x9db1a4043553a20942f81b4d3fa47b81ec50efeb5d683167169a0adb72017247"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x69b1ac639c0153b8eae75e4c19a176d07071683c", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000069b1ac639c0153b8eae75e4c19a176d07071683c00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Solana counts with one required verifier, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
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
  args: ["0x69b1ac639c0153b8eae75e4c19a176d07071683c"]
  is: "0xab315111f5cc2d069ff3421a1d632317b962d600"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000069b1ac639c0153b8eae75e4c19a176d07071683c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0xab315111f5cc2d069ff3421a1d632317b962d600"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000069b1ac639c0153b8eae75e4c19a176d07071683c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xab315111f5cc2d069ff3421a1d632317b962d600"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xab315111f5cc2d069ff3421a1d632317b962d600"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "it is a Safe that needs 1 of its 1 owners"
  for: [what, notes]
- id: "owner"
  call: "0x69b1ac639c0153b8eae75e4c19a176d07071683c"
  fn: "owner()(address)"
  is: "0x8f7e5f0d9d6376575e4ef32cfad93da0a98b698c"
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
  call: "0xab315111f5cc2d069ff3421a1d632317b962d600"
  fn: "getOwners()(address[])"
  is: ["0x8f7e5f0d9d6376575e4ef32cfad93da0a98b698c"]
  says: "the one owner of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0x8f7e5f0d9d6376575e4ef32cfad93da0a98b698c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "home-peer"
  call: "0x69b1ac639c0153b8eae75e4c19a176d07071683c"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x9db1a4043553a20942f81b4d3fa47b81ec50efeb5d683167169a0adb72017247"
  says: "the account on Solana that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8853f2d842c7bbb8f53feb86e68f061dbede18a2/minter-homes-3/README.md"
  says: "the bridge on Solana locks 19.0 million xavier for what is minted here; sending home from here passes"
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
  call: "0xab315111f5cc2d069ff3421a1d632317b962d600"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "that Safe has no module"
  for: [notes]
- id: delegate-guard
  storage: "0xab315111f5cc2d069ff3421a1d632317b962d600"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "that Safe has no guard, so one owner's signature is enough"
  for: [what, notes]
- id: delegate-owner-sent
  nonce: "0x8f7e5f0d9d6376575e4ef32cfad93da0a98b698c"
  min: 11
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
  note: "tools/verify_card.py, another model, from --prepare: xavier: two verifiers, three keys; a 1-of-1 Safe can switch them; the run mints the supply again; the Solana end locks originals"
  claims: "c70055717aacac3c1bc1b86a76b72014c32b91be87aade111c6f0486f1d60b4e"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names one key of the Safe 0xab315111 (1 of 1, no module or guard); owner key sent 11 transactions; switch passes, another refused; two verifiers give three keys; the one-key run mints."
  claims: "f879f3736801ef1a1ea7a477d2d8e56372f8d842a7bc9fb0d885ed197ce765d1"
related: []
---

## What happens

This LayerZero bridge mints xavier on messages from Solana. One counts once two verifiers sign it with ECDSA keys. With three keys, or one key of the Safe 0xab315111, which can first switch the verifiers, a quantum attacker mints xavier at will, and takes the 19.0 million xavier locked on Solana.

## Evidence

- [Its code](https://etherscan.io/address/0x69b1ac639c0153b8eae75e4c19a176d07071683c#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt), test keys in the verifiers' place mint 18,826,615 xavier, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain; the run uses Solana. Who can change it: 0xab315111, a Safe that needs 1 of 1 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,547 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x8f7e5f0d9d6376575e4ef32cfad93da0a98b698c
- Sourcify for 0x69b1ac639c0153b8eae75e4c19a176d07071683c: verified, name xavier
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: the one key of that Safe can name other verifiers at once (switch), and is ECDSA too. That is fewer than the three keys the verifiers need.
- Where forged xavier can go: its bridge on Solana locks 19.0 million xavier for whoever sends xavier home. That message is genuine, so no further key is needed (home, read on 1 January 2027; the payout was not run there). So a forger takes the originals too, not only new tokens.
- Fewest keys: one. 0xab315111 can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added where the forged tokens can go and another way in (#7391).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
