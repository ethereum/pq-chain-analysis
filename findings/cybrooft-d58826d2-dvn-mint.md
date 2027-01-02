---
id: cybrooft-d58826d2-dvn-mint
format: 2
title: "Forged bridge messages mint CYBRO without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd58826d2c0babf1a60d8b508160b52e9c19aff07"
  name: "CYBROOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd58826d2c0babf1a60d8b508160b52e9c19aff07#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x66e424337c0f888dccbcf2e0730a00a526d716f6"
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
  source: "0xd58826d2c0babf1a60d8b508160b52e9c19aff07"
  file: "node_modules/@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xd58826d2c0babf1a60d8b508160b52e9c19aff07"
  fn: "symbol()(string)"
  is: "CYBRO"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xd58826d2c0babf1a60d8b508160b52e9c19aff07"
  fn: "totalSupply()(uint256)"
  is: 707325839340000000000000
  says: "the supply here is 707,325 CYBRO"
  for: [evidence-3, notes]
- id: "peer-blast"
  call: "0xd58826d2c0babf1a60d8b508160b52e9c19aff07"
  fn: "peers(uint32)(bytes32)"
  args: [30243]
  is: "0x0000000000000000000000007bb6cac7e47e8149c4ef62b759ee8b2e56c0304f"
  says: "a sender is set for Blast, so its messages are accepted"
  for: [what, notes]
- id: "peer"
  call: "0xd58826d2c0babf1a60d8b508160b52e9c19aff07"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000a9972b1fac35fdd8cbdbaa315a002b2ad91d2ad6"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [notes]
- id: "library-blast"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd58826d2c0babf1a60d8b508160b52e9c19aff07", 30243]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Blast counts"
  for: [evidence-2, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd58826d2c0babf1a60d8b508160b52e9c19aff07", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [notes]
- id: "verifiers-blast"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d58826d2c0babf1a60d8b508160b52e9c19aff070000000000000000000000000000000000000000000000000000000000007623"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Blast counts with 2 required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d58826d2c0babf1a60d8b508160b52e9c19aff070000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with 4 required verifiers, no optional one"
  for: [what, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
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
  args: ["0xd58826d2c0babf1a60d8b508160b52e9c19aff07"]
  is: "0x4739fefa6949fcb90f56a9d6defb3e8d3fd282f6"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d58826d2c0babf1a60d8b508160b52e9c19aff07000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4739fefa6949fcb90f56a9d6defb3e8d3fd282f6"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d58826d2c0babf1a60d8b508160b52e9c19aff07000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0x4739fefa6949fcb90f56a9d6defb3e8d3fd282f6"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x4739fefa6949fcb90f56a9d6defb3e8d3fd282f6"
  min: 253
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xd58826d2c0babf1a60d8b508160b52e9c19aff07"
  fn: "owner()(address)"
  is: "0x66e424337c0f888dccbcf2e0730a00a526d716f6"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork for BNB Chain: minted with test keys, and refused with one verifier missing"
  for: [evidence-3, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "owner-owners"
  call: "0x66e424337c0f888dccbcf2e0730a00a526d716f6"
  fn: "getOwners()(address[])"
  is: ["0x0f47e5021c41d4c67a2dd61a26cd1bdb01bdbd16", "0x5a5041e1ae7e51cf5f39d55f462e83cadb7c190b", "0x4739fefa6949fcb90f56a9d6defb3e8d3fd282f6"]
  says: "the owners of that Safe"
  for: [notes]
- id: "owner-threshold"
  call: "0x66e424337c0f888dccbcf2e0730a00a526d716f6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes]
- id: "owner-owner-1"
  code: "0x0f47e5021c41d4c67a2dd61a26cd1bdb01bdbd16"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "owner-owner-2"
  code: "0x5a5041e1ae7e51cf5f39d55f462e83cadb7c190b"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "owner-owner-3"
  code: "0x4739fefa6949fcb90f56a9d6defb3e8d3fd282f6"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "only-oft"
  source: "0xd58826d2c0babf1a60d8b508160b52e9c19aff07"
  file: "src/CYBROOFT.sol"
  line: 8
  has: "contract CYBROOFT is OFT {"
  says: "the token only extends OFT"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "the Blast lockbox locks 337,337,882 CYBRO but the quote home is refused today; BNB Chain mints"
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
  note: "tools/verify_card.py, another model, from --prepare: Blast needs two verifier keys (three), or one key of the delegate 0x4739fefa, a plain key, which can switch the verifiers first; BNB Chain needs four verifiers; the quote home is shut."
  claims: "b3fc01e12256b27544c13aea219d8d08cbe2e75b9b3773cfd4f31aef77e659ce"
related: []
---

## What happens

This LayerZero bridge mints CYBRO when a message from Blast or BNB Chain says so. Two forged verifier keys on the Blast route are enough, or one key of the delegate 0x4739fefa, a plain key, which can switch the verifiers first. On Blast the lockbox holds 337,337,882 CYBRO; the route home is shut.

## Evidence

- [Its code](https://etherscan.io/address/0xd58826d2c0babf1a60d8b508160b52e9c19aff07#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x4739fefa6949fcb90f56a9d6defb3e8d3fd282f6) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Blast through once two verifiers have signed it; a message from BNB Chain needs four.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt) on the BNB Chain route, test keys in the verifiers' place mint 707,325 CYBRO, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains; the run uses BNB Chain. From Blast two verifiers must sign, three keys in all; from BNB Chain four must sign, six keys. Who can change it: 0x4739fefa, a plain account that has sent 253 transactions, sets the verifiers; its owner 0x66e42433, a Safe that needs 2 of its 3 owners (one of them 0x4739fefa), sets the senders and the delegate.

A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the three keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol line 85); the token only extends OFT (line 8) and adds no cap, pause or rate limit.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,277 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x66e424337c0f888dccbcf2e0730a00a526d716f6
- Sourcify for 0xd58826d2c0babf1a60d8b508160b52e9c19aff07: verified, name CYBROOFT
- value at block 26,740,000: 0.00 ETH + 1 priced token = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Blast needs two verifiers (three keys); BNB Chain four (six).
- Fewest keys: three, through Blast (verifiers-blast, quorum-589dedbd, quorum-a59ba433); the delegate 0x4739fefa needs one key, fewer than that (delegate, switch).
- Guards: no cap, pause or rate limit on the bridge mint (only-oft).
- Where forged CYBRO can go: the lockbox on Blast locks 337,337,882 CYBRO and pays them to whoever sends CYBRO home, but the quote to send them home is refused today (Executor_EidNotSupported 30243); LayerZero's executor can serve Blast again (home). On BNB Chain the other end mints.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the owner Safe, the mint guards and where forged CYBRO can go (#7428).
- 2027-01-02: every open route read; the card now names Blast, whose two verifiers need three keys, the fewest (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
