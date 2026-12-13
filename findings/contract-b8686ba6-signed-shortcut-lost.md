---
id: contract-b8686ba6-signed-shortcut-lost
format: 2
title: LbravUSDC holders whose accounts take real code lose permit and delegateBySig
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0#code
  proxy_of: '0xea22b0728c5bd87d4915fc7d570b10a49c078bf2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x45ea87fbf0f0d815d2b3969b904f6034e45b381b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b38eebdb40f7c2260787f56a266eb67fc364b3ecc21396dfd79ce487baaa06fad5019eae7ab6e1d5f5c49483463059bbc36c8e903ba80187c0448f3441005f8cb'
  is: 0x
  says: 'a permit a fresh key signed for its own address succeeds: the signed path accepts an ECDSA signature'
  for:
  - action
  - evidence-1
  - what
- id: permit-bad
  call: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b38eebdb40f7c2260787f56a266eb67fc364b3ecc21396dfd79ce487baaa06fad5019eae7ab6e1d5f5c49483463059bbc36c8e903ba80187c0448f3441005f8cb'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature naming another owner reverts: the recovered address must equal the holder'
  for:
  - evidence-1
  - what
- id: dbs-ok
  call: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b5cb08f607625115ab0a7a321f9559e23f13d27009c5dc1deb80c943dc61fb0a40ae0060cd8791fa1969164d395bca5b63ae81c4e0108c81882fda8c35d3a9da2'
  is: 0x
  says: 'a delegateBySig signed by a fresh key succeeds: votes can be delegated by ECDSA signature'
  for:
  - action
  - evidence-2
  - what
- id: approve-call
  call: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  is: true
  says: approve works as a direct call of the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-call
  call: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c'
  is: []
  says: delegate works as a direct call of the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-op
  bytecode: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  has: 60019060a0016020604051602081039080840390855afa
  says: the proxy's code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  has: 1626ba7e
  absent: true
  says: the proxy's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  has: 20c13b0b
  absent: true
  says: the proxy's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0'
  fn: totalSupply()(uint256)
  is: 11131
  says: 'the token has a supply at this address: it is initialized and in use here'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b8686ba6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19), candidate (bytecode only): the Leveraged Avant+ DeFi Yield
    beacon-proxy token runs permit and delegateBySig in its own code with ECDSA only and no ERC-1271 path; approve
    and delegate work directly. totalSupply 11,131. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "1a973cafebf36d1d32b9a54bd044af5555e7a8eecf4c62ad8da90b1357d6bc6a"
related: []
---

## What happens

The LbravUSDC fund share token lets a holder approve a spender, or delegate its votes, with an ECDSA signature or with a direct call. A holder whose account takes real code can no longer use the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0#code) accepts the holder's ECDSA signature and reverts with "ERC20Permit: invalid signature" when the signer is not the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xb8686ba67e17b986f4b57a089789ce8a9ac7ecb0#code) accepts an ECDSA-signed delegation; approve and delegate set the caller's own allowance and votes without a signature.

## Reviewer notes

### Mechanism

This address is a beacon proxy whose own code carries an OpenZeppelin v4 ERC20Permit and ERC20Votes token (permit, delegateBySig, approve, delegate, nonces) and falls back to the beacon's implementation for the fund functions. permit and delegateBySig hash an EIP-712 message and recover the signer with the ECDSA library, whose recovery calls the precompile with all remaining gas. permit requires the recovered address to equal the owner argument, else it reverts with ERC20Permit: invalid signature; delegateBySig delegates the recovered address's votes after a nonce check. Calls at the block with a fresh key: a valid permit and a valid delegateBySig succeed, the same permit naming another owner reverts. Under EIP-8151 a holder whose account has real code recovers no address, so its signatures are refused; a delegated account still recovers. approve and delegate act for the caller without a signature. Neither isValidSignature selector is in the proxy's code or the implementation's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the proxy's code or in the implementation's code.
- Ruled out: an unused copy: the token is initialized here, with name Leveraged Avant+ DeFi Yield and a totalSupply of 11,131 base units at the block; the uninitialized copy 0x13f7b1834a1c1a9768283394172c6037339f446a on the same beacon was removed separately.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (all remaining gas) in both the proxy's code and the implementation's code, so nothing fails with nobody migrating.
- Ruled out: another signed function: the only recovery site in each code is the ECDSA library, and the only signature error strings in either code are those of permit and delegateBySig (a string scan, not a full trace of callers).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
