---
id: contract-4a854981-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a85498143667baaee7d829374a0762ca4b84898'
  code: bytecode
  code_url: https://etherscan.io/address/0x4a85498143667baaee7d829374a0762ca4b84898#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign this wallet's funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: spend
  selector: '0x4a85498143667baaee7d829374a0762ca4b84898'
  fn: spend(address,uint256,uint8[],bytes32[],bytes32[])
  says: spend is in the dispatcher
  for:
  - what
- id: spenderc20
  selector: '0x4a85498143667baaee7d829374a0762ca4b84898'
  fn: spendERC20(address,address,uint256,uint8[],bytes32[],bytes32[])
  says: spendERC20 is in the dispatcher
  for:
  - what
- id: spendany
  selector: '0x4a85498143667baaee7d829374a0762ca4b84898'
  fn: spendAny(address,uint256,uint8[],bytes32[],bytes32[],bytes)
  says: spendAny is in the dispatcher
  for:
  - what
- id: reqc
  bytecode: '0x4a85498143667baaee7d829374a0762ca4b84898'
  has: 5b600180549050875111151515610efc57600080fd5b600254875110151515610f0e57600080fd
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x4a85498143667baaee7d829374a0762ca4b84898'
  has: 6000865af115
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x4a85498143667baaee7d829374a0762ca4b84898'
  has: 60002060009054906101000a900460ff16151561127157
  says: each recovered address must be flagged as an owner in the slot-0 mapping
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0x4a85498143667baaee7d829374a0762ca4b84898'
  has: 14156112e957
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: nonce3
  bytecode: '0x4a85498143667baaee7d829374a0762ca4b84898'
  has: '600160035401600381905550'
  says: a spend increments the nonce in slot 3, the code's only kind of storage write
  for:
  - what
- id: no1271a
  bytecode: '0x4a85498143667baaee7d829374a0762ca4b84898'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x4a85498143667baaee7d829374a0762ca4b84898'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: owners
  call: '0x4a85498143667baaee7d829374a0762ca4b84898'
  fn: getOwners()(address[])
  is:
  - '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  - '0x5bba11e3748e30851742221520481e957be7e472'
  - '0xdbabb0998c151d63bb4c085cdd2fe8207e26bd07'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
  - whose
- id: req
  call: '0x4a85498143667baaee7d829374a0762ca4b84898'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spends
  call: '0x4a85498143667baaee7d829374a0762ca4b84898'
  fn: getSpendNonce()(uint256)
  is: 6
  says: six signed spends have gone through
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4a85498143667baaee7d829374a0762ca4b84898'
  is: 86931
  says: the wallet holds 0.087 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4a85498143667baaee7d829374a0762ca4b84898'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: c0
  code: '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
  - whose
- id: c1
  code: '0x5bba11e3748e30851742221520481e957be7e472'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
  - whose
- id: c2
  code: '0xdbabb0998c151d63bb4c085cdd2fe8207e26bd07'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-4a854981, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (bytecode only): three owners fixed (the only storage write is the slot-3
    nonce), no delegatecall, no ERC-1271, recovery forwards all gas. Holds 0.087 USDT; six signed spends, none in
    90 days. Locks only once two owners move their accounts to real code: migration notice (PQ-17, INFORMATIONAL,
    funds-locked), re-rated from the study''s HIGH; spendERC20 and spendAny give the exit the action names. Refuter
    agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show 2-of-3 fixed owners recovered with all gas, only the nonce written, no 1271; the spend exit exists"
  claims: "fc68a8b96eb9112c55c93b78563d12bdc66846d1756c1e2ebcafa2d28c8fddf9"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet spends only on ECDSA signatures of two of its three owners, which no function can change. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. Once two owners take real code, the 0.087 USDT it holds is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x4a85498143667baaee7d829374a0762ca4b84898#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is two.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The dispatcher lists seven functions: spend, spendERC20, spendAny, getOwners, getRequired, getSpendNonce and MAX_OWNER_COUNT (9). Each spend function jumps to one validator (0x0ec0) that requires the v, r and s arrays to have equal length, the signature count to be at most the owner count (slot 1) and at least the required count (slot 2, 2 at the block), hashes the spend with the nonce in slot 3, recovers each signature with a call to the precompile that forwards all remaining gas (GAS CALL), and requires every recovered address to be flagged in the owner mapping (slot 0) and all recovered addresses to differ. The runtime has three SSTOREs, each the same slot-3 nonce increment after validation; nothing writes slots 0, 1 or 2 after deployment, so owners and threshold are fixed. The nonce is 6 at the block: six signed spends went through. Under EIP-8151 an owner whose account has real code recovers to nothing, so it no longer counts; with two such owners the threshold of two cannot be met and nothing moves the funds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a direct path for an owner: CALLER appears once, at offset 0xae, in the event for received ETH, never in the spend checks.
- Ruled out: a way to replace owners or the threshold: the only three SSTOREs write the slot-3 nonce; the tool found no DELEGATECALL and no upgrade selector.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS, so EIP-8151's higher price breaks nothing by itself; the dossier lists no replays.
- Ruled out: owners already with real code: all three owners are empty accounts at the block; owner 0x5bba11e3 has never sent a transaction and is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
