---
id: liquiditygaugev6-a8ee7082-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses the signed path; its own approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by direct call, not by permit signature, before moving a holder account to real code.
evidence_level: source
checks:
- id: rec
  source: '0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature is accepted only if ECDSA recovery returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: ok
  call: '0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0'
  says: a valid signature by a throwaway owner without code is accepted
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000b1'
  - '5'
  - '18446744073709551615'
  - '28'
  - '0x3af7e44e5c43c38dd6ecc59a94bf463842094f9614ba916b68e1a67bb097915a'
  - '0x02acaa10c5f3202bb210f5c6b79fe6057e5b9c4f93bb3875eb79588c691010fe'
  is: 'true'
  for:
  - what
- id: wrong
  call: '0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0'
  says: a signature by another key is refused
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000b1'
  - '5'
  - '18446744073709551615'
  - '28'
  - '0xbbe8720cef928d65bb2ee62dde49d298923a0ce6ff6df67e367f9b05adace64f'
  - '0x5829a0618793ebbcffc86882df85f4bbaf3ee135a1c590974f174e17228370da'
  reverts: true
  for:
  - notes
- id: stubbad
  call: '0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0'
  says: a wrong signature is still refused when the owner has code that answers the ERC-1271 magic value
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000b1'
  - '5'
  - '18446744073709551615'
  - '28'
  - '0xbbe8720cef928d65bb2ee62dde49d298923a0ce6ff6df67e367f9b05adace64f'
  - '0x5829a0618793ebbcffc86882df85f4bbaf3ee135a1c590974f174e17228370da'
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: appr
  call: '0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0'
  says: with the same code at the owner, its own approve call succeeds
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '5'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0'
  says: total supply reads 0
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  for:
  - what
- id: killed
  call: '0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0'
  says: the killed flag reads false
  fn: is_killed()(bool)
  args: []
  is: 'false'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa8ee7082, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); ok runs permit, stubbad shows no ERC-1271 branch, appr shows own approve works."
  claims: "9f7392b1729f7ea3c60ade36403cf5a5b0981ac4c6da2c6bb2d6b96b469be0b1"
related: []
---

## What happens

The gauge token's permit accepts a signature only if ECDSA recovery returns the owner. A holder whose account takes real code loses permit; its own approve call still works. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xa8ee70826edd4fa4db7c91e5f1bf3a46a8ede8d0#code) compares the ECDSA-recovered address with the owner.

## Reviewer notes

### Mechanism

rec: permit recovers the signer with ecrecover and asserts it equals the owner. ok: a valid signature from a throwaway owner passes; wrong: another key's signature fails; stubbad: with owner code answering the ERC-1271 magic value, a wrong signature still fails, so no ERC-1271 branch is asked. appr: with the same code at the owner, its own approve call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: stubbad shows a wrong signature still fails when the owner's code answers the magic value.
- Ruled out: A closed path: supply and killed flag are read in supply and killed; ok shows permit executes for a valid signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
