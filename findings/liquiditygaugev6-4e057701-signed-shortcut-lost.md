---
id: liquiditygaugev6-4e057701-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed approval; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e057701a76de5b7ade2fcca2b6761325646f8fa'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4e057701a76de5b7ade2fcca2b6761325646f8fa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, before moving the holder's account to
  real code.
evidence_level: source
checks:
- id: permit-line
  source: '0x4e057701a76de5b7ade2fcca2b6761325646f8fa'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-valid
  call: '0x4e057701a76de5b7ade2fcca2b6761325646f8fa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 99999999999
  - 27
  - '0x7c549c0fabbc4ddcdf2093c766d5b0e8367b7991d261be78d6fa2f6ee3db2290'
  - '0x292fa533d4695717623fd520327f2f0321ea9bff766bad7dc211eff158b60539'
  is: true
  says: a valid signature of an owner with no code is accepted
  for:
  - what
- id: permit-bad-nostub
  call: '0x4e057701a76de5b7ade2fcca2b6761325646f8fa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 99999999999
  - 28
  - '0x7c549c0fabbc4ddcdf2093c766d5b0e8367b7991d261be78d6fa2f6ee3db2290'
  - '0x292fa533d4695717623fd520327f2f0321ea9bff766bad7dc211eff158b60539'
  reverts: true
  says: a signature that does not recover to the owner is refused when the owner has no code
  for:
  - notes
- id: permit-bad-stub
  call: '0x4e057701a76de5b7ade2fcca2b6761325646f8fa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 99999999999
  - 28
  - '0x7c549c0fabbc4ddcdf2093c766d5b0e8367b7991d261be78d6fa2f6ee3db2290'
  - '0x292fa533d4695717623fd520327f2f0321ea9bff766bad7dc211eff158b60539'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same signature is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: approve-direct
  call: '0x4e057701a76de5b7ade2fcca2b6761325646f8fa'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: the owner can approve a spender with a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x4e057701a76de5b7ade2fcca2b6761325646f8fa'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0, so no one holds a balance
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4e057701, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); permit-bad-stub reverts with an ERC-1271 stub so none is asked; approve-direct passes; supply 0 read."
  claims: "8d0605a0875474dbb75e5346a5a62ddbd0abf72b871e6015feb2d559fcc3e77d"
related: []
---

## What happens

The permit function approves a spender when the signature recovers to the owner with ECDSA, and asks no ERC-1271 contract. An owner whose account takes real code can no longer sign a permit; the direct approve call still works. Total supply is 0 at the block, so no one holds a balance yet.

## Evidence

- [permit](https://etherscan.io/address/0x4e057701a76de5b7ade2fcca2b6761325646f8fa#code) accepts the owner only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

permit-line shows the signature is accepted only when ecrecover equals the owner. permit-valid passes for a valid signature from an owner with no code. permit-bad-stub and permit-bad-nostub differ only by the owner's code (a stub that answers the ERC-1271 magic value) and both revert, so the stub's answer is never asked. approve-direct passes from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: permit-bad-stub reverts although the owner's code answers the magic value for a signature that does not recover to it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
