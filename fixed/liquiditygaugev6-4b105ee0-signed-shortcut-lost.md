---
id: liquiditygaugev6-4b105ee0-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path is lost; a direct approve still works, and the permit is dormant at the block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4b105ee09859c15e8312586c03f62df026a1fdeb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once the account takes real code.
evidence_level: source
checks:
- id: ecr
  source: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  says: total supply is 0
  fn: totalSupply()(uint256)
  is: 0
  for:
  - justification
  - what
- id: killed
  call: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  says: the killed flag reads false
  fn: is_killed()(bool)
  is: false
  for:
  - what
- id: good
  call: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  says: permit passes for the owner's own signature when the owner has no code
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x26d70333083606fbd7792af418251126ccdb161700c8f246cb46b892cb0f6bbc'
  - '0x678e1359cb44d6494b885ffc1a3facf11ba5ca93c76f82dcc13f6a5f1b193707'
  is: true
  for:
  - notes
- id: goodstub
  call: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  says: the same call passes when the owner has code that answers the ERC-1271 magic value
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x26d70333083606fbd7792af418251126ccdb161700c8f246cb46b892cb0f6bbc'
  - '0x678e1359cb44d6494b885ffc1a3facf11ba5ca93c76f82dcc13f6a5f1b193707'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  for:
  - what
- id: bad
  call: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  says: permit with another key's signature reverts when the owner has no code
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xbeccc0e699d8e9fefc20ec606a4a89994d10d3f9ac99de7b2f546304f7431917'
  - '0x4b70d9b97b97fb270d5e1595ca4b5ef744c503fb68bab8766fc347f0f3d94480'
  reverts: true
  for:
  - notes
- id: badstub
  call: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  says: the same call still reverts when the owner has code that answers the ERC-1271 magic value, so no ERC-1271
    answer is used
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xbeccc0e699d8e9fefc20ec606a4a89994d10d3f9ac99de7b2f546304f7431917'
  - '0x4b70d9b97b97fb270d5e1595ca4b5ef744c503fb68bab8766fc347f0f3d94480'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  for:
  - what
- id: approve
  call: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  says: the owner can approve a spender with a direct call
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  is: true
  for:
  - action
  - justification
- id: approvestub
  call: '0x4b105ee09859c15e8312586c03f62df026a1fdeb'
  says: the direct approve also passes from an owner that has code
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  from: '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  is: true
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
- who: r-0x4b105ee0, the row's refuter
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
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == owner (LiquidityGaugeV6.vy:573); badstub shows no ERC-1271 path, approve works from code; supply 0, killed false state the path."
  claims: "c0dbdf1b5e6cf140550648e740fd0465e210811bdc04cd4a3f304676d64b12bb"
related: []
---

## What happens

A permit is accepted only if ecrecover returns the owner; there is no other signature check. An owner whose account takes real code stops being recovered under EIP-8151, so its permits fail; a direct approve still works. Total supply is 0 at the block; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x4b105ee09859c15e8312586c03f62df026a1fdeb#code) requires ecrecover to return the owner.

## Reviewer notes

### Mechanism

ecr shows permit's only signature check is ecrecover equal to the owner. good and bad show a valid signature passes and another key's reverts; goodstub and badstub show owner code answering the magic value changes neither result. approve and approvestub show the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: badstub reverts although the owner's code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
