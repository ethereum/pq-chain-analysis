---
id: contract-2a51f3e4-wallets-fixed-signers
format: 2
title: Four-owner wallet locks once two of its owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; with one moved, the other three can still sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510#code
  copies: 2
  family: 8d0074db7056d824c2d26954d21075e2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep at least three owners off real code, or move what the wallet controls to one whose owners can change,
  first.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  has: 6080604052600436106100a05760003560e01c806385b2566a1161006457806385b2566a14610178578063a0e67e2b146101a1578063b7d5e564146101cc578063c6a2a9f1146101f5578063d74f8edd14610220578063da1a35d51461024b576100a7565b806301173672146100a95780631398a5f6146100d2578063380eb9cf146100fd5780633bee9e57146101265780635c0ef14e1461014f57
  says: the dispatcher lists eleven functions; none sets owners
  for:
  - what
- id: caller
  bytecode: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  has: 3373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1661038257
  says: the caller must be flagged as an owner
  for:
  - evidence-1
  - what
- id: counts
  bytecode: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  has: 5b6001805490508451111561107e57600080fd5b6002548451101561108e57600080fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  has: 6020604051602081039080840390855afa15
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  has: 5260200190815260200160002060009054906101000a900460ff1661141e57
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  has: 73ffffffffffffffffffffffffffffffffffffffff1614156114e8576000
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  has: 5b6003819055
  says: the signed calls write the nonce in slot 3
  for:
  - action
  - what
- id: no1271a
  bytecode: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: owners
  call: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  fn: getOwners()(address[])
  is:
  - '0x997a85c2db84d778303609b41dfdff017e2ebfc1'
  - '0x7d6d44875dd763e15288e6b001aef14527b3b068'
  - '0x0f3f6a49133eaef78512fd9f89d8a799e0e9eee3'
  - '0x58eea824573473eca7315ad5507c1d78dc8c594a'
  says: the wallet has four owners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: req
  call: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  fn: getRequired()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  fn: getSpendNonce()(uint256)
  is: 0
  says: the wallet has never completed a signed call
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: c0
  code: '0x997a85c2db84d778303609b41dfdff017e2ebfc1'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - justification
- id: c1
  code: '0x7d6d44875dd763e15288e6b001aef14527b3b068'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - justification
- id: c2
  code: '0x0f3f6a49133eaef78512fd9f89d8a799e0e9eee3'
  is: empty
  says: owner 3 has no code
  for:
  - evidence-2
  - justification
- id: c3
  code: '0x58eea824573473eca7315ad5507c1d78dc8c594a'
  is: empty
  says: owner 4 has no code
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-2a51f3e4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17: 3-of-4 owners fixed (all writes go to the nonce slot), breaks only
    if owners migrate. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ECDSA-only recovery of 3 distinct stored owners of 4 plus owner caller; the six SSTOREs all write slot 3 and there is no DELEGATECALL, so the owners are fixed"
  claims: "870e20f166b2c359c450e2ad3e132cc3d0c52b0368077c0e77a28e57ff2aaae9"
related: []
---

## What happens

This wallet acts only on ECDSA signatures of three of its four fixed owners, sent by an owner. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. Two such owners lock it. It holds nothing and has made no signed call.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510#code) recovers each signature with ecrecover and needs three distinct stored owners and an owner as caller.
- [Its four owners](https://etherscan.io/address/0x2a51f3e46e3cce59fc50d3adc96af5e5a0ddc510) have no real code yet, and its signed-call counter is zero.

## Reviewer notes

### Mechanism

Unverified Ownbit-style multisig, read from the disassembly. The dispatcher lists eleven functions. The six signed ones (0x85b2566a an ETH spend, 0x01173672 an ERC-20 transfer, 0xb7d5e564 a call with ETH and data, and 0x380eb9cf, 0x3bee9e57, 0x5c0ef14e, which call revokeRole, mint and grantRole on an address given as argument) first refuse the wallet itself as target, then require isOwner[msg.sender] (slot 0 mapping, error 'Must be a linked account'), then the shared check at 0x104d: the v, r and s arrays have equal length, the count is at most the owner count (slot 1, 4) and at least the required count (slot 2, 3), each signature over an eth_sign-prefixed hash is recovered by the precompile with all remaining gas, and every recovered address must be flagged in the owner mapping and differ from the others. The caller is not counted as a signer. The only SSTOREs (six, one per signed function) write the spend nonce in slot 3; there is no DELEGATECALL, so owners and the required count cannot change. With one owner on real code the other three still reach the threshold; with two, nobody can.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a way to change owners or the threshold: all six SSTOREs write slot 3 (the nonce) and the code has no DELEGATECALL.
- Ruled out: a direct path without signatures: the caller check is in addition to the signature count, never instead of it.
- Ruled out: owners already with real code: all four owner addresses have empty code at the block.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS.

### Questions

- Does any contract give this wallet a role or minter right that its grantRole, revokeRole or mint calls would use? Only event logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
