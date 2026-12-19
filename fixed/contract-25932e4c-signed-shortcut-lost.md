---
id: contract-25932e4c-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's signed approval
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder whose account takes real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25932e4c54b1cfa48e861aed965f5e9c915fa384'
  code: bytecode
  code_url: https://etherscan.io/address/0x25932e4c54b1cfa48e861aed965f5e9c915fa384#code
  copies: 2
  family: 31f7672200722c6e0e6ba021b5b8614b
  upgradeable: 'no'
  admin: '0x6f4abe9feb13c37190c251242adb70713fb3e616'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve still works for them.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x25932e4c54b1cfa48e861aed965f5e9c915fa384'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - action
  - evidence-1
  - what
- id: approve
  selector: '0x25932e4c54b1cfa48e861aed965f5e9c915fa384'
  fn: approve(address,uint256)(bool)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permitcmp
  bytecode: '0x25932e4c54b1cfa48e861aed965f5e9c915fa384'
  has: 896001600160a01b0316816001600160a01b0316146106f157
  says: permit compares the recovered address with the holder argument and reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x25932e4c54b1cfa48e861aed965f5e9c915fa384'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x25932e4c54b1cfa48e861aed965f5e9c915fa384'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - what
- id: supply
  call: '0x25932e4c54b1cfa48e861aed965f5e9c915fa384'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: totalSupply reads 10^27 base units at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25932e4c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit compares the ecrecover result with the holder, with
    no ERC-1271 path, beside approve for the caller; the token has a supply. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the ecrecover result with the holder (ecrecover, permitcmp); approve direct (approve); no ERC-1271 (no1271); supply exists (supply)"
  claims: "3d5b8c7a51056e14d7169afa22c686e8e16611b79813138ae939e23898ad3926"
related: []
---

## What happens

This token lets a holder approve a spender with a signed permit or with a direct approve call. Permit accepts a signature only when the recovered address is the holder, with no fallback for accounts with code. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [Permit](https://etherscan.io/address/0x25932e4c54b1cfa48e861aed965f5e9c915fa384#code) recovers the signer with ecrecover and reverts unless it equals the holder.
- The [code](https://etherscan.io/address/0x25932e4c54b1cfa48e861aed965f5e9c915fa384#code) also has a direct approve, which needs no signature.

## Reviewer notes

### Mechanism

Unverified code read from its opcodes. The dispatcher routes permit (0xd505accf) to a body that checks the deadline, hashes the permit type with the holder's nonce, builds the EIP-712 digest and calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas. The recovered address is compared with the holder argument; on a mismatch it reverts with 'ERC20Permit: invalid signature', otherwise it sets the allowance. approve (0x095ea7b3) sets the caller's allowance with no signature. The code matches an OpenZeppelin 4.x ERC20Permit with cap, burn and Ownable mint. There is one ecrecover call in the code, and no ERC-1271 selector. At the block, totalSupply reads 10^27 base units.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS, all remaining gas
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e does not appear in the code
- Ruled out: a lost right: approve stays open to the holder by a direct call, so nothing is locked
- Ruled out: verified source: Sourcify and Etherscan have none for this address (asked 2026-12-14)
- Ruled out: the family's second address is not named in the dossier; it is not part of this card

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
