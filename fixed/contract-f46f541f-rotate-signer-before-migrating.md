---
id: contract-f46f541f-rotate-signer-before-migrating
format: 2
title: Signed call checks the signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: No ERC-1271 selector in the code; a call to precompile 1 is present; paused today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  code: bytecode
  code_url: https://etherscan.io/address/0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1#code
  proxy_of: '0x5eff3e6571f7d801760ab79bc3111dd013ecaedb'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005eff3e6571f7d801760ab79bc3111dd013ecaedb'
  says: the proxy runs the implementation at 0x5eff3e65
  for:
  - evidence-1
- id: signer-slot
  storage: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000035'
  is: '0x000000000000000000000000c45983a02c1662078c4fe4404a05805f0eeb58ff'
  says: storage slot 0x35 holds the signer account
  for:
  - justification
  - what
- id: signer-code
  code: '0xc45983a02c1662078c4fe4404a05805f0eeb58ff'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0xc45983a02c1662078c4fe4404a05805f0eeb58ff'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: paused
  call: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the call with selector 0x5c975abb returns true
  for:
  - justification
  - what
- id: entry-paused
  call: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  data: '0x635398610000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417c14b0d194cff5bf1fc1e46c8e68321d8a578db5236da3c7bc19676a92a1fad72df0621cadfb4b0cd4e900ba0f6e68dfa1183d9287407990a2ff405a5c5a669a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000035': '0x000000000000000000000000109252f31f8f780cb50425603c35e8e8a7322a01'
  reverts_with: '0xd93c0665'
  says: with the throwaway key as signer, the signed call reverts with the pause error while paused
  for:
  - what
- id: entry-own
  call: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  data: '0x635398610000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417c14b0d194cff5bf1fc1e46c8e68321d8a578db5236da3c7bc19676a92a1fad72df0621cadfb4b0cd4e900ba0f6e68dfa1183d9287407990a2ff405a5c5a669a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000035': '0x000000000000000000000000109252f31f8f780cb50425603c35e8e8a7322a01'
        '0xcd5ed15c6e187e77e9aee88184c21f4f2182ab5827cb3b7e07fbedcd63f03300': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa3281672'
  says: with the throwaway key as signer, the call passes the signature check and hits a later error
  for:
  - justification
  - what
- id: entry-other
  call: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  data: '0x635398610000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417533b31d197401a14db287dfb19229a5d4b13a9664ba4aaedf8e03cb8a9bc1d57b2b225c4bb2fd07eb6cf8846058538b80df03606b7a0c97b404600d1832b4941c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  override:
    '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000035': '0x000000000000000000000000109252f31f8f780cb50425603c35e8e8a7322a01'
        '0xcd5ed15c6e187e77e9aee88184c21f4f2182ab5827cb3b7e07fbedcd63f03300': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same call signed by another key reverts with error 0x8baa579f
  for:
  - justification
  - what
- id: admin-role
  call: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  data: '0x91d14854000000000000000000000000000000000000000000000000000000000000000000000000000000000000000048404063ce801f30357347dbbc6f8ec8eb7ebf72'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the account 0x4840... holds the admin role 0x00
  for:
  - what
- id: setter-admin
  call: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  data: '0x56ce180a00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  is: 0x
  says: a call with selector 0x56ce180a from the admin-role account does not revert
  for:
  - what
- id: setter-stranger
  call: '0xf46f541f3daf74d2ac46390ad6ba07eafed45aa1'
  data: '0x56ce180a00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: '0xe2517d3f00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call from another account reverts with error 0xe2517d3f naming the admin role
  for:
  - what
- id: no-1271-r
  bytecode: '0x5eff3e6571f7d801760ab79bc3111dd013ecaedb'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation code
  for:
  - justification
- id: ecrecover-allgas
  bytecode: '0x5eff3e6571f7d801760ab79bc3111dd013ecaedb'
  has: 60015afa
  says: the implementation calls precompile 1 forwarding all gas (PUSH1 1, GAS, STATICCALL)
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xf46f541f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: No ERC-1271 selector in the code; a call to precompile 1 is present; paused
    today. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer-slot 0x35 read plus the entry-own/entry-other override pair (only the signature differs: later error vs 0x8baa579f), paused=true, signer-code/nonce and admin-role/setter checks back every sentence"
  claims: "63fdb0464b90e8f49c4b856c9803fee664e7e76590bc6957758f62fe346638b1"
related: []
---

## What happens

A signed call checks its signature against one stored signer account. That account holds no code and has sent no transactions. The contract is paused; the signed call reverts. The admin-role account can call selector 0x56ce180a; another account's call reverts.

## Evidence

- [Implementation bytecode, no verified source](https://etherscan.io/address/0x5eff3e6571f7d801760ab79bc3111dd013ecaedb#code) run by this proxy.

## Reviewer notes

### Mechanism

entry-own and entry-other differ in the signature; storage slot 0x35 (signer-slot) is the compared value; no-1271-r and ecrecover-allgas read the implementation's code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: entry-paused: the paused state reverts the signed call before the signature check.

### Questions

- What the call with selector 0x56ce180a writes is not shown by a check; other signed entries are unread.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
