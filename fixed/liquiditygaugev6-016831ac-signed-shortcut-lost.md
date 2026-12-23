---
id: liquiditygaugev6-016831ac-signed-shortcut-lost
format: 2
title: Permit signatures fail for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x016831ace15582d81b50927d2755a4487acf8082'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x016831ace15582d81b50927d2755a4487acf8082#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: permit-ec
  source: '0x016831ace15582d81b50927d2755a4487acf8082'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x016831ace15582d81b50927d2755a4487acf8082'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - justification
  - what
- id: approve-call
  call: '0x016831ace15582d81b50927d2755a4487acf8082'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - 1
  from: '0x00000000000000000000000000000000000b0b0b'
  is: true
  says: approve succeeds when called by an account directly
  for:
  - justification
  - what
- id: no1271
  call: '0x016831ace15582d81b50927d2755a4487acf8082'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x00000000000000000000000000000000000b0b0b'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: permit reverts for an owner whose code answers the ERC-1271 magic value
  for:
  - what
- id: stub-answers
  call: '0x00000000000000000000000000000000000a11ce'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub in no1271 answers ERC-1271's magic value when it is called
  for:
  - notes
- id: supply
  call: '0x016831ace15582d81b50927d2755a4487acf8082'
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
- who: r-0x016831ac, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit accepts only an ECDSA recovery equal to the owner (no ERC-1271 branch),
    approve works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (LiquidityGaugeV6.vy:573), approve needs no signature (:527, approve-call true), no1271 reverts, totalSupply 0 states the dormant path."
  claims: "0841a97d4625eda1d470e0c1e0c03b387173278271d793cf19470d089978bbc2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover to return the owner and still reverts with a stub that does answer ERC-1271; approve needs no signature; every check holds at the block"
  claims: "41c75f4c701b2850ea49e6d96d4e46d30be050384f008cd416f15f11864a56c4"
related: []
---

## What happens

The permit function accepts an allowance only if ECDSA recovery returns the owner, with no ERC-1271 branch. A holder whose account takes real code can no longer sign permits; approve from the holder still works. The permit path is dormant: the total supply is 0, so no holder exists yet.

## Evidence

- [permit](https://etherscan.io/address/0x016831ace15582d81b50927d2755a4487acf8082#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit-ec: the signature digest is recovered with ecrecover and compared with the owner. no1271: with owner code that answers the magic value, the call still reverts. approve-src and approve-call: approve needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no1271 shows a revert with answering code at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4898: the ERC-1271 stub in no1271 never gave the magic value; it is replaced by one that does (stub-answers), and permit still reverts.
