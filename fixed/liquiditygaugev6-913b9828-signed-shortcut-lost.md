---
id: liquiditygaugev6-913b9828-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit trusts ecrecover alone, so a holder whose account takes real code loses it; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve from their own account once it takes real code, instead of signing a permit.
evidence_level: source
checks:
- id: name
  source: '0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the verified source names the contract LiquidityGaugeV6
  for:
  - name
- id: recover
  source: '0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitok
  call: '0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe2D9977792ACEabE3A2f97A04d69CD05b3c775C8'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0x80972b8f10c1e4b309952782cdb9115b5d86dfe8adf73326793577ea00db289e'
  - '0x42fe52e06082a1282109a1f7b26df2406abd1ceb0457f90b56b77c81ca6021d0'
  is: true
  says: permit returns true for a valid signature of a throwaway key, so the function runs
  for:
  - evidence-1
- id: badstub
  call: '0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000b1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner, a bad signature is refused
  for:
  - justification
  - what
- id: badplain
  call: '0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same call without that code is refused the same way
  for:
  - what
- id: approve
  call: '0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 1
  from: '0xe2D9977792ACEabE3A2f97A04d69CD05b3c775C8'
  is: true
  says: a direct approve from an account succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x913b9828, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (LiquidityGaugeV6.vy:573) requires ecrecover == owner; badstub/badplain both revert, permitok true, approve true, supply 0 settle every sentence."
  claims: "0fb09a0256d7792c649408b5abee731b1d88018fbd17c860a6f7317c763d9636"
related: []
---

## What happens

permit accepts a signature only when ecrecover returns the owner, and it refuses a bad signature even when the owner address holds code. A holder whose account takes real code can no longer sign a permit; approve from the account still works. Total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x913b98285c515b6e0ca50e3b5b696ae53a8a16a7#code) requires the recovered address to equal the owner, with no other signature check.

## Reviewer notes

### Mechanism

recover: permit compares the ecrecover result with the owner. permitok: a valid signature by a key is accepted. badstub and badplain: a bad signature is refused with and without ERC-1271-answering code at the owner. approve: the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub is refused exactly as badplain, so a code-holding owner is not asked.
- Ruled out: A guard closing permit: permitok executes for a valid signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
