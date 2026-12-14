---
id: liquiditygaugev6-9614b021-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; approve still works for a holder whose account has code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly, not by permit signature, before moving an account to real code; an EIP-7702 delegation
  keeps recovering.
evidence_level: source
checks:
- id: recover
  source: '0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 1099511627776
  - 28
  - '0x14b06a3749d275cfcb27418d82b1820d0aee80948103414f1fb5514912f5943e'
  - '0x1080c2e6219db3055c040e66bca31edc001db0cd0853a4e48c7fea8faa213746'
  is: true
  says: a valid signature by the owner's key is accepted
  for:
  - evidence-2
- id: plainbad
  call: '0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 1099511627776
  - 28
  - '0x14b06a3749d275cfcb27418d82b1820d0aee80948103414f1fb5514912f5943e'
  - '0x1080c2e6219db3055c040e66bca31edc001db0cd0853a4e48c7fea8faa213746'
  reverts: true
  says: a bad signature for an owner address with no code reverts
  for:
  - notes
- id: stubbad
  call: '0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 1099511627776
  - 28
  - '0x14b06a3749d275cfcb27418d82b1820d0aee80948103414f1fb5514912f5943e'
  - '0x1080c2e6219db3055c040e66bca31edc001db0cd0853a4e48c7fea8faa213746'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same bad signature still reverts when the owner address holds code that answers the ERC-1271 magic value
  for:
  - evidence-2
  - what
- id: apprstub
  call: '0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve succeeds from an address that holds that code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9'
  fn: is_killed()(bool)
  is: false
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
- who: r-0x9614b021, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == _owner (LiquidityGaugeV6.vy:573); stubbad/apprstub show code-holding owner not asked, approve works; valid shows path live."
  claims: "d7830d7b32ba333afbf3c7e0ea837305a67c65213fcdebfbbc074cb157990393"
related: []
---

## What happens

The permit function accepts a signature only if it recovers to the owner; it never asks the owner's account. An owner whose account takes real code loses permit, while approve still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9#code) compares the recovered address with the owner and has no other signature check.
- [The gauge](https://etherscan.io/address/0x9614b0210357014ba7e2c1fe5ae35825bccdd4d9) accepts a valid signature, while a bad one reverts for an owner address that holds code.

## Reviewer notes

### Mechanism

recover: permit requires the recovered address to equal the owner. valid: a signature by a key is accepted for that key. stubbad: the same call with a bad signature reverts for an owner address with and without code that answers the ERC-1271 magic value (plainbad), so the owner's code is never asked. apprstub: approve works from an address that holds that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch in permit: recover shows one signature check and stubbad shows a code-holding owner is not asked
- Ruled out: a closed path: valid shows permit accepts a valid signature at the block

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
