---
id: earnausdoft-a6916b65-dvn-mint
format: 2
title: "Forged bridge messages mint earnAUSD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  name: "earnAUSDOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa6916b65c5e3fedf46c0a2f59bff776e872c8992#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xca139bd2f6fcf6a0b4b2b523351c651832797d25"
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
  source: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  fn: "symbol()(string)"
  is: "earnAUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  fn: "totalSupply()(uint256)"
  is: 100324193
  says: "the supply here is 100 earnAUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x3c05431b46ad415d99994fee4b9ae284ede125f57a05fdfd9c75428398713584"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa6916b65c5e3fedf46c0a2f59bff776e872c8992", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a6916b65c5e3fedf46c0a2f59bff776e872c899200000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "peer-monad"
  call: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  fn: "peers(uint32)(bytes32)"
  args: [30390]
  is: "0x0000000000000000000000009549fa3df579cca9f3e328695382675f7f1f0f34"
  says: "a sender is set for Monad, so its messages are accepted"
  for: [notes]
- id: "library-monad"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa6916b65c5e3fedf46c0a2f59bff776e872c8992", 30390]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Monad counts"
  for: [notes]
- id: "verifiers-monad"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a6916b65c5e3fedf46c0a2f59bff776e872c899200000000000000000000000000000000000000000000000000000000000076b6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Monad counts with 3 required verifiers, no optional one"
  for: [notes]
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
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"]
  is: "0xca139bd2f6fcf6a0b4b2b523351c651832797d25"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a6916b65c5e3fedf46c0a2f59bff776e872c8992000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca139bd2f6fcf6a0b4b2b523351c651832797d25"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a6916b65c5e3fedf46c0a2f59bff776e872c8992000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-code"
  code: "0xca139bd2f6fcf6a0b4b2b523351c651832797d25"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, notes]
- id: "delegate-threshold"
  call: "0xca139bd2f6fcf6a0b4b2b523351c651832797d25"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  fn: "owner()(address)"
  is: "0xca139bd2f6fcf6a0b4b2b523351c651832797d25"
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
  call: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  fn: "name()(string)"
  is: "earnAUSDOFT"
  says: "the token's name on chain"
  for: [name]
- id: "delegate-owners"
  call: "0xca139bd2f6fcf6a0b4b2b523351c651832797d25"
  fn: "getOwners()(address[])"
  is: ["0x27e171367cbd44fd7f14ee22d89ef3b1d6127663", "0xa89826ece0d1bcaaf9f93624675834e70460407c", "0xbc63f1ce6f4e1b8f98f72d47b061ec88a984d61a", "0x4ea4987211ebe22e83aaafc1b38aaa6127c101ef", "0x5524ebe33d9c00d7c56b609072c5d84bd7ceffd9"]
  says: "the owners of that Safe"
  for: [what, evidence-2, notes]
- id: "delegate-owner-1"
  code: "0x27e171367cbd44fd7f14ee22d89ef3b1d6127663"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0xa89826ece0d1bcaaf9f93624675834e70460407c"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0xbc63f1ce6f4e1b8f98f72d47b061ec88a984d61a"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0x4ea4987211ebe22e83aaafc1b38aaa6127c101ef"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0x5524ebe33d9c00d7c56b609072c5d84bd7ceffd9"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "credit-rule"
  source: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  lines: [78, 88]
  has: "function _credit("
  says: "the library's credit function mints with no cap or pause"
  for: [notes]
- id: "no-pause"
  selector: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  fn: "pause()"
  absent: true
  says: "the token's code has no pause function"
  for: [notes]
- id: "no-unpause"
  selector: "0xa6916b65c5e3fedf46c0a2f59bff776e872c8992"
  fn: "unpause()"
  absent: true
  says: "the token has no unpause function"
  for: [notes]

- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Monad the lockbox holds 100.32 earnAUSD and pays them to whoever sends earnAUSD home; Solana mints"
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
  note: "tools/verify_card.py, another model, from --prepare: Solana and Monad need three verifier keys (four), or three keys of the delegate Safe 0xca139bd2, which can switch the verifiers first; mint has no cap."
  claims: "64158d74130c04278170a0cf9d3f5cd309f9952269e08676f92b3008b48cc575"
related: []
---

## What happens

This LayerZero bridge mints earnAUSD when a message from Solana says so. Three forged verifier keys on the route from Solana are enough, or three keys of the delegate Safe 0xca139bd2, which can switch the verifiers first. Sent home to Monad, they release the 100.32 earnAUSD locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xa6916b65c5e3fedf46c0a2f59bff776e872c8992#code) mints whatever amount a delivered message states.
- [Three keys of the Safe](https://etherscan.io/address/0xca139bd2f6fcf6a0b4b2b523351c651832797d25) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 100 earnAUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains; the run uses Solana. Who can change it: 0xca139bd2, a Safe that needs 3 of 5 owners, sets the verifiers; its five owners are plain keys (delegate-owners, delegate-owner-1 to 5).

A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the four keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol lines 78 to 88), which mints the amount with no cap or pause of its own (credit-rule); the token's code has no pause function (no-pause, no-unpause).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,513 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xca139bd2f6fcf6a0b4b2b523351c651832797d25
- Etherscan for 0xa6916b65c5e3fedf46c0a2f59bff776e872c8992: verified, name earnAUSDOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Solana and Monad each need three verifiers (four keys).
- Fewest keys: four, through Solana (verifiers, quorum-373a6e5c, quorum-38027580, quorum-a4fe5a5b); the delegate Safe 0xca139bd2 needs three keys, fewer than that (delegate, switch).
- Guards: no cap or pause on the bridge mint (credit-rule, no-pause, no-unpause).
- Where forged earnAUSD can go: its lockbox on Monad locks 100.32 earnAUSD and pays them to whoever sends earnAUSD home (home). Solana mints.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the name check, the Safe's owners, the mint guards and where forged earnAUSD can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
