---
id: contract-dd38b05f-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for holders with real code; they can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd38b05fe1374f164decb721a6a646f5d77311c9'
  code: bytecode
  code_url: https://etherscan.io/address/0xdd38b05fe1374f164decb721a6a646f5d77311c9#code
  copies: 4
  family: 1be5680be59ba366f653c4e6dbcad6d5
value:
  usd: 52
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve directly instead of signing a permit after their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xdd38b05fe1374f164decb721a6a646f5d77311c9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xdd38b05fe1374f164decb721a6a646f5d77311c9'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  bytecode: '0xdd38b05fe1374f164decb721a6a646f5d77311c9'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: the code reverts with INVALID_SIGNER when the recovered address is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xdd38b05fe1374f164decb721a6a646f5d77311c9'
  has: 855afa1580156110c9
  says: the recovery is a STATICCALL given all remaining gas
  for:
  - what
- id: nz1271
  selector: '0xdd38b05fe1374f164decb721a6a646f5d77311c9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function selector
  for:
  - notes
- id: name
  call: '0xdd38b05fe1374f164decb721a6a646f5d77311c9'
  fn: name()(string)
  is: mortgagefi-conversion-usdc-weth
  says: the vault's share token name
  for:
  - what
- id: asset
  call: '0xdd38b05fe1374f164decb721a6a646f5d77311c9'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's asset is USDC
  for:
  - what
- id: supply
  call: '0xdd38b05fe1374f164decb721a6a646f5d77311c9'
  fn: totalSupply()(uint256)
  is: '900000000000000'
  says: vault shares are outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd38b05f-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from bytecode and a decompilation. permit(owner,spender,value,deadline,v,r,s)
    builds the EIP-712 digest (0x1901 prefix), calls the ecrecover precompile with all remaining gas (GAS before
    STATICCALL), then requires the recovered address to be non-zero and equal to owner, else reverts INVALID_SIGNER.
    No ERC-1271 call is made. approve(address,uint256) sets the same allowance from msg.sender. INFORMATIONAL PQ-19
    (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks show permit beside approve, an INVALID_SIGNER owner check after an all-gas ecrecover STATICCALL and no ERC-1271 path, which is PQ-19; INFORMATIONAL migration notice with liveness impact and a direct-approve action follow the rules."
  claims: "8c4145c872b468151c0a55779a5d7e2f6de01b55dabf9e3192d556a5ee1e444c"
related: []
---

## What happens

This USDC vault issues shares that holders can approve by an ECDSA-signed permit or by calling approve. Permit accepts only a signature that recovers the owner's address, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xdd38b05fe1374f164decb721a6a646f5d77311c9#code) has permit, rejecting a signature not from the owner with INVALID_SIGNER, beside approve.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. permit(owner,spender,value,deadline,v,r,s) builds the EIP-712 digest (0x1901 prefix), calls the ecrecover precompile with all remaining gas (GAS before STATICCALL), then requires the recovered address to be non-zero and equal to owner, else reverts INVALID_SIGNER. No ERC-1271 call is made. approve(address,uint256) sets the same allowance from msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery call passes GAS, all remaining gas.
- Ruled out: unused code: totalSupply is non-zero and the vault holds USDC at the block; no proxy runs this code (runs table: proxies_here 0, run_by_proxy 0); three other addresses run the same code directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
