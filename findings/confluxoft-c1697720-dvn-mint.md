---
id: confluxoft-c1697720-dvn-mint
format: 2
title: "Forged bridge messages mint Conflux's CFX token without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  name: "ConfluxOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc16977205c53cd854136031bd2128f75d6ff63c9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6646194a17071a07c707f661af4014999270fb7f"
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
  source: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  fn: "symbol()(string)"
  is: "$CFX"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  fn: "totalSupply()(uint256)"
  is: 848734785000000000000
  says: "the supply here is 848 $CFX"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  fn: "peers(uint32)(bytes32)"
  args: [30150]
  is: "0x0000000000000000000000009895d81bb462a195b4922ed7de0e3acd007c32cb"
  says: "a sender is set for Kaia, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc16977205c53cd854136031bd2128f75d6ff63c9", 30150]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Kaia counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c16977205c53cd854136031bd2128f75d6ff63c900000000000000000000000000000000000000000000000000000000000075c6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000053bc8c65bcc9850247b1586389d59744bd28fe6a000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  says: "a message from Kaia counts with two required verifiers, and one of 2 optional"
  for: [what, evidence-2, justification]
- id: "peer-conflux"
  call: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  fn: "peers(uint32)(bytes32)"
  args: [30212]
  is: "0x0000000000000000000000009895d81bb462a195b4922ed7de0e3acd007c32cb"
  says: "a sender is set for Conflux, so its messages are accepted"
  for: [notes]
- id: "library-conflux"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc16977205c53cd854136031bd2128f75d6ff63c9", 30212]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Conflux counts"
  for: [notes]
- id: "verifiers-conflux"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c16977205c53cd854136031bd2128f75d6ff63c90000000000000000000000000000000000000000000000000000000000007604"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000053bc8c65bcc9850247b1586389d59744bd28fe6a000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  says: "a message from Conflux counts with 2 required verifiers, no optional one"
  for: [notes]
- id: "peer-hyperevm"
  call: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  fn: "peers(uint32)(bytes32)"
  args: [30367]
  is: "0x0000000000000000000000000ceb237e109ee22374a567c6b09f373c73fa4cbb"
  says: "a sender is set for HyperEVM, so its messages are accepted"
  for: [notes]
- id: "library-hyperevm"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc16977205c53cd854136031bd2128f75d6ff63c9", 30367]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from HyperEVM counts"
  for: [notes]
- id: "verifiers-hyperevm"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c16977205c53cd854136031bd2128f75d6ff63c9000000000000000000000000000000000000000000000000000000000000769f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000053bc8c65bcc9850247b1586389d59744bd28fe6a000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  says: "a message from HyperEVM counts with 2 required verifiers, no optional one"
  for: [notes]
- id: "quorum-53bc8c65"
  call: "0x53bc8c65bcc9850247b1586389d59744bd28fe6a"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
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
  args: ["0xc16977205c53cd854136031bd2128f75d6ff63c9"]
  is: "0x6646194a17071a07c707f661af4014999270fb7f"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c16977205c53cd854136031bd2128f75d6ff63c9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075c60000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000053bc8c65bcc9850247b1586389d59744bd28fe6a000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  from: "0x6646194a17071a07c707f661af4014999270fb7f"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c16977205c53cd854136031bd2128f75d6ff63c9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075c60000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000053bc8c65bcc9850247b1586389d59744bd28fe6a000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0x6646194a17071a07c707f661af4014999270fb7f"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x6646194a17071a07c707f661af4014999270fb7f"
  min: 40
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  fn: "owner()(address)"
  is: "0x6646194a17071a07c707f661af4014999270fb7f"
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
- id: "name"
  call: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  fn: "name()(string)"
  is: "ConfluxOFT"
  says: "the token's name on chain"
  for: [name]
- id: "credit-rule"
  source: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  lines: [78, 88]
  has: "function _credit("
  says: "the library's credit function mints with no cap or pause"
  for: [notes]
- id: "no-pause"
  selector: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  fn: "pause()"
  absent: true
  says: "the token's code has no pause function"
  for: [notes]
- id: "no-unpause"
  selector: "0xc16977205c53cd854136031bd2128f75d6ff63c9"
  fn: "unpause()"
  absent: true
  says: "the token has no unpause function"
  for: [notes]

- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Conflux the lockbox holds 760,039.26 CFX and pays them to whoever sends $CFX home; Kaia and Hyperliquid mint"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: All three routes need three verifier keys; the front also names one forged key of the delegate 0x6646194a, a plain key, which can switch the verifiers first; mint has no cap or pause."
  claims: "983910b65a99f2383e231162c849f9396a18efbc06be2492b845bd7f583d7b12"
related: []
---

## What happens

This LayerZero bridge mints $CFX when a message from Kaia says so. Three forged verifier keys on the route from Kaia are enough, or one forged key of the delegate 0x6646194a, a plain key, which can switch the verifiers first. Sent home to Conflux, they release the 760,039 CFX locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xc16977205c53cd854136031bd2128f75d6ff63c9#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x6646194a17071a07c707f661af4014999270fb7f) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Kaia through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 848 $CFX, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 3 chains; the run uses Kaia. Who can change it: 0x6646194a, a plain account that has sent 40 transactions, sets the verifiers and is also the owner.

A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the three keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol lines 78 to 88), which mints the amount with no cap or pause of its own (credit-rule); the token's code has no pause function (no-pause, no-unpause).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x6646194a17071a07c707f661af4014999270fb7f
- Etherscan for 0xc16977205c53cd854136031bd2128f75d6ff63c9: verified, name ConfluxOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Kaia, Conflux and HyperEVM each need three verifiers (three keys).
- Fewest keys: three, through Kaia (verifiers, quorum-53bc8c65, quorum-a4fe5a5b, quorum-373a6e5c); the delegate 0x6646194a needs one key, fewer than that (delegate, switch).
- Guards: no cap or pause on the bridge mint (credit-rule, no-pause, no-unpause).
- Where forged $CFX can go: its lockbox on Conflux locks 760,039.26 CFX and pays them to whoever sends $CFX home (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the name check, the mint guards and where forged $CFX can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
