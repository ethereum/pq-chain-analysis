---
id: contract-8172d264-signed-shortcut-lost
format: 2
title: Pragma token holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals break, and only for a holder that moves to real code; approve() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8172d264e9bad1c5e40587c0a5b80005f6e20100'
  code: bytecode
  code_url: https://etherscan.io/address/0x8172d264e9bad1c5e40587c0a5b80005f6e20100#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Use approve() instead of signed permits once a holder's account takes real code; an EIP-7702 delegation
  keeps permits.
evidence_level: bytecode
checks:
- id: name
  call: '0x8172d264e9bad1c5e40587c0a5b80005f6e20100'
  fn: name()(string)
  is: Pragma
  says: the token calls itself Pragma
  for:
  - what
- id: permit
  selector: '0x8172d264e9bad1c5e40587c0a5b80005f6e20100'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - what
- id: typehash
  bytecode: '0x8172d264e9bad1c5e40587c0a5b80005f6e20100'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit type
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x8172d264e9bad1c5e40587c0a5b80005f6e20100'
  has: 60015afa1561041c5773ffffffffffffffffffffffffffffffffffffffff5f5116036103f4576103f292610fbd56
  says: permit calls the ecrecover precompile with all gas, reverts unless the recovered address equals the owner,
    then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x8172d264e9bad1c5e40587c0a5b80005f6e20100'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0x8172d264e9bad1c5e40587c0a5b80005f6e20100'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - evidence-2
- id: approve
  selector: '0x8172d264e9bad1c5e40587c0a5b80005f6e20100'
  fn: approve(address,uint256)
  says: a holder can approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  call: '0x8172d264e9bad1c5e40587c0a5b80005f6e20100'
  fn: nonces(address)(uint256)
  args:
  - '0x80576dc9dc40dc0dfe3aa9433d58cca31ad535e8'
  is: '0'
  says: 'the deployer''s permit nonce is zero: it has never used a permit'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8172d264, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Pragma (PRAGMA) token, judged from bytecode: EIP-2612 permit checks only ECDSA against
    the named holder, no ERC-1271; approve() keeps working. INFORMATIONAL PQ-19 candidate; live (only deadline,
    nonce and non-zero checks guard it). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit at 0x022f checks only callvalue, deadline and nonce, ecrecovers with all gas, compares to owner, then calls shared approve 0x0fbd; approve() and no 1271 selectors confirm it"
  claims: "f3e48d3ad43875c0eee4a9f03fbe0fadab1520868094bd882fcb844b26113f4a"
related: []
---

## What happens

The Pragma token lets a holder approve a spender by a permit, an ECDSA signature checked against the holder named in the call, or by calling approve(). Permit has no pause or cap, only a deadline and a nonce: it is live. A holder whose account takes real code loses permit and keeps approve().

## Evidence

- The [contract's code](https://etherscan.io/address/0x8172d264e9bad1c5e40587c0a5b80005f6e20100#code) is not verified; its permit recovers the signer with ECDSA and reverts unless it equals the named holder.
- The [same code](https://etherscan.io/address/0x8172d264e9bad1c5e40587c0a5b80005f6e20100#code) has approve() and no ERC-1271 call, so a holder with real code is never asked.

## Reviewer notes

### Mechanism

Read from the runtime bytecode (unverified; a decompiler's reading used only as a lead). permit (0xd505accf, entry 0x022f) checks block.timestamp <= deadline, reads and increments nonces[owner] (slot 3), hashes the EIP-2612 Permit typehash with the EIP-712 domain (name Pragma, version 1, chainid, this address), calls the ecrecover precompile with all gas, and reverts with 0x30c25e84 unless the recovered address equals owner; it then jumps to the shared internal approve at 0x0fbd, which writes allowance (slot 2) and emits Approval. approve (0x095ea7b3, entry 0x0d60) calls the same internal approve with msg.sender as owner. No flag, phase or cap guards permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the code.
- Ruled out: a gas limit fixed in code: the precompile call passes GAS (all remaining gas).
- Ruled out: a proxy or upgrade: the tool read no proxy and upgradeable no.
- Ruled out: transfers call 0x20f68728175b8f54555eeb52f95b59007cb99e0b (selector 0x59bd1d2a) before moving tokens; that call does not touch the permit or approve path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
