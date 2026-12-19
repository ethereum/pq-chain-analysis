---
id: contract-28828e8c-signed-shortcut-lost
format: 2
title: Pineapple Casino Token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28828e8c1235e8d87c35adfe6c93ecfa91eb53ab'
  code: bytecode
  code_url: https://etherscan.io/address/0x28828e8c1235e8d87c35adfe6c93ecfa91eb53ab#code
  copies: 5
  family: 4d4e311a26159f7f3e03edb31295cebb
  admin: '0x966107ad902420a3a3bca59888c7313084a1da3b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve spenders by a direct call, not by permit.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x28828e8c1235e8d87c35adfe6c93ecfa91eb53ab'
  has: 3d3d3d3d363d3d37363d73d70b43e20644961b51fb0a68eaf14bde844487ed5af43d3d93803e602a57fd5bf3
  says: the address is a minimal clone that delegates every call to 0xd70b43e2 code
  for:
  - notes
- id: sel-permit
  selector: '0xd70b43e20644961b51fb0a68eaf14bde844487ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code the clone runs has an EIP-2612 permit function
  for:
  - action
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xd70b43e20644961b51fb0a68eaf14bde844487ed'
  has: 60208060805f60015afa93853d510361050257
  says: permit calls the ecrecover precompile with all gas and jumps to InvalidPermit on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd70b43e20644961b51fb0a68eaf14bde844487ed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd70b43e20644961b51fb0a68eaf14bde844487ed'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x28828e8c1235e8d87c35adfe6c93ecfa91eb53ab'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a direct approve from any address succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x28828e8c1235e8d87c35adfe6c93ecfa91eb53ab'
  fn: name()(string)
  is: Pineapple Casino Token
  says: the token at this address is named Pineapple Casino Token
  for:
  - what
- id: supply
  call: '0x28828e8c1235e8d87c35adfe6c93ecfa91eb53ab'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a non-zero supply at this address, so the clone is in use
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28828e8c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A clone of unverified code, read from its bytes: permit compares the ecrecover result with the
    owner, with no ERC-1271 path, and a direct approve works; the token has a name and a supply. Re-rated from LOW
    to INFORMATIONAL (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no correction
    by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone runs permit that compares ecrecover with the owner (clone, ecrec); no ERC-1271 (no-1271); a direct approve succeeds (approve-ok); token named and supplied (name, supply)"
  claims: "43579fc7a57aa12bbb6a7e1965cabae63a34103e82c4659a407c06048963381e"
related: []
---

## What happens

The Pineapple Casino Token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses the signed permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd70b43e20644961b51fb0a68eaf14bde844487ed#code) recovers the signer with the ecrecover precompile and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x28828e8c1235e8d87c35adfe6c93ecfa91eb53ab#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegates every call to fixed code at 0xd70b43e20644961b51fb0a68eaf14bde844487ed; its state is its own. That code is unverified; it reads as a Solady-style ERC-20 with Ownable. permit (0xd505accf) checks the deadline, refuses Permit2 as spender unless the value is the maximum, builds the EIP-712 digest from the stored name, version 1, chain id and this address with the standard Permit typehash and the owner's stored nonce, then calls the ecrecover precompile with all remaining gas and reverts with InvalidPermit unless the recovered address equals the owner. No pause flag, phase or other stored guard sits on that path. approve (0x095ea7b3) writes the caller's allowance with the same Permit2 rule and no signature. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so its permits revert; a delegated account still recovers. Nothing is locked: the holder still approves directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or legacy isValidSignature path for holders with code: neither selector is in the code the clone runs.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas, so nothing fails with nobody migrating.
- Ruled out: another signed path: the code calls the ecrecover precompile once, in permit.
- Ruled out: an unused copy: name() reads Pineapple Casino Token and totalSupply() reads 1000000000000000000000000000 at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
