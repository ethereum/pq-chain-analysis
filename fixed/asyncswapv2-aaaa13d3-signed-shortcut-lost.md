---
id: asyncswapv2-aaaa13d3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the signer with ECDSA only; a holder whose account takes real code can still call
  approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  name: AsyncSwapV2
  code: verified
  code_url: https://etherscan.io/address/0xaaaa13d374d9df074c027d313f317917424daaaa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly instead of signing a permit before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  file: src/AsyncSwapV2.sol
  line: 35
  has: contract AsyncSwapV2 is
  says: the contract's name
  for:
  - name
- id: permit-fn
  source: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 42
  has: function permit(
  says: the permit function
  for:
  - what
- id: ecdsa
  source: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 62
  has: if (signer != owner) {
  says: permit reverts unless the signer is the owner
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value)
  says: the holder's direct approve
  for:
  - what
- id: supply
  call: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0 at the block
  for:
  - what
- id: valid
  call: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  data: '0xd505accf0000000000000000000000003c93f3efd66d803ef3719355ebe755aec78c5978000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001bb0d5c07aa473e4fe5b41183554ab5a4c5eedc2396bf15ace5e4e3e000bba590a54d339959253cda89cbb6d81c38457e08da582f9d2c02f9ac629c84fbe943175'
  reverts: false
  says: permit passes for a valid signature by its owner
  for:
  - what
- id: stub-wrong
  call: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  data: '0xd505accf0000000000000000000000005151515151515151515151515151515151515151000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b685077c4246cb360757b1a579755fe5fc0e6bfce2743309e160843bc088357a50beb1c2fa6d14455aec4f2a90022990dee3917c89b5addbda56a40e15e2cc536'
  override:
    '0x5151515151515151515151515151515151515151':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: with magic-answering code at the owner, a signature by another key still reverts as an invalid signer
  for:
  - action
  - justification
  - what
- id: plain-wrong
  call: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  data: '0xd505accf0000000000000000000000005151515151515151515151515151515151515151000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b685077c4246cb360757b1a579755fe5fc0e6bfce2743309e160843bc088357a50beb1c2fa6d14455aec4f2a90022990dee3917c89b5addbda56a40e15e2cc536'
  reverts_with: '0x4b800e46'
  says: the same call with no code at the owner reverts the same way
  for:
  - what
- id: direct
  call: '0xaaaa13d374d9df074c027d313f317917424daaaa'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x3c93f3efd66d803ef3719355ebe755aec78c5978'
  override:
    '0x3c93f3efd66d803ef3719355ebe755aec78c5978':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve called from an address that holds that code passes and returns true
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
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
- who: r-0xaaaa13d3, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and reverts unless signer == owner (ERC20Permit.sol:59-62); the magic-answering stub at the owner reverts as the plain case does; direct approve passes."
  claims: "e9470525c6a71a4e2269a488f5d94bf9c469786b47526e3d30662ffa03246469"
related: []
---

## What happens

Total supply is 0 and the permit function accepts a valid owner signature. It recovers the signer with ECDSA and compares it to the owner; an owner address that holds code and answers the ERC-1271 magic value is not asked. The holder's own approve call still works from such an address.

## Evidence

- [permit](https://etherscan.io/address/0xaaaa13d374d9df074c027d313f317917424daaaa#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

ecdsa and cmp: permit recovers the signer and compares it with the owner. stub-wrong and plain-wrong: the same call reverts the same way with and without code at the owner that answers the magic value. valid: a valid signature passes. direct: approve from an address with that code passes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: ecdsa and cmp show none in permit; stub-wrong shows the stub is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
