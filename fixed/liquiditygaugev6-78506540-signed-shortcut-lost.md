---
id: liquiditygaugev6-78506540-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; approve called by the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7850654012af870590b3d6af84c538e9667b0d19'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7850654012af870590b3d6af84c538e9667b0d19#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by calling approve from the account itself, not by a signed permit, once the account takes
  real code.
evidence_level: source
checks:
- id: rec
  source: '0x7850654012af870590b3d6af84c538e9667b0d19'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit compares the ecrecover result with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: apprsrc
  source: '0x7850654012af870590b3d6af84c538e9667b0d19'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance
  for:
  - action
- id: apprcall
  call: '0x7850654012af870590b3d6af84c538e9667b0d19'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b0'
  - '1'
  from: '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  is: true
  says: approve succeeds when called from the owner
  for:
  - action
  - justification
  - what
- id: sup
  call: '0x7850654012af870590b3d6af84c538e9667b0d19'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: kill
  call: '0x7850654012af870590b3d6af84c538e9667b0d19'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: pgood
  call: '0x7850654012af870590b3d6af84c538e9667b0d19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000b0'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xc56c6e1b3805f044d95e134e9295d199bd3ec7590aa2a03582c0d7306fc65f5f'
  - '0x45d054af3289a91d8249ced4587b9cc7ff752ccc46096a09c85d4872e21a1ab0'
  says: a permit with a valid signature of a throwaway owner succeeds
  is: true
  for:
  - notes
- id: pbad
  call: '0x7850654012af870590b3d6af84c538e9667b0d19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000b0'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xc56c6e1b3805f044d95e134e9295d199bd3ec7590aa2a03582c0d7306fc65f5f'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the same permit with a wrong signature reverts
  reverts: true
  for:
  - notes
- id: pbadstub
  call: '0x7850654012af870590b3d6af84c538e9667b0d19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000b0'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xc56c6e1b3805f044d95e134e9295d199bd3ec7590aa2a03582c0d7306fc65f5f'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the same wrong-signature permit still reverts when the owner has code that answers the ERC-1271 magic value
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  for:
  - what
- id: pgoodstub
  call: '0x7850654012af870590b3d6af84c538e9667b0d19'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe05fcC23807536bEe418f142D19fa0d21BB0cfF7'
  - '0x00000000000000000000000000000000000000b0'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xc56c6e1b3805f044d95e134e9295d199bd3ec7590aa2a03582c0d7306fc65f5f'
  - '0x45d054af3289a91d8249ced4587b9cc7ff752ccc46096a09c85d4872e21a1ab0'
  says: the valid-signature permit succeeds with that code at the owner
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x78506540, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) asserts ecrecover == _owner; pbadstub reverts with ERC-1271 code at owner; pgood passes; approve from owner works; supply 0, is_killed false."
  claims: "22cf7c3fceb8375c3149695d7fd1fac41a94456f09c20f130b6b43f79c508be5"
related: []
---

## What happens

The permit function accepts a signature only when ecrecover returns the owner, with no other signature check. A holder whose account takes real code can no longer sign a permit; approve from the holder still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x7850654012af870590b3d6af84c538e9667b0d19#code) accepts the signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

rec shows permit comparing the ecrecover result with the owner argument. pgood and pgoodstub pass with a valid signature; pbad and pbadstub revert with a wrong one, with or without code at the owner that answers the ERC-1271 magic value. apprcall shows approve working from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: pbadstub reverts although the owner's code answers the magic value, as pbad does without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
