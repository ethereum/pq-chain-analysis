---
id: liquiditygaugev6-4d7ecbb9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops; the holder can still approve directly, so this is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Holders who will move their account to real code should approve spenders directly instead of signing permits.
evidence_level: source
checks:
- id: recover
  source: '0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x8171739049099e8c3526a8967d2ea88a4fc38b17eca7ea4cd6d8f7686cf0c990'
  - '0x58879e606681c39e4db6af06c46178d7bd6d89c145c95763c84042f141b720f9'
  is: 'true'
  says: a valid signature by a throwaway key passes permit today
  for:
  - what
- id: stub-bad
  call: '0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an invalid signature fails permit even when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: nostub-bad
  call: '0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same invalid signature fails permit when the owner has no code
  for:
  - what
- id: approve
  call: '0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  is: 'true'
  from: '0x2222222222222222222222222222222222222222'
  says: a direct approve from a caller returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0'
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
- who: r-0x4d7ecbb9, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); valid/stub-bad/nostub-bad/approve/supply/killed checks all returned as stated"
  claims: "b2745d1e6a288bcddeef555eb1bc00c31493cf55b385c5aeea16c667ffcab5c7"
related: []
---

## What happens

The permit function accepts a signature only when ecrecover returns the owner, and asks no other signature check. A holder whose account takes real code loses permit; approve from the holder still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x4d7ecbb9e3697e937c2b66de5b1e660d4cf8c4d0#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

recover: the permit function requires the ecrecover result to equal the owner. valid: a valid signature by a throwaway key passes. stub-bad vs nostub-bad: the same call with an invalid signature reverts both with and without code answering the ERC-1271 magic value at the owner. approve: a direct approve from any caller returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub-bad and nostub-bad revert alike, so the owner's code is not asked (differential on the owner's code only).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
