---
id: liquiditygaugev6-b4a2466c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed permit accepts only a recovered signer; the holder's own approve call needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4a2466c8ede346c809573c6d2c737abf8d38a12'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb4a2466c8ede346c809573c6d2c737abf8d38a12#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve before moving the account to real code; an EIP-7702 delegation keeps recovering.
evidence_level: source
checks:
- id: title
  source: '0xb4a2466c8ede346c809573c6d2c737abf8d38a12'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract's declared title
  for:
  - name
- id: ecr
  source: '0xb4a2466c8ede346c809573c6d2c737abf8d38a12'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature that recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb4a2466c8ede346c809573c6d2c737abf8d38a12'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xb4a2466c8ede346c809573c6d2c737abf8d38a12'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0xb4a2466c8ede346c809573c6d2c737abf8d38a12'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '1099511627776'
  - '28'
  - '0xacda43db7465a17e65064e9cb41c7f0adca7dcae6cf34e3b6e0dacb4edfcb4e1'
  - '0x6220f0b78680932fa0f9042ce689f1f0f3335630718c85613c68c8d4ce024f6f'
  is: 'true'
  says: a valid signature of a throwaway owner is accepted
  for:
  - what
- id: stub
  call: '0xb4a2466c8ede346c809573c6d2c737abf8d38a12'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '1099511627776'
  - '28'
  - '0xacda43db7465a17e65064e9cb41c7f0adca7dcae6cf34e3b6e0dacb4edfcb4e1'
  - '0x6220f0b78680932fa0f9042ce689f1f0f3335630718c85613c68c8d4ce024f6f'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: a bad signature is refused for an owner holding code that returns the magic value
  for:
  - what
- id: nostub
  call: '0xb4a2466c8ede346c809573c6d2c737abf8d38a12'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  - '1099511627776'
  - '28'
  - '0xacda43db7465a17e65064e9cb41c7f0adca7dcae6cf34e3b6e0dacb4edfcb4e1'
  - '0x6220f0b78680932fa0f9042ce689f1f0f3335630718c85613c68c8d4ce024f6f'
  reverts: true
  says: the same call without code at the owner is refused too
  for:
  - what
- id: approve
  call: '0xb4a2466c8ede346c809573c6d2c737abf8d38a12'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: the owner's direct approve call succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb4a2466c, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == _owner; valid, stub, nostub and approve checks confirm it live, with no ERC-1271 branch and direct approve as the surviving path."
  claims: "e074c8a9309a903c8d32f78554acd93bf78995d775e6ecddf9da7d18378d3a40"
related: []
---

## What happens

permit takes an owner's v, r, s signature and accepts it only if it recovers to the owner; an owner holding code is not asked. A valid signature is accepted today; the owner's own approve call works without one. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xb4a2466c8ede346c809573c6d2c737abf8d38a12#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

ecr: the signed permit compares ecrecover's result with the owner. stub: with the same bad signature, an owner holding code that answers the magic value is refused as an owner without it. valid: a real signature is accepted. approve: the owner's direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub shows an owner holding code that answers the magic value is not asked (same refusal as stubless).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
