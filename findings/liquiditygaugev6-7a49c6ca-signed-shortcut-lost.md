---
id: liquiditygaugev6-7a49c6ca-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit works only through ecrecover, so a holder whose account takes real code loses it; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve instead of a signed permit before moving the holder's account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: permit-ok
  call: '0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x37c1418c91E5383690fa47BfA17375D10532Eb40'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '28'
  - '0xf7c76cdd21638338514d441bef66c8ec65aa11a5036edf2052d3b295e90c64ca'
  - '0x28991c87c92113d5dc9fb965721e7fb97ec3ece52624c50b0a9d560b73f62e74'
  is: 'true'
  says: a valid signature by the owner's key is accepted
  for:
  - what
- id: permit-nostub
  call: '0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '28'
  - '0xf7c76cdd21638338514d441bef66c8ec65aa11a5036edf2052d3b295e90c64ca'
  - '0x28991c87c92113d5dc9fb965721e7fb97ec3ece52624c50b0a9d560b73f62e74'
  reverts: true
  says: a signature of another key for an owner without code reverts
  for:
  - notes
- id: permit-stub
  call: '0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '28'
  - '0xf7c76cdd21638338514d441bef66c8ec65aa11a5036edf2052d3b295e90c64ca'
  - '0x28991c87c92113d5dc9fb965721e7fb97ec3ece52624c50b0a9d560b73f62e74'
  reverts: true
  override:
    '0x00000000000000000000000000000000000b0b01':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: src-permit
  source: '0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4'
  file: LiquidityGaugeV6.vy
  lines:
  - 533
  - 580
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's signature check is ecrecover compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4'
  file: LiquidityGaugeV6.vy
  lines:
  - 513
  - 531
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller directly
  for:
  - justification
  - what
- id: approve-ok
  call: '0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x37c1418c91E5383690fa47BfA17375D10532Eb40'
  is: 'true'
  says: approve works when called by the holder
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
- who: r-0x7a49c6ca, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:533-580); an ERC-1271 stub owner still reverts; approve (513-531) works directly; supply 0, killed false read."
  claims: "da9660105e50034a43dc67c6fb3146c06605ba73c447bee8b768f85e8342ddcb"
related: []
---

## What happens

The contract accepts a permit only when ecrecover returns the owner, and it does not ask the owner's account through ERC-1271. A holder whose account takes real code can no longer sign a permit, but approve still works. A valid signature is accepted. Total supply is 0; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x7a49c6ca4e03185f82004d2d7b40fa8b7bad8ba4#code) accepts a signature only if ecrecover returns the owner.

## Reviewer notes

### Mechanism

src-permit shows the whole permit body checks the signature with ecrecover against the owner. permit-ok accepts a valid signature from a throwaway key; permit-stub and permit-nostub both revert for an owner other than the signer, so owner-side code answering the ERC-1271 magic value changes nothing. approve-ok shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: permit-stub reverts although the owner has code that returns the magic value, same as permit-nostub without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
