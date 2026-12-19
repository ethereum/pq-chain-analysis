---
id: contract-f9162a5e-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder who moves its account to real code; approve still sets the same allowance
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  code: bytecode
  code_url: https://etherscan.io/address/0xf9162a5e5587872e10f7d93fdcef43741eb39a34#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf2c5b09a44b0d34196406349a6db4eedecb33c9d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops for accounts with real code and that approve keeps working; no change is
  needed.
evidence_level: bytecode
checks:
- id: code
  code: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  is: contract
  bytes: 10559
  says: the runtime read here (10,559 bytes) is the code at the address
  for:
  - what
- id: sel-permit
  selector: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the dispatcher has permit
  for:
  - what
- id: sel-approve
  selector: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  fn: approve(address,uint256)
  says: the dispatcher has approve
  for:
  - what
- id: bc-typehash
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit struct (PERMIT_TYPEHASH pushed at 0xa6b)
  for:
  - what
- id: bc-expired
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 5b83421115610a6857
  says: permit compares block.timestamp with the deadline argument before anything else (0xa23)
  for:
  - what
- id: bc-ecrec
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 5b600060018888888860405160008152602001604052604051611644949392919061286c565b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile 0x01 with all remaining gas (0x161f-0x1655)
  for:
  - evidence-1
  - what
- id: bc-cmp
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610b5457808a6040517f4b800e46
  says: the recovered address must equal the owner argument, else permit reverts with ERC2612InvalidSigner (0x4b800e46)
  for:
  - evidence-1
  - justification
  - what
- id: bc-after
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 5b610b5f8a8a8a610ca856
  says: after the match permit calls the internal approve at 0xca8 with owner, spender and value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bc-twin
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 5b6000806104b7610ca0565b90506104c4818585610ca856
  says: approve takes msg.sender (0xca0) and calls the same internal approve at 0xca8
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector does not appear in the code
  for:
  - action
  - evidence-2
  - what
- id: no1271shift
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 0b135d3f
  absent: true
  says: the one-bit-shifted form of the ERC-1271 selector does not appear either
  for:
  - evidence-2
  - what
- id: no1271legacy
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector does not appear
  for:
  - evidence-2
  - what
- id: supply
  call: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  fn: totalSupply()(uint256)
  args: []
  is: '15592958252377369416024264'
  says: the token has 15,592,958 tokens of supply at the block, so it is in use and holders' allowances are at stake
  for:
  - what
- id: bc-inner
  bytecode: '0xf9162a5e5587872e10f7d93fdcef43741eb39a34'
  has: 5b600073ffffffffffffffffffffffffffffffffffffffff168473ffffffffffffffffffffffffffffffffffffffff16036111e85760006040517fe602df050000000000000000000000000000000000000000000000000000000081526004016111df9190612055565b60405180910390fd5b600073ffffffffffffffffffffffffffffffffffffffff168373ffffffffffffffffffffffffffffffffffffffff160361125a5760006040517f94280d620000000000000000000000000000000000000000000000000000000081526004016112519190612055565b60405180910390fd5b81600160008673ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060008573ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020819055508015611347578273ffffffffffffffffffffffffffffffffffffffff168473ffffffffffffffffffffffffffffffffffffffff167f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b9258460405161133e9190611d96565b60405180910390a35b5050505056
  says: the internal approve both share checks for zero addresses, stores the allowance, logs Approval, and reads
    no flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9162a5e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders whose accounts take real
    code lose permit; approve still works. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit's ecrecover must equal owner (bc-cmp), then the same internal approve as approve (bc-after, bc-twin); no ERC-1271 selector in the code"
  claims: "0dde0e96af7ecb3a83ddffc8b1536aa58dbaedaaeddaa595ab8e9f95a8f00025"
related: []
---

## What happens

Holders set allowances by an ECDSA-signed permit or by calling approve. Permit requires the recovered address to be the holder and never asks the holder's account. Permit checks a deadline, a nonce and the signature, and no switch. A holder whose account takes real code loses it and keeps approve.

## Evidence

- [Runtime code](https://etherscan.io/address/0xf9162a5e5587872e10f7d93fdcef43741eb39a34#code): permit recovers the signer with ecrecover, requires it to be the owner, then approves as approve does.
- [The code](https://etherscan.io/address/0xf9162a5e5587872e10f7d93fdcef43741eb39a34#code) has no ERC-1271 selector, so a holder with real code is never asked.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) reverts with ERC2612ExpiredSignature when block.timestamp is past the deadline argument (0xa23), hashes the permit struct with the PERMIT_TYPEHASH and the owner's next nonce (0xa6b, nonce use at 0x10bc), builds the EIP-712 digest (0x159e), and recovers with ECDSA tryRecover: s-bound check, then STATICCALL to 0x01 with all gas (0x161f-0x1655). The recovered address must equal the owner argument, else ERC2612InvalidSigner (0xae3); then it calls the same internal approve (0xca8 -> 0x1176: zero-address checks, allowance SSTORE, Approval log) that approve (0x095ea7b3, 0x4ac) calls with msg.sender. Guards on the signed path: the deadline (an argument), the per-owner nonce, the signature. The internal approve reads no flag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e, its one-bit-shifted form 0x0b135d3f, nor the legacy 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to 0x01 forwards GAS (0x1654).
- Ruled out: a dormant path: the guards are the deadline argument, the per-owner nonce and the signature; the shared internal approve reads no storage flag, so nothing pauses permit.
- Ruled out: an implementation used only by others: the address is the token itself, with supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
