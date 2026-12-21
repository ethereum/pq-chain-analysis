---
id: contract-68e95d48-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if two of its three fixed owners move to real code; until then two owners can sign funds
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  code: bytecode
  code_url: https://etherscan.io/address/0x68e95d48f6983d0620c280162d2a8234fa608acd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign any funds out to a wallet whose
  owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  has: 60806040526004361061007f5760003560e01c8063a0e67e2b1161004e578063a0e67e2b1461014e578063b7d5e56414610170578063c6a2a9f114610190578063d74f8edd146101a557600080fd5b806301173672146100ca5780631398a5f6146100ea578063159648621461010e57806385b2566a1461012e57600080fd5b
  says: the dispatcher lists eight functions; none sets owners
  for:
  - what
- id: req
  bytecode: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  has: 5b60015486111561085657600080fd5b60025486101561086557600080fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  has: 5b6020604051602081039080840390855afa15801561098557
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: isown
  bytecode: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  has: 6001600160a01b031682528101919091526040016000205460ff16610c9e57
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  has: 6001600160a01b031603610cfe57
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: nonce
  bytecode: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  has: 5b600354610276906001611310565b600355
  says: a spend increments the nonce in slot 3
  for:
  - justification
  - what
- id: spent
  storage: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the wallet has made five signed spends
  for:
  - justification
- id: recv
  bytecode: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  has: 366100c55734156100c357604080513381523460208201527f5af8184bef8e4b45eb9f6ed7734d04da38ced226495548f46e0c8ff8d7d9a524910160405180910390a15b00
  says: the caller is read in the receive path only to log a deposit
  for:
  - what
- id: no1271a
  bytecode: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: owners
  call: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  fn: getOwners()(address[])
  is:
  - '0x8bdd2ed8e5b29d281fcf14f3069e1760dbb491db'
  - '0x62b843d52323cd5b250ca862c1a42f3f5d5d5957'
  - '0x612a3ddf05f6489d755489ccae85221c2f08837a'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: required
  call: '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  fn: getRequired()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x68e95d48f6983d0620c280162d2a8234fa608acd'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: c0
  code: '0x8bdd2ed8e5b29d281fcf14f3069e1760dbb491db'
  is: empty
  says: owner 1 has no code
  for:
  - action
- id: c1
  code: '0x62b843d52323cd5b250ca862c1a42f3f5d5d5957'
  is: empty
  says: owner 2 has no code
  for:
  - action
- id: c2
  code: '0x612a3ddf05f6489d755489ccae85221c2f08837a'
  is: empty
  says: owner 3 has no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-68e95d48, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17: 2-of-3 owners fixed (all writes go to the nonce slot), breaks only
    if owners migrate. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 fixed ECDSA owners: checks show threshold, ecrecover, owner/distinct tests, no 1271; disassembly shows the only 4 SSTOREs write slot 3, no DELEGATECALL; owners have no code"
  claims: "93fb6d29c3fa22492b335920b8af2a788d17fb50eb6761225d85a20cb39a3c56"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

It spends ETH and tokens only on ECDSA signatures of two of its three owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two do, anything it gets is locked. It holds no ETH.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x68e95d48f6983d0620c280162d2a8234fa608acd#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is two.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code, read from the disassembly. The dispatcher lists eight functions: getOwners, getRequired, getSpendNonce, MAX_OWNER_COUNT, spend (0x85b2566a), spendERC20 (0x01173672), spendAny (0xb7d5e564) and an unnamed 0x15964862 that pulls tokens with transferFrom and then calls redemption(address,uint256) on a contract named in the call. All four spending functions call one check (0x82d): equal v, r, s array lengths, signature count at most the owner count (slot 1) and at least the required count (slot 2, 2 at the block); each signature is recovered by the precompile (address 1) with all remaining gas; every recovered address must be flagged in the owner mapping (slot 0) and all must differ. Each spending function then increments the spend nonce (slot 3, 5 at the block). The only SSTOREs in the runtime write slot 3; there is no DELEGATECALL and no owner setter. CALLER is read only in the receive event and in the metadata. The three owners are accounts without code and with nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a direct path for an owner: CALLER appears only in the receive event, never in the spend checks.
- Ruled out: a way to replace owners or the required count: the four SSTOREs all write the nonce in slot 3; no DELEGATECALL opcode.
- Ruled out: a fixed gas amount: the precompile is called with all remaining gas (GAS before STATICCALL).
- Ruled out: owners already with code: all three owners have no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
