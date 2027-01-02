---
id: wxtz-c9b53ab2-dvn-mint
format: 2
title: "Forged bridge messages mint WXTZ without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab"
  name: "WXTZ"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc22d21612462d01e4a855973609ee9ac6183b195"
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
  source: "0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab"
  fn: "symbol()(string)"
  is: "WXTZ"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab"
  fn: "totalSupply()(uint256)"
  is: 23873209986000000000000
  says: "the supply here is 23,873 WXTZ"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000091f9cc2649ac70a071602cade9b0c1a5868af51d"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c9b53ab2679f573e480d01e0f49e2b5cfb7a3eab0000000000000000000000000000000000000000000000000000000000007596"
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
  args: ["0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab"]
  is: "0xc22d21612462d01e4a855973609ee9ac6183b195"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c9b53ab2679f573e480d01e0f49e2b5cfb7a3eab000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc22d21612462d01e4a855973609ee9ac6183b195"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c9b53ab2679f573e480d01e0f49e2b5cfb7a3eab000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xc22d21612462d01e4a855973609ee9ac6183b195"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xc22d21612462d01e4a855973609ee9ac6183b195"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 5 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab"
  fn: "owner()(address)"
  is: "0xc22d21612462d01e4a855973609ee9ac6183b195"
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
- id: "delegate-owners"
  call: "0xc22d21612462d01e4a855973609ee9ac6183b195"
  fn: "getOwners()(address[])"
  is: ["0xda1adb91e621fe475dfa2c3160f6aa9bfc2be3c0", "0x19069fa7a2a7546d93c2a1397dde6afc85344472", "0xc3a9d37f723b06feb1df317b10e39dd2de699369", "0xc2dd6d8f219e63ce5add224d86f38ae9093efa9d", "0xf479e227ba8368d7894ae7b22f16af500218c09c"]
  says: "the owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0xda1adb91e621fe475dfa2c3160f6aa9bfc2be3c0"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x19069fa7a2a7546d93c2a1397dde6afc85344472"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0xc3a9d37f723b06feb1df317b10e39dd2de699369"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0xc2dd6d8f219e63ce5add224d86f38ae9093efa9d"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0xf479e227ba8368d7894ae7b22f16af500218c09c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0d19c22cfabd35ff675bb13fdc56f8d733adbfb/minter-homes-2/README.md"
  says: "on Etherlink 33,026 WXTZ can come back, and the contract there pays XTZ for it one for one"
  for: [what, notes]
- id: "peer-weak"
  call: "0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab"
  fn: "peers(uint32)(bytes32)"
  args: [30292]
  is: "0x000000000000000000000000c9b53ab2679f573e480d01e0f49e2b5cfb7a3eab"
  says: "a sender is set for Etherlink, so its messages are accepted too"
  for: [what, notes]
- id: "library-weak"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab", 30292]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the same library decides whether a message from Etherlink counts"
  for: [evidence-2, notes]
- id: "verifiers-weak"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c9b53ab2679f573e480d01e0f49e2b5cfb7a3eab0000000000000000000000000000000000000000000000000000000000007654"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Etherlink counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "run-setter"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run-setters.txt"
  says: "the run on a fork: a call from the Safe names a verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-setter-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/Setters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "run-weak"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt"
  says: "the run on a fork for Etherlink: minted with three test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-weak-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/WeakRoutes.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: WXTZ: two verifiers, four keys; a 2-of-5 Safe can switch them; on Etherlink 33,026 can come back and be changed for XTZ"
  claims: "82c575158d6e77d68a3b6c3bb2f4de2252164aadba68c94095f461da289c6ede"
- who: "skylenet:T-01a2d4de-20f4-7587-964c-4d45cb859238, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Etherlink's route needs three keys (two verifiers, quorums 2 and 1); the 2-of-5 Safe delegate switches verifiers; runs mint 1,000,000 WXTZ from the Safe or three test keys and refuse one short."
  claims: "49ac34b936dfc7b237179cec8c415e5a69222022db8faf96dfe257cba48ed7d1"
related: []
---

## What happens

This LayerZero bridge mints WXTZ when a message from another chain says so. Three forged verifier keys on the route from Etherlink are enough, or two of the Safe that can switch the verifiers first. Sent home to Etherlink, forged WXTZ buys up to 33,026 XTZ from the contract there.

## Evidence

- [Its code](https://etherscan.io/address/0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0xc22d21612462d01e4a855973609ee9ac6183b195) that needs two owners may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Etherlink through once two have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run-setters.txt), a call from that Safe names another verifier, which mints 1,000,000 WXTZ. Three test keys in the verifiers' place [do the same](https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt); one verifier short, it is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84.

Peers are set for 4 chains. Three need two verifiers with four keys; Etherlink (30292) needs two with three keys. Who can change it: 0xc22d2161, a Safe that needs 2 of 5 owners, sets the verifiers. Its own `_credit` adds a check only on Etherlink's chain, then mints through the library's.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,445 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xc22d21612462d01e4a855973609ee9ac6183b195
- Sourcify for 0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab: verified, name WXTZ
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: BNB Chain (run), Etherlink (run-weak) and the Safe (run-setter: the call is sent as the Safe, its signatures are not forged there). Not run: the other routes, and a pause by the team.
- On Ethereum the mint has no cap; the check in the contract's own `_credit` works on Etherlink only.
- A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the three keys the weakest route needs.
- Where forged WXTZ can go: the home contract on Etherlink gives XTZ one for one to anyone. It accepts back no more than left for other chains, 33,026 (WXTZ.sol line 116). That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
- 2027-01-02: the weakest open route and the Safe that sets the verifiers give the number of keys (#7435).
