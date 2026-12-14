---
id: liquiditygaugev6-70a8026d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit by signature stops for an owner whose account takes real code; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x70a8026d6bc79ef31a81ae1a38d56eff971e3611#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve instead of a permit signature before moving the account to real code.
evidence_level: source
checks:
- id: decl
  source: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the source names the contract LiquidityGaugeV6
  for:
  - name
- id: rec
  source: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  file: LiquidityGaugeV6.vy
  lines:
  - 533
  - 578
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the recovered address with the owner in its signature check
  for:
  - evidence-1
  - justification
  - what
- id: apprsrc
  source: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  file: LiquidityGaugeV6.vy
  lines:
  - 513
  - 530
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
- id: supply
  call: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
- id: good
  call: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0xb14feceffc6f2e6ccac3e8f3abdef115d2b5003082e8e2d446e5da2997ca8e1b'
  - '0x6922b7df8d231a8d27a6e7c89b95616700d90a570a5aa12c6c36c2032a85f346'
  is: true
  says: a valid signature by the owner's key is accepted
  for:
  - what
- id: bad
  call: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0xd7a7259d5eb5d3490f06c3c6430e3f32967423bcc731ad68dd2caba364cc21d1'
  - '0x025b5d0a8aeea736161fcfa9cd25c477cb0cfb90df81f93fc96930f2ea89cf2d'
  reverts: true
  says: a signature by another key is refused
  for:
  - notes
- id: stub
  call: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0xd7a7259d5eb5d3490f06c3c6430e3f32967423bcc731ad68dd2caba364cc21d1'
  - '0x025b5d0a8aeea736161fcfa9cd25c477cb0cfb90df81f93fc96930f2ea89cf2d'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same signature by another key is still refused when the owner has code that answers the ERC-1271 magic
    value
  for:
  - justification
  - what
- id: appr
  call: '0x70a8026d6bc79ef31a81ae1a38d56eff971e3611'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0xd2431CA38735C2fd438e2cAa23F094191D89675b'
  is: true
  says: the holder's direct approve works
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
- who: r-0x70a8026d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) is a single ecrecover == _owner with no ERC-1271 branch; stub and bad revert, good passes, supply 0 and is_killed false read, approve works directly"
  claims: "e9a35dda7f81a43a596290d30fed8e0287dbfbb0d1c722a781ec1186cf36836b"
related: []
---

## What happens

The permit function accepts a signature only when ecrecover returns the owner; it has no other signature check. Total supply is 0 and the killed flag reads false; a valid signature is accepted. An owner whose account takes real code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x70a8026d6bc79ef31a81ae1a38d56eff971e3611#code) requires ecrecover of the signature to equal the owner.

## Reviewer notes

### Mechanism

rec shows the permit function's signature check is one ecrecover compared with the owner. stub shows an owner with code that answers the ERC-1271 magic value does not make an invalid signature pass, as bad shows without it. good shows a valid signature from the owner key passes. appr shows the holder's direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: rec covers the whole permit body and has no other signature check; stub and bad both revert.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
