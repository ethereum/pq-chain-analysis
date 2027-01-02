---
id: layerzerocustomoft-2da17faf-dvn-mint
format: 2
title: "Forged bridge messages mint ZERO without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2da17faf782ae884faf7db2208bbc66b6e085c22"
  name: "LayerZeroCustomOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2da17faf782ae884faf7db2208bbc66b6e085c22#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4e88e72bd81c7ea394cb410296d99987c3a242fe"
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
  source: "0x2da17faf782ae884faf7db2208bbc66b6e085c22"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x2da17faf782ae884faf7db2208bbc66b6e085c22"
  fn: "symbol()(string)"
  is: "ZERO"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x2da17faf782ae884faf7db2208bbc66b6e085c22"
  fn: "totalSupply()(uint256)"
  is: 979794924165045000000000000
  says: "the supply here is 979,794,924 ZERO"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x2da17faf782ae884faf7db2208bbc66b6e085c22"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000458ad5b487f4442245e4c5ea7249009e607a5583"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x2da17faf782ae884faf7db2208bbc66b6e085c22", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002da17faf782ae884faf7db2208bbc66b6e085c220000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000500000000000000000000000006559ee34d85a88317bf0bfe307444116c631b670000000000000000000000000ae4e6a9a8b01ee22c6a49af22b674a4e033a23d000000000000000000000000276e6b1138d2d49c0cda86658765d12ef84550c1000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8"
  says: "a message from BNB Chain counts with one required verifier, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-0ae4e6a9"
  call: "0x0ae4e6a9a8b01ee22c6a49af22b674a4e033a23d"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-276e6b11"
  call: "0x276e6b1138d2d49c0cda86658765d12ef84550c1"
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
- id: "quorum-38179d3b"
  call: "0x38179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2da17faf782ae884faf7db2208bbc66b6e085c22"]
  is: "0x4e88e72bd81c7ea394cb410296d99987c3a242fe"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002da17faf782ae884faf7db2208bbc66b6e085c22000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000500000000000000000000000006559ee34d85a88317bf0bfe307444116c631b670000000000000000000000000ae4e6a9a8b01ee22c6a49af22b674a4e033a23d000000000000000000000000276e6b1138d2d49c0cda86658765d12ef84550c1000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8"
  from: "0x4e88e72bd81c7ea394cb410296d99987c3a242fe"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002da17faf782ae884faf7db2208bbc66b6e085c22000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000000000000000000000000000000000000000000500000000000000000000000006559ee34d85a88317bf0bfe307444116c631b670000000000000000000000000ae4e6a9a8b01ee22c6a49af22b674a4e033a23d000000000000000000000000276e6b1138d2d49c0cda86658765d12ef84550c1000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038179d3bfa6ef1d69a8a7b0b671ba3d8836b2ae8"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x4e88e72bd81c7ea394cb410296d99987c3a242fe"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x4e88e72bd81c7ea394cb410296d99987c3a242fe"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 6 owners"
  for: [notes]
- id: "owner"
  call: "0x2da17faf782ae884faf7db2208bbc66b6e085c22"
  fn: "owner()(address)"
  is: "0x4e88e72bd81c7ea394cb410296d99987c3a242fe"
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
  call: "0x4e88e72bd81c7ea394cb410296d99987c3a242fe"
  fn: "getOwners()(address[])"
  is: ["0x71b87653c62ab9b5bc20a7e9404a4337cd594a42", "0x33a237fbfdbad57775169050c104261a3fbceafe", "0xe9105f4cf765f36d3ad4e11a378c9e7b873f3f18", "0xa8e39bbced0e29a07e07826bc61cc02d597236f2", "0xedf84618ded26b3d8e30a841948da5f2c3be25d0", "0x0f6e98a756a40dd050dc78959f45559f98d3289d"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x71b87653c62ab9b5bc20a7e9404a4337cd594a42"
  is: contract
  says: "this owner is a contract, itself a Safe"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x33a237fbfdbad57775169050c104261a3fbceafe"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0xe9105f4cf765f36d3ad4e11a378c9e7b873f3f18"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0xa8e39bbced0e29a07e07826bc61cc02d597236f2"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0xedf84618ded26b3d8e30a841948da5f2c3be25d0"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-6"
  code: "0x0f6e98a756a40dd050dc78959f45559f98d3289d"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c0d19c22cfabd35ff675bb13fdc56f8d733adbfb/minter-homes-2/README.md"
  says: "the contract on Linea locks 1.1 billion ZERO and pays all of it out on a genuine message from here"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ZERO: three verifiers, four keys; a 2-of-6 Safe can switch them; Linea pays out its 1.1B locked ZERO"
  claims: "4cd928c9f1a5f6bec38b9b6804f8f9ca31cd5b3cb68194247d44e77b83bd87be"
related: []
---

## What happens

This contract is the LayerZero bridge of ZERO: it mints ZERO when a message from BNB Chain says so. It counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints ZERO at will. Sent home to Linea, they release the 1.1 billion ZERO locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x2da17faf782ae884faf7db2208bbc66b6e085c22#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt), test keys in the verifiers' place mint 979,794,924 ZERO, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 8 chains; the run uses BNB Chain. Who can change it: 0x4e88e72b, a Safe that needs 2 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 16,197 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x4e88e72bd81c7ea394cb410296d99987c3a242fe
- Sourcify for 0x2da17faf782ae884faf7db2208bbc66b6e085c22: verified, name LayerZeroCustomOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The token's own code adds a blacklist and a pause, both set by the owner; the run passed both. It has no cap.
- A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the four keys the verifiers need.
- Where forged ZERO can go: its home contract on Linea locks 1.1 billion ZERO and pays out to whoever sends ZERO home. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027). So a forger takes the originals too, not only new tokens.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
