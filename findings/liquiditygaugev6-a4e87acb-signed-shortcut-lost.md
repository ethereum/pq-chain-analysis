---
id: liquiditygaugev6-a4e87acb-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; approve still works from the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by a direct call instead of a permit signature before moving the account to real code.
evidence_level: source
checks:
- id: recov
  source: '0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: sig
  call: '0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0x50749bc2a978256432da60950f579e99cc56eba17573315ca04f34b33012d991'
  - '0x2b3d1cecbc2de3ef1aa085e7d5f15d76aa3966d5c5cebf590c7ad935735e47a8'
  is: 'true'
  says: a valid signature by the owner's key is accepted
  for:
  - what
- id: stubbad
  call: '0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0x50749bc2a978256432da60950f579e99cc56eba17573315ca04f34b33012d991'
  - '0x2b3d1cecbc2de3ef1aa085e7d5f15d76aa3966d5c5cebf590c7ad935735e47a8'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: a bad signature for an owner whose code answers the ERC-1271 magic value reverts
  for:
  - what
- id: approve
  call: '0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: an address holding that code can approve by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b'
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
- who: r-0xa4e87acb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573) with no ERC-1271 branch; stubbad reverts, approve works directly; supply 0 and killed false are read."
  claims: "10b98380ff55c88e4fd82f73487c09a7346e9819e67ec36569e3feccd513418f"
related: []
---

## What happens

Permit accepts a signature that recovers to the owner. An owner address holding code that answers ERC-1271 is not asked: a bad signature reverts. Approve by a direct call works from that address. Total supply reads 0; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xa4e87acb6e9cce4a68fe307112a8f6824c6e5e6b#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

recov shows permit compares the recovered address with the owner; sig shows a valid signature is accepted; stubbad shows a bad signature from an owner address with ERC-1271-answering code reverts; approve and appr show the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: stubbad reverts for a bad signature even though the owner answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
