---
id: liquiditygaugev6-a8a7b13e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signed permit stops for an owner whose account takes real code; the holder's direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa8a7b13e5cd5feaa8617610544e83196b2f43ead#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly from the account instead of by signed permit before moving it to real code.
evidence_level: source
checks:
- id: name
  source: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: eco
  source: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve writes the allowance for the caller
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - 27
  - '0x489901fb7af5d6e18ef178baff0e3f0c6245655d99c1f1092ceb02ecd9c05870'
  - '0x69af7825324c1ab9ae9c92b1acd2de157fd16aca9c2654c34a8eeb651e3e1d78'
  is: true
  says: permit returns true for a signature of the owner's key
  for:
  - what
- id: wrong
  call: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - 27
  - '0xd9ec3216ec900c020996fa544bbdc85bcd8401f8da002cf649211cedf763922e'
  - '0x37e338c7768280f454e6379d4d959b030f55876ebb94c0f048b843293e7488cf'
  reverts: true
  says: permit reverts for a signature of another key
  for:
  - what
- id: stubwrong
  call: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - 27
  - '0xd9ec3216ec900c020996fa544bbdc85bcd8401f8da002cf649211cedf763922e'
  - '0x37e338c7768280f454e6379d4d959b030f55876ebb94c0f048b843293e7488cf'
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with ERC-1271-answering code at the owner, the same wrong-key permit still reverts
  for:
  - notes
- id: approve
  call: '0xa8a7b13e5cd5feaa8617610544e83196b2f43ead'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve returns true from an account holding that code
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
- who: r-0xa8a7b13e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: approve is not the only direct path; increaseAllowance and decreaseAllowance also work
    from an account with code, so the card should say direct allowance calls (approve, increaseAllowance) stay open
    (the card was edited after this answer)'
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works. The first refuter objected to ''only the direct approve stays open'' (increaseAllowance
    also needs no signature); the author reworded the card and resubmitted.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); valid/wrong/stubwrong calls and approve (line 527) from code-holding account settle every claim; path live (killed false)."
  claims: "0093a89d0be350a656305ab56b1b3132c26d9272b960f767d84f3d7616aa793a"
related: []
---

## What happens

The permit function accepts a signature only when ecrecover returns the named owner. Total supply reads 0 and the killed flag reads false; a valid signature is accepted. Once EIP-8151 applies, an owner with real code can no longer permit; the holder's direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0xa8a7b13e5cd5feaa8617610544e83196b2f43ead#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

eco shows permit compares the ecrecover result with the owner; valid shows a signature from the owner's key is accepted and wrong shows another key's is refused; stubwrong shows an owner whose code answers the ERC-1271 magic value is refused with a wrong-key signature; appr and approve show the direct act.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: supply and killed read the state at the block; nothing else was read about other paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
