---
id: liquiditygaugev6-b352c96c-signed-shortcut-lost
format: 2
title: Gauge permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve still works from that
  holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb352c96ceb4189b9801817243eb4887adf241905'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb352c96ceb4189b9801817243eb4887adf241905#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve with the direct approve call, not permit, before moving an account to real code; EIP-7702 delegations
  are unaffected.
evidence_level: onchain
checks:
- id: recover
  source: '0xb352c96ceb4189b9801817243eb4887adf241905'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  source: '0xb352c96ceb4189b9801817243eb4887adf241905'
  file: LiquidityGaugeV6.vy
  line: 547
  has: '@dev Supports smart contract wallets which implement ERC1271'
  says: the comment claims ERC-1271 support next to the ecrecover comparison
  for:
  - what
- id: permit-live
  call: '0xb352c96ceb4189b9801817243eb4887adf241905'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x45ABeEEB4f1dCBdbb08bDC240b8dDd62DA7A564A'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '4102444800'
  - '28'
  - '0xb105233f458de57c18f6915f0219083c28ee837fd40c693fa22590f2a13536e2'
  - '0x4880bae7696d20c2223ec5aba63d3722525ac6bfbe302caf1fc1c765cec47c00'
  is: 'true'
  says: a valid owner signature executes permit
  for:
  - justification
  - what
- id: nostub-bad
  call: '0xb352c96ceb4189b9801817243eb4887adf241905'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x45ABeEEB4f1dCBdbb08bDC240b8dDd62DA7A564A'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '4102444800'
  - '28'
  - '0xb105233f458de57c18f6915f0219083c28ee837fd40c693fa22590f2a13536e2'
  - '0xb105233f458de57c18f6915f0219083c28ee837fd40c693fa22590f2a13536e2'
  reverts: true
  says: an invalid signature is refused
  for:
  - notes
- id: stub-nolive
  call: '0xb352c96ceb4189b9801817243eb4887adf241905'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x45ABeEEB4f1dCBdbb08bDC240b8dDd62DA7A564A'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '4102444800'
  - '28'
  - '0xb105233f458de57c18f6915f0219083c28ee837fd40c693fa22590f2a13536e2'
  - '0xb105233f458de57c18f6915f0219083c28ee837fd40c693fa22590f2a13536e2'
  override:
    '0x45abeeeb4f1dcbdbb08bdc240b8ddd62da7a564a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0xb352c96ceb4189b9801817243eb4887adf241905'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x45ABeEEB4f1dCBdbb08bDC240b8dDd62DA7A564A'
  is: 'true'
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xb352c96ceb4189b9801817243eb4887adf241905'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: nothing is staked in the gauge
  for:
  - what
- id: killed
  call: '0xb352c96ceb4189b9801817243eb4887adf241905'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: the gauge is not killed
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb352c96c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); stub-nolive shows a code-holding owner is not asked; approve works directly; permit live, supply 0, not killed."
  claims: "8beeb5c3307df809ba178038b855853baeb060d05745f1465d623ad836efc91b"
related: []
---

## What happens

The gauge's permit accepts a holder's signature only when ecrecover returns the holder's own address. It never asks a holder with code through ERC-1271, though a comment says it does. A holder whose account takes real code loses permit; approve from that holder still works. Nothing is staked now.

## Evidence

- [permit](https://etherscan.io/address/0xb352c96ceb4189b9801817243eb4887adf241905#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

recover shows permit comparing ecrecover's result with the owner argument. permit-live shows a valid owner signature accepted. stub-nolive shows an invalid signature still refused when the owner has code answering the ERC-1271 magic value; nostub-bad is the same call without that code. approve shows the direct call from the holder succeeds. supply shows nothing staked; killed shows the gauge not killed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no1271 shows the only mention is a comment; stub-nolive shows a code-holding owner is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
