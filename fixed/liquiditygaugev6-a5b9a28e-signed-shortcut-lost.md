---
id: liquiditygaugev6-a5b9a28e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code can no longer sign a permit, but approve from that holder
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by a direct call, not by signed permit, once your account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: ecr
  source: '0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve is a direct call by the holder
  for:
  - justification
- id: approve-call
  call: '0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: approve called by a holder returns true
  for:
  - action
  - justification
  - what
- id: permit-ok
  call: '0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 5
  - 4102444800
  - 27
  - '0x1c41407115c9bf2b924a9eb75b80e9430df939689c3ab8017a12e763732854a6'
  - '0x136e804e9ac7fd9fde6a85d28f0dc0f635216a1a3bcfc6923db95a0194c1872a'
  is: true
  says: a valid permit signature by a throwaway owner is accepted
  for:
  - what
- id: permit-bad
  call: '0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 6
  - 4102444800
  - 27
  - '0x1c41407115c9bf2b924a9eb75b80e9430df939689c3ab8017a12e763732854a6'
  - '0x136e804e9ac7fd9fde6a85d28f0dc0f635216a1a3bcfc6923db95a0194c1872a'
  reverts: true
  says: the same call with another value is refused
  for:
  - notes
- id: supply
  call: '0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - notes
- id: no1271
  selector: '0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa5b9a28e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''and total supply is 0'' is not a condition of permit; say plainly the gauge has no
    holders today (supply 0), deposits are still open (not killed), so this is dormant and a restart brings holders
    back'
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works. The first refuter wanted the card to call the gauge dormant and not read
    supply 0 as a condition of permit; the card states plain read values.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (LiquidityGaugeV6.vy:573); approve is a direct call (line 514, approve-call true); permit live (permit-ok), not killed, no ERC-1271 selector."
  claims: "9780bd68955b1123e6f8096543d6b18eb00fd64e35ea275aaab6ce44ad190997"
related: []
---

## What happens

The gauge accepts a permit only if ecrecover returns the owner, and total supply is 0. Holders whose accounts take real code lose permit; approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0xa5b9a28ed0760fde7f0e3539d60f34341538b4e7#code) requires ecrecover to equal the owner.

## Reviewer notes

### Mechanism

permit requires ecrecover of the digest to equal _owner (ecr). approve sets the allowance for the caller (approve-src, approve-call). A permit with a valid signature for a throwaway owner returns true at the block, and the same call with another value reverts (permit-ok, permit-bad). Total supply reads 0 and the killed flag false (supply, killed).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the code holds no isValidSignature selector (no1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
