---
id: liquiditygaugev6-928202f9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit never asks a holder's code through ERC-1271, and approve works without a signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x928202f98f3d5c47194adf2316f8b3c38ae097bd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts will take real code to use approve instead of permit.
evidence_level: source
checks:
- id: ecrecover
  source: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the address that ecrecover returns to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve writes the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 isValidSignature selector
  for:
  - what
- id: valid-sig
  call: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7B3459a9D3015e8F9b5974315f41c39F5D040a43'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '28'
  - '0x8c5b64d235794818454dc4f5df98ea51007097ba67d382fe67c2ca366ed414ab'
  - '0x55e5892f3ba13303a6fde4b7a0e54ea5e19eed76cd907232c5f40999f0cb9482'
  is: 'true'
  says: permit returns true for an owner with no code and a valid signature by that owner
  for:
  - what
- id: wrong-sig
  call: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7B3459a9D3015e8F9b5974315f41c39F5D040a43'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '28'
  - '0x2a3dc2dea43a5cbed9ab44f00a89b1d3720a457ae8380efa509edc25d47d83c3'
  - '0x2ff59935fd825fa13ac9bcd5f93accee0c8efb60d556497d46b248f013c7f122'
  reverts: true
  says: the same call with a signature by another key reverts
  for:
  - what
- id: wrong-sig-stub
  call: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7B3459a9D3015e8F9b5974315f41c39F5D040a43'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '28'
  - '0x2a3dc2dea43a5cbed9ab44f00a89b1d3720a457ae8380efa509edc25d47d83c3'
  - '0x2ff59935fd825fa13ac9bcd5f93accee0c8efb60d556497d46b248f013c7f122'
  reverts: true
  override:
    '0x7b3459a9d3015e8f9b5974315f41c39f5d040a43':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same wrong-signature call reverts when the owner has code that answers the ERC-1271 magic value, so
    permit does not ask the owner
  for:
  - justification
  - what
- id: stub-answers
  call: '0x7b3459a9d3015e8f9b5974315f41c39f5d040a43'
  data: '0x1626ba7e'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub code at the owner returns the ERC-1271 magic value when asked
  override:
    '0x7b3459a9d3015e8f9b5974315f41c39f5d040a43':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: approve-call
  call: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  from: '0x7B3459a9D3015e8F9b5974315f41c39F5D040a43'
  is: 'true'
  says: approve succeeds when the holder calls it directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x928202f98f3d5c47194adf2316f8b3c38ae097bd'
  fn: is_killed()(bool)
  is: 'false'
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
- who: r-0x928202f9, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: Source line 573 asserts ecrecover(...) == _owner; no isValidSignature selector, stub-owner call reverts like wrong-sig; approve (line 527) needs no signature; supply 0, killed false."
  claims: "d353db6ce7df907cd714e2b7258f37530286a2f275b6449dc05cdd95fa5b3ce7"
related: []
---

## What happens

Permit accepts a signature if ecrecover returns the owner; it does not ask the owner's code through ERC-1271. A holder whose account takes real code loses permit; approve needs no signature. Total supply is 0, the killed flag is false, and a valid signature from an account without code is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x928202f98f3d5c47194adf2316f8b3c38ae097bd#code) asserts that ecrecover returns the owner.
- [approve](https://etherscan.io/address/0x928202f98f3d5c47194adf2316f8b3c38ae097bd#code) writes the caller's allowance with no signature.

## Reviewer notes

### Mechanism

ecrecover asserts the recovered address equals the owner. approve-call shows the direct path works from the holder; wrong-sig and wrong-sig-stub revert alike, so the owner's code is not asked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 and no-1271-legacy find no selector, and wrong-sig-stub reverts like wrong-sig though stub-answers returns the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
