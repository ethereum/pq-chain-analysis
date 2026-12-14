---
id: liquiditygaugev6-590f7e2b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the holder's off-chain signed approval stops; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x590f7e2b211fa5ff7840dd3c425b543363797701'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x590f7e2b211fa5ff7840dd3c425b543363797701#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly instead of relying on a signed permit before moving an account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x590f7e2b211fa5ff7840dd3c425b543363797701'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the signature is accepted only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: apprsrc
  source: '0x590f7e2b211fa5ff7840dd3c425b543363797701'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 531
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: apprcall
  call: '0x590f7e2b211fa5ff7840dd3c425b543363797701'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  from: '0xc3D0A3cE9AD7656C691d7B3512142Cd60762A781'
  is: 'true'
  says: the direct approve call succeeds from a holder
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x590f7e2b211fa5ff7840dd3c425b543363797701'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x590f7e2b211fa5ff7840dd3c425b543363797701'
  fn: is_killed()(bool)
  is: 'true'
  says: the killed flag reads true
  for:
  - what
- id: live
  call: '0x590f7e2b211fa5ff7840dd3c425b543363797701'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xc3D0A3cE9AD7656C691d7B3512142Cd60762A781'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '18446744073709551615'
  - '27'
  - '0xc71953eb2353a216edc143b899a111ccc7bae951b37593f7117103840cb3ec14'
  - '0x69b510715fae2f6a9b143f4fefddf9b480324e432b795bab5f195e2f5a3c6f4d'
  is: 'true'
  says: a valid signature from a throwaway key is accepted
  for:
  - what
- id: stub
  call: '0x590f7e2b211fa5ff7840dd3c425b543363797701'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '18446744073709551615'
  - '27'
  - '0xc71953eb2353a216edc143b899a111ccc7bae951b37593f7117103840cb3ec14'
  - '0x69b510715fae2f6a9b143f4fefddf9b480324e432b795bab5f195e2f5a3c6f4d'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: an owner whose code answers the ERC-1271 magic value is refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x590f7e2b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: the author''s stub check is vacuous (different owner address than signer) though the conclusion
    holds from line 573 and absence of ERC-1271'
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); approve is signature-free (514-531); supply 0, killed true, live permit accepted, ERC-1271 stub refused."
  claims: "5d13eb7705212f43020ea0851ee918ec29175f4ac3c02115663162e861e75c35"
related: []
---

## What happens

A holder sets an allowance by approve, or by a permit accepted only if ecrecover returns the holder. A holder whose account takes real code can no longer sign a permit. Total supply is 0 and no one holds a balance; the killed flag reads true; a valid signature is still accepted.

## Evidence

- [permit](https://etherscan.io/address/0x590f7e2b211fa5ff7840dd3c425b543363797701#code) accepts the signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

ecr shows the permit signature is accepted only when ecrecover returns the owner. live shows a valid signature from a throwaway key sets the allowance. stub shows an owner with code that answers the ERC-1271 magic value is not accepted. apprsrc and apprcall show the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub shows the stubbed owner is refused
- Ruled out: closure by supply or the killed flag: supply and killed read, and live shows permit still executes

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
