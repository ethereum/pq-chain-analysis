---
id: pumperoft-d86800d5-dvn-mint
format: 2
title: "Forged bridge messages mint PUMPER without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  name: "PumperOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd86800d5b021f5d79350c2f742bbb1ecc010bf82#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1840cc7c454d299cf97071a11b4354420c276a11"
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
  source: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "limit-rule"
  source: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  file: "src/oft/PumperOFT.sol"
  lines: [54, 56]
  has: "_consumeInbound(_srcEid, _amountLD);"
  says: "its own _credit applies two inbound limits, then mints through the library's"
  for: [what, notes]
- id: "inbound-left"
  call: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  fn: "inboundRemaining(uint32)(uint256)"
  args: [30396]
  is: 1000000000000000000000000
  says: "from Stable, 1,000,000 PUMPER may still arrive"
  for: [what, notes]
- id: "rate-limit"
  call: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  fn: "rateLimits(uint32)(uint256,uint256,uint256,uint256)"
  args: [30396]
  is: [0, 1794049895, 1000000000000000000000000, 86400]
  says: "and the rate limit is 1,000,000 PUMPER a day, none of it used"
  for: [what, notes]
- id: "symbol"
  call: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  fn: "symbol()(string)"
  is: "PUMPER"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  fn: "totalSupply()(uint256)"
  is: 650000000000000000000000
  says: "the supply here is 650,000 PUMPER"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  fn: "peers(uint32)(bytes32)"
  args: [30396]
  is: "0x000000000000000000000000ea74b261017269a6f9a68f96aced19739c41a06a"
  says: "a sender is set for Stable, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd86800d5b021f5d79350c2f742bbb1ecc010bf82", 30396]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Stable counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d86800d5b021f5d79350c2f742bbb1ecc010bf8200000000000000000000000000000000000000000000000000000000000076bc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Stable counts with three required verifiers, no optional one"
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
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"]
  is: "0x1840cc7c454d299cf97071a11b4354420c276a11"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d86800d5b021f5d79350c2f742bbb1ecc010bf82000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076bc0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1840cc7c454d299cf97071a11b4354420c276a11"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d86800d5b021f5d79350c2f742bbb1ecc010bf82000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076bc0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-code"
  code: "0x1840cc7c454d299cf97071a11b4354420c276a11"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, notes]
- id: "delegate-threshold"
  call: "0x1840cc7c454d299cf97071a11b4354420c276a11"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 4 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  fn: "owner()(address)"
  is: "0x1840cc7c454d299cf97071a11b4354420c276a11"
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
- id: "delegate-owners"
  call: "0x1840cc7c454d299cf97071a11b4354420c276a11"
  fn: "getOwners()(address[])"
  is: ["0xd0eb56d451e971832d24bd512118b2539f03cd5d", "0x01887756748f9c528cc595b0c12fc6ed14098cc6", "0xd13153fef729b90124ddba38cec0c46965bc10fd", "0x130fdaf0e513f7dbe207113c224ce64e1c4e8940"]
  says: "the owners of that Safe"
  for: [what, evidence-2, notes]
- id: "delegate-owner-1"
  code: "0xd0eb56d451e971832d24bd512118b2539f03cd5d"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x01887756748f9c528cc595b0c12fc6ed14098cc6"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0xd13153fef729b90124ddba38cec0c46965bc10fd"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0x130fdaf0e513f7dbe207113c224ce64e1c4e8940"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "rate-setter"
  source: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  file: "src/oft/PumperOFT.sol"
  line: 30
  has: "function setRateLimits(RateLimitConfig[] calldata _configs) external onlyOwner {"
  says: "the owner sets the rate limit"
  for: [notes]
- id: "inbound-setter"
  source: "0xd86800d5b021f5d79350c2f742bbb1ecc010bf82"
  file: "src/oft/PumperOFT.sol"
  line: 38
  has: "function setInboundLimits(InboundLimitConfig[] calldata _configs) external onlyOwner {"
  says: "the owner sets the inbound limit"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Stable the lockbox holds 99,230,821 PUMPER and pays out up to 1,000,000 a day to whoever sends PUMPER home (its inbound limit)"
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
  note: "tools/verify_card.py, another model, from --prepare: Stable needs five verifier keys (three verifiers), or two keys of the delegate Safe 0x1840cc7c, which can switch the verifiers first; its limits are 1,000,000 PUMPER a day, owner-set."
  claims: "49d08186f2fe3c4377ea0acc1a04a48dd83165543a565773903da2ac3f76b0aa"
related: []
---

## What happens

This LayerZero bridge mints PUMPER when a message from Stable says so. Five forged verifier keys on the route from Stable are enough, or two keys of the delegate Safe 0x1840cc7c, which can switch the verifiers first. Sent home to Stable, they release the 99,230,821 locked there, 1,000,000 a day.

## Evidence

- [Its code](https://etherscan.io/address/0xd86800d5b021f5d79350c2f742bbb1ecc010bf82#code) mints whatever amount a delivered message states.
- [Two keys of the Safe](https://etherscan.io/address/0x1840cc7c454d299cf97071a11b4354420c276a11) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Stable through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 650,000 PUMPER, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Its own `_credit` (PumperOFT.sol lines 53 to 57) applies an inbound limit and a rate limit, both 1,000,000 PUMPER a day from Stable with none used, then mints through the library's; the run minted 650,000. The owner sets both limits.

A sender is set for one chain, Stable. Who can change it: 0x1840cc7c, a Safe that needs 2 of 4 owners, sets the verifiers; its four owners are plain keys (delegate-owners, delegate-owner-1 to 4).

A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the five keys the verifiers need.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 13,535 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x1840cc7c454d299cf97071a11b4354420c276a11
- Sourcify for 0xd86800d5b021f5d79350c2f742bbb1ecc010bf82: verified, name PumperOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Stable is the only chain with a sender; its three verifiers need five keys.
- Fewest keys: five, through Stable (verifiers, quorum-38027580, quorum-589dedbd, quorum-a59ba433); the delegate Safe 0x1840cc7c needs two keys, fewer than that (delegate, switch).
- Guards: the inbound limit and the rate limit are 1,000,000 PUMPER a day each, set by the owner (rate-setter, inbound-setter); the owner Safe needs 2 of 4.
- Where forged PUMPER can go: its lockbox on Stable holds 99,230,821 PUMPER and pays out up to 1,000,000 a day to whoever sends PUMPER home (home); the owner can lower that limit.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the Safe's owners, the limit setters and where forged PUMPER can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
