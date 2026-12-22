---
id: contract-f4146876-rotate-signer-before-migrating
format: 2
title: Launch contract's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Launches stop if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  code: bytecode
  code_url: https://etherscan.io/address/0xf41468763c0c77704a97bb76cfa51483e9880923#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe11cda738e92ea8ae0de8cbf6c4f36d601dd5f1a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Have the owner call setSigner with a new key before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  has: 6007546001600160a01b0316141590505f
  says: the recovered address is compared with the signer stored in slot 7
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  slot: '0x7'
  is: '0x000000000000000000000000885221add9f6eb4290b97cef9b27c0a471338c6d'
  says: slot 7 holds the signer key 0x885221ad
  for:
  - what
- id: signer-eoa
  code: '0x885221add9f6eb4290b97cef9b27c0a471338c6d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: no-1271
  bytecode: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 call for a signer with code
  for:
  - what
- id: setsigner
  bytecode: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  has: 600780546001600160a01b0319811683179091556001600160a01b03167feeb293e1
  says: setSigner writes the new key into slot 7 and emits SignerChanged
  for:
  - action
  - justification
  - what
- id: setsigner-sel
  selector: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  fn: setSigner(address)
  says: the code has a setSigner function
  for:
  - notes
- id: owner
  call: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  fn: owner()(address)
  is: '0xe11cDa738e92ea8aE0dE8cBf6c4f36d601DD5f1a'
  says: the owner, who alone may call setSigner, is 0xe11cda73
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xe11cda738e92ea8ae0de8cbf6c4f36d601dd5f1a'
  min: 33
  says: the owner has sent 33 transactions, so its key is live
  for:
  - action
- id: fee
  call: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  fn: launchFee()(uint256)
  is: '100000000000000'
  says: the launch fee is 0.0001 ETH
  for:
  - evidence-2
  - what
- id: launch-tx
  tx: '0x059959e58d929c9509b7f1a1ac5607fb3d7a506952fd927c714b6b3f7d56b9ae'
  to: '0xf41468763c0c77704a97bb76cfa51483e9880923'
  ok: true
  says: a signed launch to this contract succeeded on 2026-10-23
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4146876, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token launcher: its paid launch function (0xd9ff8ccb) recovers each call''s signature
    and requires the signer stored in slot 7 (no code, presumed live; launches signed by it succeeded on 2026-10-23);
    the live owner replaces it with setSigner. PQ-17 migration notice, INFORMATIONAL (was LOW), bytecode evidence,
    so a candidate. Fix: install a new signer before the current one''s account takes code. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok at the block; the recovered signer is compared with one stored key or role a live admin replaces, so a PQ-17 migration notice, INFORMATIONAL"
  claims: "fec3d480596ccbc8e6fd89f637d7ae1f7693f025eab73952e91eb69548fdb5a2"
related: []
---

## What happens

Its paid launch function accepts a call only with a signature that ECDSA recovers to one stored signer key. If that signer's account moves to real code, the check fails and launches stop; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner.

## Evidence

- The [contract code](https://etherscan.io/address/0xf41468763c0c77704a97bb76cfa51483e9880923#code) compares the recovered address with the stored signer and reverts with InvalidSignature otherwise.
- A [launch on 2026-10-23](https://etherscan.io/tx/0x059959e58d929c9509b7f1a1ac5607fb3d7a506952fd927c714b6b3f7d56b9ae) paid the 0.0001 ETH fee and succeeded with the signer's signature.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. Selector 0xd9ff8ccb (the launch, payable, must send launchFee) builds a typed hash with the caller's nonce, calls precompile 0x01 with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x630), and compares the result with slot 7, the signer (0xe51: PUSH1 0x07 SLOAD ... EQ ISZERO), reverting with InvalidSignature (0x8baa579f) when it differs. Under EIP-8151 a signer whose account has real code recovers nothing, so every launch reverts. setSigner (0x6c19e783, handler at 0x1bb5) requires CALLER == slot 1 (owner), a non-zero address, and writes slot 7, emitting SignerChanged. At the block the owner is 0xe11cda738e92ea8ae0de8cbf6c4f36d601dd5f1a, an account without code that has sent 33 transactions; the signer 0x885221add9f6eb4290b97cef9b27c0a471338c6d has no code and has sent no transaction, so it signs off-chain and is presumed live. The latest launches (2026-10-23) recovered this signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the call to the precompile forwards all remaining gas (GAS STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: an upgrade path: the address is not a proxy and has no upgrade function; the key is replaced by setSigner, not by a code upgrade.
- Ruled out: a dormant or unset key: slot 7 holds a non-zero signer and a launch with its signature succeeded on 2026-10-23.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
