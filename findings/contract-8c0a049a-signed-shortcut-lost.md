---
id: contract-8c0a049a-signed-shortcut-lost
format: 2
title: ENSStrategy token holders with real code lose gasless permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for holders whose accounts take real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c0a049a4cf00c9849f23f6b851ed4ac1036ca56'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c0a049a4cf00c9849f23f6b851ed4ac1036ca56#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafa9e15bd0321eb698d1c9365d90e32ffa0764c4'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve by a direct call instead of permit before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x8c0a049a4cf00c9849f23f6b851ed4ac1036ca56'
  fn: name()(string)
  is: ENSStrategy
  says: the token names itself ENSStrategy on chain
  for:
  - what
- id: recover
  bytecode: '0x8c0a049a4cf00c9849f23f6b851ed4ac1036ca56'
  has: 60208060805f60015afa8c3d5114
  says: the code calls precompile 1 with all remaining gas and compares the returned address with a stack value
    (the owner argument)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x8c0a049a4cf00c9849f23f6b851ed4ac1036ca56'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ca38ab883f3d9734a37cb44d2a23ce6dd09aedf2392302e1f0132b80c0acd26a82c5fd7f46f64e491b4d5d834e6dcce70b5d51d3d0910dec94895666b7e3f0d74'
  is: 0x
  says: a permit signed with ECDSA by the owner it names (0xf39f...2266) is accepted
  for:
  - justification
  - what
- id: permit-other
  call: '0x8c0a049a4cf00c9849f23f6b851ed4ac1036ca56'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ca38ab883f3d9734a37cb44d2a23ce6dd09aedf2392302e1f0132b80c0acd26a82c5fd7f46f64e491b4d5d834e6dcce70b5d51d3d0910dec94895666b7e3f0d74'
  reverts_with: '0xddafbaef'
  says: 'the same signature naming another owner reverts with InvalidPermit: the recovered signer must be the owner
    named'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8c0a049a4cf00c9849f23f6b851ed4ac1036ca56'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  call: '0x8c0a049a4cf00c9849f23f6b851ed4ac1036ca56'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any account can set an allowance by a direct approve, without a signature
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
- who: r-8c0a049a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ENSStrategy token (ENSTR, unverified, Solady-style permit): permit by ECDSA only, InvalidPermit
    otherwise; approve works directly. INFORMATIONAL PQ-19 notice, not LOW. Bytecode evidence, so a candidate. Refuter
    agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers via precompile 1 at 0x22d9 and compares with the owner arg; permit-ok passes, permit-other reverts 0xddafbaef, direct approve returns true, no 1271 selector"
  claims: "369e9390377edd378fe96ea981dc6694dbd2bd2cb1fc75c15490ce2bf7b7b16f"
related: []
---

## What happens

The ENSStrategy token lets a holder approve a spender by a signed permit, which it checks with ECDSA against the holder named in the call. A holder whose account takes real code loses this signed approval; an EIP-7702 delegation keeps working, and a direct approve stays open.

## Evidence

- The [contract's code](https://etherscan.io/address/0x8c0a049a4cf00c9849f23f6b851ed4ac1036ca56#code) recovers the permit signer and reverts with InvalidPermit unless it is the holder named; it has no other signature check.

## Reviewer notes

### Mechanism

The code is unverified. Its one call to the ecrecover precompile (offset 0x22d9) follows the Solady ERC20 permit layout: it stores the digest, v, r and s, calls address 1 with all remaining gas, and compares the returned address with the owner argument; a mismatch reverts with InvalidPermit (0xddafbaef). Executed at the block: a permit for owner 0xf39f...2266 signed by that key succeeds, and the same signature with another owner reverts with 0xddafbaef. A direct approve from any account returns true, so the same allowance can be set without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e does not occur in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: other signed paths: the code has one call to the precompile; the other five STATICCALLs go to external contracts with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
