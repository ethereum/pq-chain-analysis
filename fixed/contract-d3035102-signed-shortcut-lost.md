---
id: contract-d3035102-signed-shortcut-lost
format: 2
title: TEST holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  code: bytecode
  code_url: https://etherscan.io/address/0xd3035102c9e094bf317c882b740b890e2811ce1d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd1ff82f1553ac34c03bd30b4e209bb8e893fba1d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to grant allowances with approve, not permit, before they move their accounts to real code.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - what
- id: owner
  call: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  fn: owner()(address)
  is: '0xd1ff82f1553ac34c03bd30b4e209bb8e893fba1d'
  says: owner() returns 0xd1ff82f1 at the block
  for:
  - what
- id: ownerbal
  call: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd1ff82f1553ac34c03bd30b4e209bb8e893fba1d'
  is: '9999994753660582280514'
  says: the owner holds 9999994753660582280514 base units of the token
  for:
  - what
- id: supply
  call: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the total supply is 10,000 whole tokens (18 decimals)
  for:
  - what
- id: ecr
  bytecode: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  has: 60208060805f60015afa93853d5103
  says: permit calls precompile 1 with all gas and compares the result with the owner
  for:
  - evidence-1
  - justification
  - what
- id: inv
  bytecode: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  has: 63ddafbaef5f526004601cfd
  says: a signer other than the owner reverts with InvalidPermit
  for:
  - evidence-1
  - justification
  - what
- id: expired
  bytecode: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  has: 631a15a3cc5f526004601cfd
  says: permit reverts with PermitExpired after the deadline
  for:
  - notes
- id: permit2
  bytecode: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  has: 633f68539a5f526004601cfd
  says: permit reverts with Permit2AllowanceIsFixedAtInfinity for Permit2 below the maximum
  for:
  - notes
- id: no1271
  bytecode: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: permitsel
  selector: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - notes
- id: approvesrc
  bytecode: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  has: 637f5e9f20600c52335f52
  says: approve keys the allowance slot by the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approvetx
  tx: '0x5135f28143e8eac2b6f5472d1d0e869144987afded4956a0227b2213dc4d457a'
  to: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  ok: true
  says: a direct approve call to this token succeeded
  for:
  - action
  - evidence-2
- id: validcall
  call: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  data: '0xd505accf000000000000000000000000b8bea25c28247c10ac97c2a79e285a6b944e763b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c113e70dfea0df41ca2e6a4e0d4e5f4ed6d122fd2c307ecf6415fc3984e5a1f851d40cbbbef94f8b337d64d6bf4ea20564ea78f93e2851672dfb0f5cc4a3e429e'
  is: 0x
  says: a permit signed by a fresh plain account succeeds at the block
  for:
  - what
- id: badcall
  call: '0xd3035102c9e094bf317c882b740b890e2811ce1d'
  data: '0xd505accf000000000000000000000000d1ff82f1553ac34c03bd30b4e209bb8e893fba1d000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c13ee963981c3b244f96609a26e590773c8f2f91bd084479ee85e3f5031ac92065fb5448e55e4680a06219b737ee84ba2d8fbf72586f17173665f0f088c1eaa76'
  reverts_with: '0xddafbaef'
  says: a permit for the owner signed by another key reverts with InvalidPermit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3035102, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only permit with no 1271 (ecr, inv, no1271), live per validcall/badcall at the block; direct approve keyed by caller (approvesrc) and tx 0x5135f281 calls approve (0x095ea7b3)"
  claims: "f8a388dd532accfc1ae75183a2f6026530f74c74fb2d762dca1b623c58daafab"
related: []
---

## What happens

This TEST token lets a holder approve a spender by a permit signed with ECDSA only, or by a direct approve call. Permit is live: it accepts a valid signature at the block, and the owner holds almost all the supply. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it.

## Evidence

- [Bytecode](https://etherscan.io/address/0xd3035102c9e094bf317c882b740b890e2811ce1d#code): permit recovers the signer with the ECDSA precompile, reverts unless it is the owner, and never asks ERC-1271.
- [A direct approve call](https://etherscan.io/tx/0x5135f28143e8eac2b6f5472d1d0e869144987afded4956a0227b2213dc4d457a) to this token succeeded with no signature.

## Reviewer notes

### Mechanism

permit (0xd505accf) reverts with Permit2AllowanceIsFixedAtInfinity when the spender is Permit2 and the value is not the maximum, and with PermitExpired after the deadline. It then builds the EIP-712 digest, calls the precompile at address 1 with all remaining gas, and reverts with InvalidPermit unless the recovered address equals the owner argument. approve (0x095ea7b3) sets the caller's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas.
- Ruled out: an ERC-1271 path for holders with real code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a closed path: a permit signed by a fresh plain account succeeds at the block, and a permit for the owner signed by another key reverts with InvalidPermit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
