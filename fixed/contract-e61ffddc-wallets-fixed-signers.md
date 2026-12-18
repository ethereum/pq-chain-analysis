---
id: contract-e61ffddc-wallets-fixed-signers
format: 2
title: Two-owner wallet locks its funds once either owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Every payout needs both fixed owners' ECDSA signatures; nothing can replace an owner who moves to
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  code: bytecode
  code_url: https://etherscan.io/address/0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move any funds out with both owners' signatures, and stop sending funds here, before either owner account
  takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  is: contract
  bytes: 3121
  says: the wallet runs 3,121 bytes of unverified code
  for:
  - notes
- id: spend
  selector: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  fn: spend(address,address,uint256,uint8[],bytes32[],bytes32[])
  says: the code has spend, taking a destination, a token, an amount and signature arrays
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  has: 6000865af1
  says: the recovery call forwards all remaining gas (PUSH1 0 DUP7 GAS CALL)
  for:
  - evidence-1
  - justification
  - what
- id: nonceonly
  bytecode: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  has: '600160035401600381905550'
  says: the storage write in spend is the slot 3 nonce increment; the code has no other SSTORE
  for:
  - justification
  - what
- id: noadd
  selector: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  fn: addOwner(address)
  absent: true
  says: no addOwner
  for:
  - justification
  - what
- id: noremove
  selector: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  fn: removeOwner(address)
  absent: true
  says: no removeOwner
  for:
  - justification
  - what
- id: noreplace
  selector: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  fn: replaceOwner(address,address)
  absent: true
  says: no replaceOwner
  for:
  - justification
  - what
- id: nochange
  selector: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  fn: changeRequirement(uint256)
  absent: true
  says: no changeRequirement
  for:
  - justification
  - what
- id: no1271a
  selector: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: owners
  call: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  fn: getOwners()(address[])
  is:
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  says: the wallet has two owners
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: required
  call: '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  fn: getRequired()(uint256)
  is: 2
  says: both owners must sign
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: o0
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: owner 1 has no code
  for:
  - evidence-2
  - whose
- id: o1
  code: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: empty
  says: owner 2 has no code
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b'
  is: 1000
  says: the wallet holds 0.001 USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-e61ffddc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified two-owner wallet: every payout needs ECDSA signatures from both fixed owners (exactly
    two distinct isOwner entries); no function changes the owners or the count, and there is no ERC-1271 path. Re-rated
    from HIGH to INFORMATIONAL (PQ-17, migration notice): funds lock once either owner moves its account to real
    code; the recovery gets all remaining gas, so nothing breaks by itself. It holds 0.001 USDT and no ETH, and
    one payout has gone through. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The disassembly checks show a two-owner wallet needing both ECDSA signatures, with fixed owners, no ERC-1271 path and an all-gas recovery; the owners have no code, so it is a migration notice (INFORMATIONAL, PQ-17). Holdings match the reads."
  claims: "e730e69f342d5eb907d4357561252d6e712fd07e50aee1f748e87523646da88d"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the two fixed owners lose; an owner sends spend (open to any caller) and first calls each migrated owner's wallet so it vouches; the 2,300-gas ETH transfer goes to the destination the owners sign, so they can name an address without code."
related: []
---

## What happens

This wallet pays out ETH or tokens only when both of its two fixed owners sign with ECDSA, and no function changes the owners or the count. If either owner's account takes real code, no payout can pass; an EIP-7702 delegation keeps working. It holds 0.001 USDT and no ETH.

## Evidence

- [spend](https://etherscan.io/address/0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b#code) recovers each signature with ecrecover and needs two distinct owners; the code never reads the caller.
- [getOwners and getRequired](https://etherscan.io/address/0xe61ffddc3406e20f79d4452cea1a22cec0f49b8b#code) return two owner accounts without code and a requirement of 2.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. spend(address destination, address erc20, uint256 value, uint8[] vs, bytes32[] rs, bytes32[] ss), selector 0x98ad68a7, runs a check (at 0x833) that requires the three arrays to have equal length, at most the owner count (slot 1 = 2) and at least required (slot 2 = 2) entries. Each signature is recovered by a CALL to precompile 1 forwarding all gas (PUSH1 0 DUP7 GAS CALL at 0x978), and the recovered addresses must be distinct owners in the isOwner mapping (slot 0, check at 0xad8). On success the spend nonce (slot 3) is incremented and the wallet sends ETH with a 2,300-gas transfer when erc20 is zero, else calls the token's transfer after a balanceOf check. The code has no CALLER, ORIGIN or DELEGATECALL opcode, and the byte 0x55 (SSTORE) occurs only twice, both in the slot 3 nonce increment, so owners and required are fixed since deployment. Both owners are accounts with no code and nonce 0: keys that sign off-chain and have never sent a transaction, presumed live. getSpendNonce returns 1: one payout has gone through. Under EIP-8151, an owner whose account takes real code no longer recovers, and with 2 of 2 required no payout can pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the call forwards all remaining gas (GAS opcode before CALL), so the higher price breaks nothing by itself.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a direct call by an owner instead of a signature: the code has no CALLER or ORIGIN opcode.
- Ruled out: a way to replace an owner or lower the requirement: no owner-management selector is in the code, and the only storage writes are the nonce increments.
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL and the proxy slots are empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
