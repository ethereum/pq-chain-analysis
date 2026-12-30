---
id: contract-b9feaf34-withdrawal-signer
format: 2
title: "One forged key withdraws the USDC in this players' pool"
status: confirmed
severity: LOW
justification: "One forged key books the whole pool out within a day; the owner can cancel that, switch the key off and pay out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb9feaf34577b898cf5e48ad5d4b211b72e857b23#code
  proxy_of: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
value:
  usd: 41673
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Set the signer to an unusable address and pay the players with the owner's emergency withdrawal."
evidence_level: executed
checks:
- id: signer
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  fn: signer()(address)
  is: '0xf45d0520e8593be50a43c29916be40e43d2078a1'
  says: the pool stores one signer, 0xf45d...78a1
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0xf45d0520e8593be50a43c29916be40e43d2078a1'
  is: empty
  says: the signer is a plain account today
  for:
  - notes
- id: initiate-selector
  bytecode: '0x0b8626ca7fa6befbe493cffb1eda528741fdef64'
  has: 631ecc0164
  says: the logic has the signed withdrawal entry 0x1ecc0164
  for:
  - what
- id: set-signer-owner
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2cb083d315844f0b05d472094d1ed31fb0dae478'
  is: 0x
  says: the owner can call setSigner
  for:
  - evidence-3
  - justification
  - action
- id: set-signer-other
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4fb0bdf955968bbcfa3f2ec9602ed7bbe6f5d5bb'
  reverts_with: '0x82b42900'
  says: anyone else is refused
  for:
  - evidence-3
- id: owner
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  fn: owner()(address)
  is: '0x2cb083d315844f0b05d472094d1ed31fb0dae478'
  says: the owner is 0x2cb0...e478
  for:
  - evidence-3
- id: upgrade-owner
  call: '0xb9feaf34577b898cf5e48ad5d4b211b72e857b23'
  data: '0x4f1ef2860000000000000000000000000b8626ca7fa6befbe493cffb1eda528741fdef6400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2cb083d315844f0b05d472094d1ed31fb0dae478'
  is: 0x
  says: the owner can upgrade the proxy (upgradeToAndCall runs)
  for:
  - notes
- id: delay
  call: "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23"
  fn: withdrawalDelay()(uint256)
  is: 86400
  says: "a withdrawal is paid after a day"
  for: [what, justification]
- id: paid-next-day
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000004620000775f395f5f620000045f5f73b9feaf34577b898cf5e48ad5d4b211b72e857b235af16200003b573d5f5f3e3d5ffd5b620000246200007b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff3c5b6aa2f70a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23":
      stateDiff:
        "0xe018f2d356fcd07bfedeb64480276375816ca5dc01b40e84cb45bba583d46d02": "0x00000000000000000000000000000000000000000000000000000009b46fb34b"
        "0xe018f2d356fcd07bfedeb64480276375816ca5dc01b40e84cb45bba583d46d03": "0x00000000000000000000000000000000000000000000000000000009b46fb34b"
        "0xe018f2d356fcd07bfedeb64480276375816ca5dc01b40e84cb45bba583d46d07": "0x000000000000000000000000000000000000000000000000000000006b31b3da"
  is: "0x00000000000000000000000000000000000000000000000000000009b46fb34b"
  says: "the same record a day later is paid out in full"
  for: [what, evidence-2, justification]
- id: cancel
  call: "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23"
  data: "0x3e0db86900000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
  override:
    "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23":
      stateDiff:
        "0xe018f2d356fcd07bfedeb64480276375816ca5dc01b40e84cb45bba583d46d02": "0x00000000000000000000000000000000000000000000000000000009b46fb34b"
        "0xe018f2d356fcd07bfedeb64480276375816ca5dc01b40e84cb45bba583d46d03": "0x00000000000000000000000000000000000000000000000000000009b46fb34b"
        "0xe018f2d356fcd07bfedeb64480276375816ca5dc01b40e84cb45bba583d46d07": "0x000000000000000000000000000000000000000000000000000000006b31b3da"
  is: "0x"
  says: "the owner can cancel that pending withdrawal"
  for: [evidence-3, justification]
- id: switch-off
  call: "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
  is: "0x"
  says: "the owner can point the signer at an address nobody has a key for"
  for: [justification, action, evidence-3]
