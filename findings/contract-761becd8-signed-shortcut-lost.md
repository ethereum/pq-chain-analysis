---
id: contract-761becd8-signed-shortcut-lost
format: 2
title: Doomer Girl token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; the direct approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  name: "DoomerGirl"
  code: verified
  code_url: https://etherscan.io/address/0x761becd835828149915defa6bc12e5a2c9cdd66b#code
  copies: 17
  family: ec2f7728089c6e9d1879a9c55c633b1e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: ecrecover
  bytecode: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  has: 60019060a0016020604051602081039080840390855afa
  says: permit calls the precompile at address 1 with all the gas (GAS before STATICCALL)
  for:
  - evidence-1
  - what
- id: good-sig
  call: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000b0'
  - '1'
  - '99999999999'
  - '28'
  - '0x1b99d8f1e573850d58c1a8fc0b3e8b036df484932dc4d693590a82c8f4ecdffe'
  - '0x14683c7141b9a0c4abe0f430ded96bb6012f83ebe94992526d1323b8d191b730'
  is: []
  says: a permit signed with the owner's ECDSA key is accepted
  for:
  - what
- id: bad-owner
  call: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c1'
  - '0x00000000000000000000000000000000000000b0'
  - '1'
  - '99999999999'
  - '28'
  - '0x1b99d8f1e573850d58c1a8fc0b3e8b036df484932dc4d693590a82c8f4ecdffe'
  - '0x14683c7141b9a0c4abe0f430ded96bb6012f83ebe94992526d1323b8d191b730'
  reverts_with: '0x4b800e46000000000000000000000000dc8425e0715989cbe97c8cb4afed9f3d8687e23600000000000000000000000000000000000000000000000000000000000000c1'
  says: 'the same signature naming another owner reverts: the recovered address must be the owner'
  for:
  - justification
  - what
- id: no-1271-sim
  call: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c1'
  - '0x00000000000000000000000000000000000000b0'
  - '1'
  - '99999999999'
  - '28'
  - '0x1b99d8f1e573850d58c1a8fc0b3e8b036df484932dc4d693590a82c8f4ecdffe'
  - '0x14683c7141b9a0c4abe0f430ded96bb6012f83ebe94992526d1323b8d191b730'
  override:
    '0x00000000000000000000000000000000000000c1':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: '0x4b800e46000000000000000000000000dc8425e0715989cbe97c8cb4afed9f3d8687e23600000000000000000000000000000000000000000000000000000000000000c1'
  says: 'an owner whose code answers ERC-1271 with the magic value is not asked: the wrong signature still reverts'
  for:
  - justification
  - what
- id: tname
  call: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  fn: name()(string)
  is: Doomer Girl
  says: the token's name is Doomer Girl
  for:
  - what
- id: tsupply
  call: '0x761becd835828149915defa6bc12e5a2c9cdd66b'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: its total supply is 100 billion tokens (18 decimals)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-761becd8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Doomer Girl token holders whose accounts take real code lose permit. A permit that recovers the
    holder with ECDSA only, with a direct approve beside it: PQ-19 INFORMATIONAL (a migration notice), was LOW.
    Filed as candidate. Corrected after the first reviewer''s rejection (a title word or description no check read:
    removed, or backed by a name or supply check). Refuter agreed.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit and approve selectors, bad-owner and no-1271-sim reverts, and tname 'Doomer Girl' all pass on the node; PQ-19 matches: signed permit lost for real-code owners, direct approve stays."
  claims: "65afb0a6980499d009b5cca27439f44f10f8ee7701d6c3503c4cb7064629cd36"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the live owner-signed permit, the owner-bound revert, the ERC-1271 stub override that changes nothing and the direct approve are all checked at the block"
  claims: "5465880db36e0c9e9c2df46950ea267ae24159ac083d4cb20c1fad4ec3cfc84d"
related: []
---

## What happens

This Doomer Girl token lets a holder set an allowance by an ECDSA-signed permit, or by calling approve. The permit reverts unless the recovered signer is the holder, and it never asks the holder's account. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working.

## Evidence

- [Code](https://etherscan.io/address/0x761becd835828149915defa6bc12e5a2c9cdd66b#code) has permit and approve, and calls the ecrecover precompile with all the gas.

## Reviewer notes

### Mechanism

From bytecode: permit(owner,spender,value,deadline,v,r,s) calls the precompile at address 1 (all gas, 160-byte input) and reverts with 0x4b800e46(recovered,owner) unless the recovered address is the owner. A simulated permit with a valid signature by a test key passes; the same signature naming another owner reverts with the recovered address. A simulated owner with ERC-1271 code that returns the magic value does not rescue a wrong signature, so the account is never asked. approve is a direct call that sets the caller's allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: ERC-1271 path: no 1271 selector in the code, and a simulated owner with code returning the magic value is not asked (call check).
- Ruled out: A fixed-gas recovery: the call passes GAS (all gas), so no PQ-14.
- Ruled out: No owner() function; nothing found that holds funds here: the token's own balance is 0. Not claimed beyond that.
- Ruled out: The 17 copies of this code are other addresses with their own state; not read here.

### Questions

- The comparison of the recovered address with the owner is read from behaviour (simulations), not source lines. A reader with the verified source of a copy can add the source lines.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
