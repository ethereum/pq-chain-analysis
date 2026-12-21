---
id: taxtoken-b5f69901-signed-shortcut-lost
format: 2
title: TaxToken holders whose accounts take real code lose gasless permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  name: TaxToken
  code: bytecode
  code_url: https://etherscan.io/address/0xb5f69901da8dda077ac724622fc079733d978eb4#code
  copies: 2
  family: c31c49bda2f439139151178c40699a97
  upgradeable: 'no'
  admin: '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  fn: name()(string)
  is: TaxToken
  says: the token's on-chain name is TaxToken
  for:
  - name
  - what
- id: permit-sel
  selector: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: recover
  bytecode: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  has: 60805f60015afa8c3d5114
  says: permit staticcalls the ecrecover precompile with all gas and compares the result with the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  has: 63ddafbaef5f526004601cfd
  says: on a mismatch the code reverts with InvalidPermit()
  for:
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xddafbaef'
  says: a permit with a future deadline and a wrong signature reaches the signature check and reverts with InvalidPermit
    at the block
  for:
  - evidence-1
  - what
- id: permit-expired
  call: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '1'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x1a15a3cc'
  says: a permit past its deadline reverts with PermitExpired
  for:
  - what
- id: no1271
  bytecode: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271oz
  bytecode: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-2
  - what
- id: approve
  call: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
  is: true
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token's supply at the block
  for:
  - what
- id: self-bal
  call: '0xb5f69901da8dda077ac724622fc079733d978eb4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5f69901da8dda077ac724622fc079733d978eb4'
  is: '1000000000000000000000000000'
  says: the contract's own balance equals the whole supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5f69901, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via all-gas staticcall to 0x01 and reverts InvalidPermit at the block (live), no 1271 selector, and a direct approve from the holder returns true: PQ-19 fits"
  claims: "d4b9bc7c46a70b3e78757b95e3db83d4d450ab244e2153b0306e3e27917c3a01"
related: []
---

## What happens

TaxToken lets a holder approve a spender by a direct approve call or by an ECDSA-signed permit, which runs at the block. Permit has no ERC-1271 path, so a holder whose account takes real code loses it; approve still works. The contract itself holds the whole supply.

## Evidence

- The [contract's unverified code](https://etherscan.io/address/0xb5f69901da8dda077ac724622fc079733d978eb4#code) recovers the permit signer and reverts with InvalidPermit unless it is the holder.
- The [code](https://etherscan.io/address/0xb5f69901da8dda077ac724622fc079733d978eb4#code) has no ERC-1271 call; approve takes no signature.

## Reviewer notes

### Mechanism

Unverified Solady-style ERC20 named TaxToken. permit (selector 0xd505accf) reverts with PermitExpired (0x1a15a3cc) once the deadline has passed, then staticcalls the ecrecover precompile (address 1) forwarding all gas, compares the returned address with the owner argument, and reverts with InvalidPermit (0xddafbaef) on a mismatch. At the block a permit with a future deadline and a wrong signature reaches that comparison and reverts with InvalidPermit, so the path runs; nothing pauses it before the signature check. Under EIP-8151 the precompile returns nothing for an owner with real code, so permit reverts for that owner. approve (0x095ea7b3) sets the allowance for the caller with no signature and returns true. The contract's own balance equals the total supply of 1e27 units.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor the shifted form 0x0b135d3f.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 1, GAS, STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a paused or closed permit: a call with a future deadline reaches the signature check and reverts with InvalidPermit, not an earlier guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
