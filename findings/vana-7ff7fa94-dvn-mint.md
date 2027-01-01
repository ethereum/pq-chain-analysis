---
id: vana-7ff7fa94-dvn-mint
format: 2
title: "Forged bridge messages mint VANA without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"
  name: "Vana"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xddf71a6ddf3fcabbba4d607b57f0f6fc0265bb84"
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
  source: "0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"
  fn: "symbol()(string)"
  is: "VANA"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"
  fn: "totalSupply()(uint256)"
  is: 156377583067000000000000
  says: "the supply here is 156,377 VANA"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000007ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007ff7fa94b8b66ef313f7970d4eebd2cb3103a2c00000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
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
  args: ["0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"]
  is: "0xddf71a6ddf3fcabbba4d607b57f0f6fc0265bb84"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xddf71a6ddf3fcabbba4d607b57f0f6fc0265bb84"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xddf71a6ddf3fcabbba4d607b57f0f6fc0265bb84"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xddf71a6ddf3fcabbba4d607b57f0f6fc0265bb84"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 7 owners"
  for: [notes]
- id: "owner"
  call: "0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"
  fn: "owner()(address)"
  is: "0xddf71a6ddf3fcabbba4d607b57f0f6fc0265bb84"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xddf71a6ddf3fcabbba4d607b57f0f6fc0265bb84"
  fn: "getOwners()(address[])"
  is: ["0x1ff89da44b0bc300c5417301f1f38b7db480fe9c", "0x1248e8e7c363840a5b7ff90659d7e118b72c41f5", "0x2eb9dbb37ec18f0d1378d57c8d64514d06243902", "0xc72d42fc052f2c987032688b1a9680937fa2d53f", "0xac9a8cb35c30b702efb36b93ea9eeee9bed162c0", "0x11c910640a8bef99989367a39f0202649f497a6e", "0xd6ecec7d267ddf4c961659191926fd82cd796c77"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x1ff89da44b0bc300c5417301f1f38b7db480fe9c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x1248e8e7c363840a5b7ff90659d7e118b72c41f5"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x2eb9dbb37ec18f0d1378d57c8d64514d06243902"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0xc72d42fc052f2c987032688b1a9680937fa2d53f"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0xac9a8cb35c30b702efb36b93ea9eeee9bed162c0"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-6"
  code: "0x11c910640a8bef99989367a39f0202649f497a6e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-7"
  code: "0xd6ecec7d267ddf4c961659191926fd82cd796c77"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home-peer"
  call: "0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"
  fn: "peers(uint32)(bytes32)"
  args: [30330]
  is: "0x0000000000000000000000007ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0"
  says: "the contract on Vana that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "the contract on Vana locks 237,543 VANA and pays all of it out on a genuine message from here"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VANA: four verifiers, six keys; a 3-of-7 Safe of keys can switch them; the run mints the supply again; Vana's contract pays out its locked coins"
  claims: "ed9c4a6574147aa4eb858715352c4b77b791bf83a1eaa59cd47babcc172fb96c"
related: []
---

## What happens

This contract is the LayerZero bridge of VANA: it mints VANA when a message from BNB Chain says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys mints VANA at will. Sent home to Vana, they release the 237,543 VANA locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 156,377 VANA, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 7 chains; the run uses BNB Chain. Who can change it: 0xddf71a6d, a Safe that needs 3 of 7 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,275 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xddf71a6ddf3fcabbba4d607b57f0f6fc0265bb84
- Sourcify for 0x7ff7fa94b8b66ef313f7970d4eebd2cb3103a2c0: verified, name Vana
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the six keys the verifiers need.
- Where forged VANA can go: its home contract on Vana locks 237,543 VANA and pays out to whoever sends VANA home. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027). So a forger takes the originals too, not only new tokens.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).
