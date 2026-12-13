---
id: contract-96d06e72-signed-shortcut-lost
format: 2
title: AQUA holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  code: bytecode
  code_url: https://etherscan.io/address/0x96d06e72de6344ff07d5adc7d591d6e4833b90b0#code
  copies: 2
  family: 63bf8f71d100201e2033f41c789e1a68
  upgradeable: 'no'
  admin: '0x98100b76588388e007804f0661f83852d2cdf7f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  fn: symbol()(string)
  is: AQUA
  says: the token's symbol is AQUA
  for:
  - what
- id: supply
  call: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  fn: totalSupply()(uint256)
  is: 514375828846153846153846099
  says: the token has a supply at this address
  for:
  - what
- id: bysig-fn
  selector: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - justification
  - what
- id: delegate-fn
  selector: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: one-recovery
  bytecode: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  has: 5afa
  says: the code's only STATICCALL (the ecrecover call) forwards all remaining gas
  for:
  - evidence-1
  - what
- id: bysig-sigcheck
  bytecode: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  has: 64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'delegateBySig reverts with ''delegateBySig: invalid signature'' when the recovery returns no address'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  bytecode: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  has: 5b611210818b6117d356
  says: delegateBySig passes the recovered signer and the delegatee to the internal _delegate at 0x17d3
  for:
  - evidence-1
  - what
- id: delegate-body
  bytecode: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  has: 5b61095c33826117d356
  says: delegate passes the caller (CALLER) and the delegatee to the same _delegate at 0x17d3, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x96d06e72de6344ff07d5adc7d591d6e4833b90b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-96d06e72, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified AQUA token: delegateBySig recovers the signer with ECDSA (all gas, no ERC-1271) and
    delegate(address) reaches the same _delegate for the caller. A migration notice: re-rated from the study''s
    LOW to INFORMATIONAL (PQ-19). Refuter agreed. Candidate on bytecode evidence.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "31dd7b187aad1f436f07d2787828bdfd6aa88e2785a7a2bc2d00bfe264ea6d5a"
related: []
---

## What happens

The AQUA token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x96d06e72de6344ff07d5adc7d591d6e4833b90b0#code) recovers the signer, reverts on an empty result, and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x96d06e72de6344ff07d5adc7d591d6e4833b90b0#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The dispatcher sends delegateBySig (0xc3cda520) to 0x055f; its body makes the code's only STATICCALL (at 0x10c4, to the ecrecover precompile, with all remaining gas), reverts with 'delegateBySig: invalid signature' when the result is zero, checks the nonce ('invalid nonce') and expiry ('signature expired'), then jumps to the internal _delegate at 0x17d3 with the recovered signer and the delegatee (0x1207-0x120c). delegate(address) (0x5c19a95c, body at 0x0952) jumps to the same 0x17d3 with CALLER and the delegatee. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so the require refuses its signature; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL is preceded by GAS (0x5afa occurs once), so all remaining gas is forwarded; no other recovery exists in the code.
- Ruled out: another signed function: the code has no permit selector and only one STATICCALL; transfers, approvals and minting take no signature.
- Ruled out: an unused copy: totalSupply() at this address is 514,375,828,846,153,846,153,846,099 base units, and the dossier counts 4 transactions to it in the 90 days to the block. The one other address with the same code is not named in the dossier and was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
