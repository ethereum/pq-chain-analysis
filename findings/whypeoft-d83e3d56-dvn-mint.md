---
id: whypeoft-d83e3d56-dvn-mint
format: 2
title: "Forged bridge messages mint wHYPE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e"
  name: "wHYPEOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e"
  file: "node_modules/@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e"
  fn: "symbol()(string)"
  is: "wHYPE"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e"
  fn: "totalSupply()(uint256)"
  is: 6640865000000000000
  says: "the supply here is 6.641 wHYPE"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e"
  fn: "peers(uint32)(bytes32)"
  args: [30367]
  is: "0x0000000000000000000000002b7e48511ea616101834f09945c11f7d78d9136d"
  says: "a sender is set for HyperEVM, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e", 30367]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from HyperEVM counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d83e3d560ba6f05094d9d8b3eb8aaea571d1864e000000000000000000000000000000000000000000000000000000000000769f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from HyperEVM counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e"]
  is: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d83e3d560ba6f05094d9d8b3eb8aaea571d1864e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d83e3d560ba6f05094d9d8b3eb8aaea571d1864e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-delay"
  call: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "it is a timelock: a change it makes waits at least two days"
  for: [notes]
- id: "owner"
  call: "0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e"
  fn: "owner()(address)"
  is: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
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
- id: "timelock-proposer"
  call: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x2aca71020de61bb532008049e1bd41e451ae8adc"]
  is: true
  says: "the Safe 0x2aca7102 proposes what the timelock does"
  for: [justification, notes]
- id: "timelock-executor"
  call: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x2aca71020de61bb532008049e1bd41e451ae8adc"]
  is: true
  says: "the same Safe executes what it scheduled"
  for: [justification, notes]
- id: "timelock-admin"
  call: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x5f58e3a2316349923ce3780f8d587db2d72378aed66a8261c916544fa6846ca5", "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"]
  is: true
  says: "the timelock administers its own roles"
  for: [notes]
- id: "timelock-safe-owners"
  call: "0x2aca71020de61bb532008049e1bd41e451ae8adc"
  fn: "getOwners()(address[])"
  is: ["0xde3bf1fa3b3829342bc4356592bb7cf3baad8264", "0xe63794cf405678382764a4dec1e56c43b45605c9", "0x566e58ac0f2c4bcaf6de63760c56cc3f825c48f5", "0x84997ff27ef5d5e0a40a52aa06ddb7fcb35266ff", "0x5dfb8bc4830ccf60d469d546aec36531c97b96b5", "0xfa238cb37e58556b23ea45643ffe4da382162a53", "0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42"]
  says: "the owners of that Safe"
  for: [notes]
- id: "timelock-safe-threshold"
  call: "0x2aca71020de61bb532008049e1bd41e451ae8adc"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "it is a Safe that needs 4 of its 7 owners"
  for: [notes]
- id: "timelock-safe-owner-1"
  code: "0xde3bf1fa3b3829342bc4356592bb7cf3baad8264"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "timelock-safe-owner-2"
  code: "0xe63794cf405678382764a4dec1e56c43b45605c9"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "timelock-safe-owner-3"
  code: "0x566e58ac0f2c4bcaf6de63760c56cc3f825c48f5"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "timelock-safe-owner-4"
  code: "0x84997ff27ef5d5e0a40a52aa06ddb7fcb35266ff"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "timelock-safe-owner-5"
  code: "0x5dfb8bc4830ccf60d469d546aec36531c97b96b5"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "timelock-safe-owner-6"
  code: "0xfa238cb37e58556b23ea45643ffe4da382162a53"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "timelock-safe-owner-7"
  code: "0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on HyperEVM the lockbox holds 19,442.85 WHYPE and pays them to whoever sends wHYPE home"
  for: [what, notes]
- id: "only-oft"
  source: "0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e"
  file: "src/wHYPEOFT.sol"
  line: 8
  has: "contract wHYPEOFT is OFT {"
  says: "the token only extends OFT"
  for: [notes]
- id: "usdt-tx"
  tx: "0x7d2d89ed49f06984e4e9029fe6cf8c8195d971f48d9a4138823aceb023c8a6cd"
  says: "a plain account sent 1 USDT to this contract"
  for: [whose, notes]
- id: "sender-key"
  code: "0x635d792caf861a125118bda1bfac4a9e57d4b84e"
  is: "empty"
  says: "the sender is a plain key"
  for: [whose, notes]
- id: "sender-sent"
  nonce: "0x635d792caf861a125118bda1bfac4a9e57d4b84e"
  min: 286
  says: "transactions the sender has sent"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: HyperEVM is the only route; three verifiers need four keys; the timelock's Safe needs 4 of 7 owners, the same four keys, with a two-day wait; sent home it releases 19,442.85 WHYPE."
  claims: "860b053fd8cb466dedddfd8551996581a041032c460eff3959106ba4ab544ad7"
related: []
---

## What happens

This LayerZero bridge mints wHYPE when a message from HyperEVM says so. Three verifiers sign with four ECDSA keys. Whoever recovers four keys mints wHYPE at will; sent home to HyperEVM, they release the 19,442.85 WHYPE locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from HyperEVM through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 6.641 wHYPE, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, HyperEVM. Who can change it: 0xcd425f44, a timelock whose changes wait at least two days, sets the verifiers; its proposer and executor is the Safe 0x2aca7102, which needs 4 of its 7 owners (timelock-proposer, timelock-executor, timelock-safe-threshold).

A shorter way in: four keys of that Safe can name other verifiers at once (switch), the same number as the four keys the verifiers need, and a change waits two days.

The bridge mint is the library's `_credit` (OFT.sol line 85); wHYPEOFT only extends OFT (line 8) and adds no cap, pause or rate limit.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 11,924 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xcd425f44758a08baab3c4908f3e3de5776e45d7a
- Sourcify for 0xd83e3d560ba6f05094d9d8b3eb8aaea571d1864e: verified, name wHYPEOFT
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: HyperEVM is the only chain with a sender; its three verifiers need four keys.
- Whose money: the $1 is 1 USDT sent to this contract by the plain account 0x635d792c (usdt-tx, sender-key, sender-sent), which has no tie to the owner or the team. It is read as a user's.
- Guards: no cap, pause or rate limit on the bridge mint (only-oft).
- Where forged wHYPE can go: its lockbox on HyperEVM locks 19,442.85 WHYPE and pays them to whoever sends wHYPE home (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the timelock's proposer and executor, the mint guards and where forged wHYPE can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
