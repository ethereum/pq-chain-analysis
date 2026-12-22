---
id: contract-7ded4668-wallets-fixed-signers
format: 2
title: Two-of-two fixed-owner wallet stops spending once an owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; before that, both owners can sign ETH out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  code: bytecode
  code_url: https://etherscan.io/address/0x7ded4668f444ce644934310153749ed4aef1ad3e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before either owner moves its account to real code, have both owners sign out any ETH the wallet holds.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: 608060405260043610610078576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd1461032957
  says: the dispatcher lists six functions; only spend changes state, and none sets owners
  for:
  - what
- id: spendsel
  selector: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  fn: spend(address,address,uint256,uint8[],bytes32[],bytes32[])
  says: spend is in the dispatcher
  for:
  - what
- id: reqc
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: 60018054905087511115151561082657600080fd5b60025487511015151561083857600080fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: 60206040516020810390808403906000865af1158015610944573d6000803e3d6000fd
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: 60009054906101000a900460ff161515610b2357600080fd
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: 73ffffffffffffffffffffffffffffffffffffffff161415610b9757600080fd
  says: a recovered address equal to an earlier one is rejected
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: '6001600354016003819055'
  says: the spend increments the nonce in slot 3
  for:
  - what
- id: ethpath
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: 5b60008573ffffffffffffffffffffffffffffffffffffffff16141561047e57833073ffffffffffffffffffffffffffffffffffffffff1631101515156103a357600080fd
  says: with a zero token address the spend pays ETH, up to the wallet's balance
  for:
  - action
  - what
- id: ethsend
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: 6108fc859081150290604051600060405180830381858888f1
  says: the ETH is sent to the destination with transfer
  for:
  - action
  - what
- id: owners
  call: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  fn: getOwners()(address[])
  is:
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  says: the wallet has two owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: req
  call: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spends
  call: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  fn: getSpendNonce()(uint256)
  is: 0
  says: no signed spend has run
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  is: 10000
  says: the wallet holds 0.01 USDT
  for:
  - notes
- id: usdtstuck
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - 10000
  from: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  reverts: true
  says: the wallet's token path, transferFrom from itself, reverts for its USDT
  for:
  - notes
- id: no1271a
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x7ded4668f444ce644934310153749ed4aef1ad3e'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: c0
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: empty
  says: owner 2 has no code
  for:
  - action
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
- who: r-7ded4668, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-2 wallet (bytecode): spend needs ECDSA signatures of both fixed, distinct owners,
    the only storage write is the nonce, no ERC-1271; a recovery that returns nothing reads as address 0, not an
    owner. Locks once either owner has real code: migration notice PQ-17 INFORMATIONAL, funds-locked, re-rated from
    HIGH. No ETH, never spent; owners have no code and are presumed live. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks: 2-of-2 distinct fixed owners recovered with all gas, only the nonce written, no 1271"
  claims: "6d9788c4439912d8cee6c71794c07720123f2ff2f2ac5d3b72e8a8e20bcc758d"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet spends only on ECDSA signatures of both its owners, and no function can change them. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. It holds no ETH and has never spent; ETH sent to it after an owner moves is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x7ded4668f444ce644934310153749ed4aef1ad3e#code) recovers each signature with ecrecover and requires two distinct stored owners, as getRequired says.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code (Solidity 0.4), read from the disassembly. The dispatcher lists six functions; the only state-changing one is spend(address destination, address erc20, uint256 value, uint8[] vs, bytes32[] rs, bytes32[] ss), 0x98ad68a7. It requires the v, r and s arrays to have equal length, the signature count to be at most the owner count (slot 1, 2) and at least the required count (slot 2, 2), builds an eth_sign hash over the nonce (slot 3), this address, the destination and the value, recovers each signature with the precompile at address 1 forwarding all remaining gas, and requires every recovered address to be flagged in the owner mapping (slot 0) and to differ from the earlier ones. It then increments the nonce in slot 3 (the only SSTOREs, at 0x3c6 and 0x4a1) and either sends ETH to the destination with transfer (erc20 zero) or calls erc20.transferFrom(this, destination, value). The fallback accepts ETH and only logs it. getOwners returns two owners, getRequired 2, getSpendNonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a direct path for an owner: the disassembly has no CALLER opcode, so the caller never counts as an owner.
- Ruled out: a way to replace owners or the required count: the only two SSTOREs write the nonce in slot 3; no DELEGATECALL, CALLCODE, CREATE or SELFDESTRUCT in the disassembly.
- Ruled out: owners already with code: both owners are empty accounts with nonce 0 at the block, presumed live.
- Ruled out: tokens as funds at stake: the wallet holds 0.01 USDT (10000 units), but its token path calls USDT transferFrom from itself without an allowance (allowance to itself is 0), which reverts at the block; those cents cannot leave today, whatever the owners do.
- Ruled out: a gas finding: the recovery forwards all remaining gas (GAS before CALL), and no replay or real spend exists (nonce 0, no transactions in 90 days).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
