---
id: mpro-d88611a6-dvn-mint
format: 2
title: "Forged bridge messages mint MPRO without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  name: "MPRO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd88611a629265c9af294ffdd2e7fa4546612273e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x03a1b656565e7c20aa4fadd4338f5fa73585a62b"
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
  source: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  fn: "symbol()(string)"
  is: "MPRO"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  fn: "totalSupply()(uint256)"
  is: 57415393377999840812457793
  says: "the supply here is 57,415,393 MPRO"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000d88611a629265c9af294ffdd2e7fa4546612273e"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd88611a629265c9af294ffdd2e7fa4546612273e", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d88611a629265c9af294ffdd2e7fa4546612273e00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
  args: ["0xd88611a629265c9af294ffdd2e7fa4546612273e"]
  is: "0x03a1b656565e7c20aa4fadd4338f5fa73585a62b"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d88611a629265c9af294ffdd2e7fa4546612273e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x03a1b656565e7c20aa4fadd4338f5fa73585a62b"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d88611a629265c9af294ffdd2e7fa4546612273e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x03a1b656565e7c20aa4fadd4338f5fa73585a62b"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0x03a1b656565e7c20aa4fadd4338f5fa73585a62b"
  min: 27
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  fn: "owner()(address)"
  is: "0x03a1b656565e7c20aa4fadd4338f5fa73585a62b"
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
- id: "cap-rule"
  source: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  file: "contracts/MPRO.sol"
  line: 372
  has: "totalSupply() + amount <= _maxCap,"
  says: "a mint may not take the supply above the cap"
  for: [what, notes]
- id: "cap"
  call: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  fn: "maxCap()(uint256)"
  is: 500000000000000000000000000
  says: "the cap is 500,000,000 MPRO"
  for: [what, notes]
- id: "cap-fits"
  call: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000075e8000000000000000000000000d88611a629265c9af294ffdd2e7fa4546612273e00000000000000000000000000000000000000000000000000000000000f4240010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000009999999999999999999999999999999999999999000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000280000000000000000000000009999999999999999999999999999999999999999000192874242c1300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "a delivered message mints 442,584,606 MPRO, what is left up to the cap"
  for: [what, notes]
- id: "cap-run"
  call: "0xd88611a629265c9af294ffdd2e7fa4546612273e"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000075e8000000000000000000000000d88611a629265c9af294ffdd2e7fa4546612273e00000000000000000000000000000000000000000000000000000000000f4240010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000009999999999999999999999999999999999999999000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000280000000000000000000000009999999999999999999999999999999999999999000192874242c1310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "ERC20Capped: cap exceeded"
  says: "one unit more is refused"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1bd4f46b08d692620656caa5f14af587ee65add4/minter-homes-2/README.md"
  says: "the contract on Base locks no MPRO: it burns and mints"
  for: [notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: MPRO: four verifiers, six keys; one plain key can switch them; a fixed 500M cap leaves 442.6M to mint and one unit more is refused; the end on Base locks none"
  claims: "d7d7e1d5d6c3a208191f17b1205303756d302e18795cfa4f7e07743e67ad9b47"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the owner's plain key 0x03a1b656 as the one switch key; switch passes from it and reverts from another; four verifiers give six keys; the one-key run mints."
  claims: "cfaeb1d35318dbf9fabc543c8b25db993f894bef4ef9530f77e6f47224cd7672"
related: []
---

## What happens

This LayerZero bridge mints MPRO on messages from Base. One counts once four verifiers sign it with ECDSA keys. With six keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker mints up to 442,584,606 MPRO, what is left of a fixed cap of 500 million.

## Evidence

- [Its code](https://etherscan.io/address/0xd88611a629265c9af294ffdd2e7fa4546612273e#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 57,415,393 MPRO, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84.

A sender is set for one chain; the run uses Base. Who can change it: 0x03a1b656, a plain account that has sent 27 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 20,682 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x03a1b656565e7c20aa4fadd4338f5fa73585a62b
- Sourcify for 0xd88611a629265c9af294ffdd2e7fa4546612273e: verified, name MPRO
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The token's own code caps the supply at 500,000,000 MPRO, a constant nobody can change (cap-rule, cap). So a forger mints up to 442,584,606 MPRO here, and one more is refused (cap-run).
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the six keys the verifiers need.
- Where forged MPRO can go: on Base the other end burns and mints too, and holds none locked, and no function of the token gives something back for it (home, read on 1 January 2027). Selling them was not measured.
- Fewest keys: one. 0x03a1b656 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
