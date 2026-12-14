---
id: contract-b50b6393-signed-shortcut-lost
format: 2
title: Saitamask pool-share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  code: bytecode
  code_url: https://etherscan.io/address/0xb50b6393005e6c95f7b8f77034377efa054c595f#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: name()(string)
  is: Saitamask
  says: the token's name() is Saitamask
  for:
  - what
- id: token0
  call: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: token0()(address)
  is: '0x8B3192f5eEBD8579568A2Ed41E6FEB402f93f73F'
  says: the pool's first token
  for:
  - what
- id: token1
  call: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: token0-sym
  call: '0x8b3192f5eebd8579568a2ed41e6feb402f93f73f'
  fn: symbol()(string)
  is: SAITAMA
  says: the first token's symbol is SAITAMA
  for:
  - what
- id: pair
  call: '0xf2d689000f150fe3b643041ad99f3e235284aa19'
  fn: getPair(address,address)(address)
  args:
  - '0x8B3192f5eEBD8579568A2Ed41E6FEB402f93f73F'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  says: the factory lists this address as the SAITAMA-WETH pool
  for:
  - what
- id: supply
  call: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: totalSupply()(uint256)
  is: '207589960603943878927'
  says: the share token has a supply at this address
  for:
  - notes
- id: ecrec
  bytecode: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  has: 6020604051602081039080840390855afa
  says: the code calls the precompile at address 1 forwarding all its gas
  for:
  - what
- id: permit-ok
  call: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xC59EF336608a8C43C919374930e5cA210514E960'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 28
  - '0xc57cd34213498117bf6dbfea69bb99c4b1d9fba0d6bdf44686e00bbccb87dac7'
  - '0x3743646828fd2672e59b341bc25214f8bc6bad299606fb495f9e3e8edd0e9f82'
  is: []
  says: 'permit runs, no revert, for a throwaway key''s valid signature for its own account: the path is live'
  for:
  - action
  - evidence-1
  - what
- id: permit-stub
  call: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0xafcfe990503454340cf4c3a467359da35bcaaf595d3bb9f2c2d30f4f4de5d831'
  - '0x63979f767f6f08fe46f8fb422d0088d7d2d314f5bf74ec94c328ca6c443ee1e5'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'SaitamaskV1: INVALID_SIGNATURE'
  says: 'an owner whose code answers valid to ERC-1271 is refused for another key''s signature: the owner''s account
    is never asked'
  for:
  - evidence-1
  - justification
  - what
- id: stub-valid
  call: '0x5555555555555555555555555555555555555555'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub account's code answers the ERC-1271 magic value to any signature
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the code
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector does not appear in the code
  for:
  - notes
- id: no-owner
  selector: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - what
- id: no-pause
  selector: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: pause()
  absent: true
  says: the code has no pause() function
  for:
  - what
- id: no-paused
  selector: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: caller-code
  code: '0xf2d689000f150fe3b643041ad99f3e235284aa19'
  is: contract
  says: the factory is an account with real code
  for:
  - evidence-2
- id: approve-ok
  call: '0xb50b6393005e6c95f7b8f77034377efa054c595f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xF2d689000f150fE3b643041aD99F3e235284aA19'
  is: true
  says: an account with real code calls approve directly and it returns true
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b50b6393, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit-ok shows permit live at the block, permit-stub/no1271 show no ERC-1271 path, approve-ok shows direct approve from code works; no other card for this address"
  claims: "c0ef0667b087836f9876bc2752f162fb5b6313b728effa8baef06347fa7f1c89"
related: []
---

## What happens

Saitamask is the share token of a SAITAMA-WETH pool; a holder approves a spender with an ECDSA-signed permit or a direct approve call. Permit runs at the block, with no owner or pause function in the code. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb50b6393005e6c95f7b8f77034377efa054c595f#code) accepts a key's own signature but refuses a holder whose code answers ERC-1271, with INVALID_SIGNATURE.
- [approve](https://etherscan.io/address/0xb50b6393005e6c95f7b8f77034377efa054c595f#code) called directly by an account with real code returns true, with no signature.

## Reviewer notes

### Mechanism

permit-ok: permit runs without a revert for a valid signature by a throwaway key for its own account, so the signed path is live at the block. ecrec: the code calls the precompile at address 1 forwarding all gas. permit-stub: for an owner whose code answers the ERC-1271 magic value to any signature (stub-valid), a signature by another key reverts with SaitamaskV1: INVALID_SIGNATURE, so the owner's account is never asked; no1271 and no1271-legacy: neither isValidSignature selector is in the code. approve-ok: the factory, an account with real code (caller-code), calls approve directly and gets true. pair: the factory's getPair for SAITAMA and WETH returns this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code (no1271, no1271-legacy) and a stub owner answering valid is refused (permit-stub).
- Ruled out: a guard that closes permit: it runs at the block (permit-ok), and the code has no owner(), pause() or paused() selector (no-owner, no-pause, no-paused).
- Ruled out: verified source: none at this address, so the evidence is bytecode and calls and the finding stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
