---
id: liquiditygaugev6-5fe9edaf-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; approving by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fe9edaf9f1406ed4e7004f5fd7aaea8cd96c726'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x5fe9edaf9f1406ed4e7004f5fd7aaea8cd96c726#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by a direct call, or move the tokens out, before moving the account to real code.
evidence_level: executed
checks:
- id: ecr
  source: '0x5fe9edaf9f1406ed4e7004f5fd7aaea8cd96c726'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: sup
  call: '0x5fe9edaf9f1406ed4e7004f5fd7aaea8cd96c726'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x5fe9edaf9f1406ed4e7004f5fd7aaea8cd96c726'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: good
  call: '0x5fe9edaf9f1406ed4e7004f5fd7aaea8cd96c726'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x1a642f0E3c3aF545E7AcBD38b07251B3990914F1'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '1099511627776'
  - '28'
  - '0xdfa35246e69f482ff1be241935ee1e1cd318885bd5405eff1c95fa7b38cf41ca'
  - '0x591b3e0829cd8de9ab0430f2421e6192f12db1cfc5ca0bbcf5ba187c4c41268e'
  is: 'true'
  says: a valid permit signature of a throwaway key is accepted
  for:
  - what
- id: stub
  call: '0x5fe9edaf9f1406ed4e7004f5fd7aaea8cd96c726'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '1099511627776'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner with code that answers the ERC-1271 magic value is refused on an invalid signature
  for:
  - justification
  - what
- id: approve
  call: '0x5fe9edaf9f1406ed4e7004f5fd7aaea8cd96c726'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  from: '0x3333333333333333333333333333333333333333'
  is: 'true'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an account with code approves by a direct call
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
- who: r-0x5fe9edaf, the row's refuter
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
    refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,...)==_owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; supply 0, killed false, good permit runs, direct approve works."
  claims: "f0457580f5fdfa874335bff68aebb0aabb3d9cb61b47d08dffeff2c0abc82b6f"
related: []
---

## What happens

Permit sets an allowance only if ecrecover of the digest equals the owner. An owner whose account takes real code can no longer sign a permit; a direct approve still works. Total supply is 0 and the killed flag reads false; a valid permit signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x5fe9edaf9f1406ed4e7004f5fd7aaea8cd96c726#code) compares ecrecover of the digest with the owner.

## Reviewer notes

### Mechanism

Check ecr: the permit requires ecrecover of the digest to equal the owner. Check stub: an owner address given code that answers the ERC-1271 magic value, with an invalid signature, still reverts, so no ERC-1271 answer is asked for. Check good: a valid signature of a throwaway key is accepted. Check approve: the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no other signature check than ecr: stub shows an owner with code answering the magic value is not accepted on an invalid signature.
- Ruled out: a closed path: sup and killed read the state; good shows a valid signature runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