- id: owner-exit
  call: "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23"
  data: "0x9e62679900000000000000000000000000000000000000000000000000000000000a77b000000000000000000000000000000000000000000000000000000009b46fb34b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000046d6f766500000000000000000000000000000000000000000000000000000000"
  from: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
  is: "0x"
  says: "the owner withdraws the USDC without a signature"
  for: [justification, action, evidence-3]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xb9feaf34577b898cf5e48ad5d4b211b72e857b23"]
  is: 41681924939
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000104620000775f395f5f620001045f5f73b9feaf34577b898cf5e48ad5d4b211b72e857b235af16200003b573d5f5f3e3d5ffd5b620000246200017b5f3960205f620000245f5f73b9feaf34577b898cf5e48ad5d4b211b72e857b235af162000072573d5f5f3e3d5ffd5b60205ff31ecc016400000000000000000000000000000000000000000000000000000009b46fb34b000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041acbba068022bd9bb1019487d0ac9d3ad03d103b5368aacd4d4159085ec18b69846183c7dbcad0a5297013a7083c5b3264c11ded9aaf077d98a9cf92791e2365e1b000000000000000000000000000000000000000000000000000000000000000964c95b00000000000000000000000000000000000000000000000000000000000a77ac"
    "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23":
      stateDiff:
        "0x00000000000000000000000000000000000000000000000b5ee1db3fb62099df": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  is: "0x00000000000000000000000000000000000000000000000000000009b46fb34b"
  says: "with a test key as signer, its signature books the pool's whole USDC out to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000104620000775f395f5f620001045f5f73b9feaf34577b898cf5e48ad5d4b211b72e857b235af16200003b573d5f5f3e3d5ffd5b620000246200017b5f3960205f620000245f5f73b9feaf34577b898cf5e48ad5d4b211b72e857b235af162000072573d5f5f3e3d5ffd5b60205ff31ecc016400000000000000000000000000000000000000000000000000000009b46fb34b000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041295985d2949fae39b3d23cd4f2601bad5b2cf75fb19d625fe1950b783a0ddb5429e29972a12bee4b57b6bf566049a22f6a5467baba2c582608704d4a8a2d389b1b000000000000000000000000000000000000000000000000000000000000000964c95b00000000000000000000000000000000000000000000000000000000000a77ac"
    "0xb9feaf34577b898cf5e48ad5d4b211b72e857b23":
      stateDiff:
        "0x00000000000000000000000000000000000000000000000b5ee1db3fb62099df": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000104620000775f395f5f620001045f5f73b9feaf34577b898cf5e48ad5d4b211b72e857b235af16200003b573d5f5f3e3d5ffd5b620000246200017b5f3960205f620000245f5f73b9feaf34577b898cf5e48ad5d4b211b72e857b235af162000072573d5f5f3e3d5ffd5b60205ff31ecc016400000000000000000000000000000000000000000000000000000009b46fb34b000000000000000000000000000000000000000000000000000000006b33136b000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041acbba068022bd9bb1019487d0ac9d3ad03d103b5368aacd4d4159085ec18b69846183c7dbcad0a5297013a7083c5b3264c11ded9aaf077d98a9cf92791e2365e1b000000000000000000000000000000000000000000000000000000000000000964c95b00000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
- id: off-then-out
  call: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
  data: "0x00000000"
  override:
    "0x2cb083d315844f0b05d472094d1ed31fb0dae478":
      code: "0x62000024620000a75f395f5f620000245f5f73b9feaf34577b898cf5e48ad5d4b211b72e857b235af162000035573d5f5f3e3d5ffd5b620000a4620000cb5f395f5f620000a45f5f73b9feaf34577b898cf5e48ad5d4b211b72e857b235af16200006b573d5f5f3e3d5ffd5b620000246200016f5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a2573d5f5f3e3d5ffd5b60205ff36c19e783000000000000000000000000000000000000000000000000000000000000dead9e62679900000000000000000000000000000000000000000000000000000000000a77b000000000000000000000000000000000000000000000000000000009b46fb34b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000046d6f76650000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77b0"
  is: "0x00000000000000000000000000000000000000000000000000000009b46fb34b"
  says: "after the owner switches the signer off, it still pays all the USDC out"
  for: [justification, action, notes]
- id: owner-live
  nonce: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
  min: 6
  says: "the owner is a live account, 6 transactions sent"
  for: [notes, action]
- id: deposit
  selector: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  fn: deposit(uint256)
  says: "any player pays in through deposit"
  for: [whose]
- id: deposit-for
  selector: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  fn: depositFor(address,uint256)
  says: "and for another player through depositFor"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW holds on one operator's setting: the owner calls setSigner, `switch-off` and `off-then-out` run from its address, others are refused; owner is live (6 txs). `whose: users`: deposit selectors."
  claims: "bafe8566eeba481d9c3e43d8e77efc7d62d407112144d3ec26aef5193deefa2b"
related: [contract-b9feaf34-rotate-signer-before-migrating]
---

## What happens

This pool holds players' USDC. A withdrawal of any amount starts with one key's ECDSA signature and is paid a day later. A quantum attacker who recovers that key books out all 41,682 USDC.

## Evidence

- [The withdrawal request](https://etherscan.io/address/0xb9feaf34577b898cf5e48ad5d4b211b72e857b23#code) compares the recovered address with one stored signer. It checks no balance of the caller.
- In a simulation, a test key as signer books all 41,681 USDC of [the pool](https://etherscan.io/address/0xb9feaf34577b898cf5e48ad5d4b211b72e857b23) out to an account that never paid in; another key is refused.
- The [owner](https://etherscan.io/address/0x2cb083d315844f0b05d472094d1ed31fb0dae478) can cancel a request, replace the signer and withdraw the USDC without a signature.

## Reviewer notes

### Mechanism

Unverified implementation behind a proxy. 0x1ecc0164 takes an amount, a deadline, a nonce and a signature, compares the recovered address with signer() and records the caller's pending withdrawal. finalizeWithdrawal pays it after withdrawalDelay, 86,400 seconds. A second run starts from the record the forged request writes, a day older, and finalizeWithdrawal pays all of it.

The pool keeps no balance per player on chain, so the signature alone decides the amount. cancelWithdrawal, setSigner and emergencyWithdraw answer to the owner: one operator's setting, LOW. The owner can also upgrade the pool.

### Checks

- eth_getCode at block 26,732,540: 118 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x0b8626ca7fa6befbe493cffb1eda528741fdef64
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: 0x2cb083d315844f0b05d472094d1ed31fb0dae478
- Sourcify for 0xb9feaf34577b898cf5e48ad5d4b211b72e857b23: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x0b8626ca7fa6befbe493cffb1eda528741fdef64: not verified
- value at block 26,732,540: 0.00 ETH + 1 priced token = $41,673

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the census's point on #6511, checked here too: ran the switch and the withdrawal in one sequence; LOW holds.
