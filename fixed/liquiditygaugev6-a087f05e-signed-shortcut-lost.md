---
id: liquiditygaugev6-a087f05e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve from the holder
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa087f05ecd245476d7844f6eab28d98724696ac2'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa087f05ecd245476d7844f6eab28d98724696ac2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving an account to real code, instead of signing a
  permit.
evidence_level: source
checks:
- id: ecr
  source: '0xa087f05ecd245476d7844f6eab28d98724696ac2'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noerc
  selector: '0xa087f05ecd245476d7844f6eab28d98724696ac2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: ok
  call: '0xa087f05ecd245476d7844f6eab28d98724696ac2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xcd84de6c9884b04447a1c25eac4849e4d6f58559cce2144692fb8e98417e1c93'
  - '0x7d920baa48186a7fbe9dac25231d0a2070155a3d8f2ee51c392d7decafc7833c'
  is: true
  says: a valid signature of a throwaway owner (no code) is accepted
  for:
  - what
- id: stub
  call: '0xa087f05ecd245476d7844f6eab28d98724696ac2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xcd84de6c9884b04447a1c25eac4849e4d6f58559cce2144692fb8e98417e1c93'
  - '0x7d920baa48186a7fbe9dac25231d0a2070155a3d8f2ee51c392d7decafc7833c'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: 'the same call with ERC-1271-answering code at the owner gives the same answer: the contract never asks
    the owner'
  for:
  - what
- id: bad
  call: '0xa087f05ecd245476d7844f6eab28d98724696ac2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 6
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0xcd84de6c9884b04447a1c25eac4849e4d6f58559cce2144692fb8e98417e1c93'
  - '0x7d920baa48186a7fbe9dac25231d0a2070155a3d8f2ee51c392d7decafc7833c'
  reverts: true
  says: the same signature over other values reverts
  for:
  - notes
- id: approve
  call: '0xa087f05ecd245476d7844f6eab28d98724696ac2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: a direct approve from an owner that holds code succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa087f05ecd245476d7844f6eab28d98724696ac2'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xa087f05ecd245476d7844f6eab28d98724696ac2'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa087f05e, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s) == _owner (LiquidityGaugeV6.vy:573); no isValidSignature selector, stub gives same answer; direct approve succeeds; supply 0, killed false."
  claims: "0e3d156351ef5c98202d8a7e59920592e85061a196c2d5130b071a2bef04c835"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); no 1271 selector, stub gives same answer, direct approve works; supply 0 and killed false state the path's live state."
  claims: "ea367fe12eeee39301ff72ad2c51226fce701b28a6cce04d71a2255b8114d39c"
related: []
---

## What happens

The permit function accepts an approval only if ecrecover returns the owner, and it never asks the owner through ERC-1271. A holder whose account takes real code can no longer sign one; approve from the holder still works. Total supply reads 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xa087f05ecd245476d7844f6eab28d98724696ac2#code) requires that ecrecover of the signed digest equals the owner.

## Reviewer notes

### Mechanism

ecr: permit compares the ecrecover result with the owner. noerc: no ERC-1271 selector in the runtime. ok and stub: the same valid signature passes with and without ERC-1271-answering code at the owner; bad: a signature over other values reverts. approve: the owner's direct approve succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: noerc shows the selector absent from the runtime code, although the docstring mentions ERC-1271 (ecr).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

### Questions

- Whose money is the value the address holds (`value.usd` is 1) is not established: no check shows who owns it.
