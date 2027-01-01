---
id: contract-1da087e0-fixed-signer
format: 2
title: Redeemed vouchers stop working when the minter's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The buyer sends the redemption; the voucher signer is fixed to the minter role holder, who cannot
  vouch there.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  code: bytecode
  code_url: https://etherscan.io/address/0x1da087e06da83248087f7c9692a7e664e4e19f34#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell the team to move the voucher signer before the minter account takes code, or accept ERC-1271.
evidence_level: bytecode
checks:
- id: sel-redeem
  selector: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  fn: redeem((uint256,uint256,string,bytes))
  says: the runtime code exposes redeem((uint256,uint256,string,bytes))
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  has: 5260ff881692820192909252606081018690526080810185905260019060a0016020604051602081039080840390855afa15
  says: the voucher check calls ecrecover with all remaining gas
  for:
  - evidence-1
  - what
- id: role-hash
  bytecode: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  has: f0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9
  says: the code holds the keccak256(MINTER) role hash
  for:
  - notes
- id: role-minter
  call: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  - '0x23ce5b2eaf8ac5964e9e6e334de419e23c657d43'
  is: true
  says: the deployer 0x23ce5b2e holds the MINTER role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the MINTER role admin is DEFAULT_ADMIN_ROLE (zero)
  for:
  - evidence-2
  - what
- id: role-admin-none
  call: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x23ce5b2eaf8ac5964e9e6e334de419e23c657d43'
  is: false
  says: the deployer does not hold DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - what
- id: minter-code
  code: '0x23ce5b2eaf8ac5964e9e6e334de419e23c657d43'
  is: empty
  says: the minter account holds no code at the block
  for:
  - what
- id: minter-nonce
  nonce: '0x23ce5b2eaf8ac5964e9e6e334de419e23c657d43'
  is: 19
  says: the minter account has sent 19 transactions
  for:
  - notes
- id: grant-log
  logs: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 14593286
  to: 14593286
  count: 1
  has: 23ce5b2eaf8ac5964e9e6e334de419e23c657d43
  says: one RoleGranted event at deployment gave the role to 0x23ce5b2e
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x1da087e06da83248087f7c9692a7e664e4e19f34'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1da087e0, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, unfixed third-party. Unverified 0x1da087e0 (10,915
    bytes): redeem((uint256,uint256,string,bytes)) (0xe2ca66ef) builds the EIP-191 digest, calls ecrecover with
    all gas (STATICCALL 0x2276), requires the signer to hold keccak256(MINTER) (role hash in code data) and mints
    to the buyer. RoleGranted at block 14,593,286 gave MINTER to the deployer 0x23ce5b2e (no code, nonce 19); getRoleAdmin(MINTER)
    is DEFAULT_ADMIN_ROLE and hasRole(DEFAULT_ADMIN_ROLE, deployer) is false, so grantRole cannot replace the signer.
    No ERC-1271 selector. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "2f2223124c4ba2aad884e3b75ba494ae8e5fcb8ae2e6e3be00a7a733c579ecb6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem wants a MINTER holder's signature and the buyer sends it; one account holds the role and nobody holds the admin role, so no other key can be named."
  claims: "ec47cb787ee1079c7dd2d1da8f317d162a41ad6eeea33a6d4d11eb70703af294"
related: []
---

## What happens

redeem recovers the voucher signer with ecrecover and requires it to hold the MINTER role; the buyer sends the call. The role is held by one account 0x23ce5b2e and its admin is DEFAULT_ADMIN_ROLE, which nobody holds, so grantRole cannot replace it. A 7702 delegation still works.

## Evidence

- The [code](https://etherscan.io/address/0x1da087e06da83248087f7c9692a7e664e4e19f34#code) exposes redeem((uint256,uint256,string,bytes)) and calls ecrecover.
- The [deployer](https://etherscan.io/address/0x23ce5b2eaf8ac5964e9e6e334de419e23c657d43) holds the MINTER role and nobody holds its admin, DEFAULT_ADMIN_ROLE.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

Unverified code at 0x1da087e0 (10,915 bytes, name 'ColorCopia Origins'). It is an ERC-721 with AccessControl (hasRole 0x91d14854, getRoleAdmin 0x248a9ca3, grantRole 0x2f2ff15d). The redeem selector 0xe2ca66ef is redeem((uint256,uint256,string,bytes)): its body builds the EIP-191 digest (prefix 0x19457468657265756d205369676e6564204d6573736167653a0a3332 at 0x269d), calls the OZ ECDSA helper (ecrecover STATICCALL at 0x2276 with all gas), and checks the recovered signer with hasRole(MINTER, signer) (role hash keccak256('MINTER') in the code data), then mints and pays the buyer. The MINTER role was granted once at deployment (block 14,593,286) to the deployer 0x23ce5b2e (nonce 19, no code); its admin is DEFAULT_ADMIN_ROLE, which nobody holds, so grantRole cannot replace the signer. The buyer sends the transaction, not the minter, so the minter's code does not run in it. No ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the signer check fails and the redemption reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: A direct path: redeeming needs a voucher signed by a MINTER role holder.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that mints.
- Ruled out: Fixed gas (PQ-14): the ecrecover call forwards all remaining gas (ecrecover).
- Ruled out: Replacing the signer: nobody holds DEFAULT_ADMIN_ROLE, the admin of MINTER (role-admin, role-admin-none).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
