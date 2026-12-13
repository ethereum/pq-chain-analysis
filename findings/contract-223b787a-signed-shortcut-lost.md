---
id: contract-223b787a-signed-shortcut-lost
format: 2
title: Ethic token permits stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x223b787a82d286bec67b9f8068c1d679ca4cfb4a'
  code: bytecode
  code_url: https://etherscan.io/address/0x223b787a82d286bec67b9f8068c1d679ca4cfb4a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 527
impact: liveness
action: Tell holders to approve with a direct call instead of a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-foreign
  call: '0x223b787a82d286bec67b9f8068c1d679ca4cfb4a'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Permittable: Invalid signature'
  says: a permit whose signature recovers anyone but the holder is refused
  for:
  - evidence-1
  - justification
  - what
- id: tname
  call: '0x223b787a82d286bec67b9f8068c1d679ca4cfb4a'
  fn: name()(string)
  is: Ethic
  says: the token calls itself Ethic
  for:
  - what
- id: tsymbol
  call: '0x223b787a82d286bec67b9f8068c1d679ca4cfb4a'
  fn: symbol()(string)
  is: ETHC
  says: the token's symbol is ETHC
  for:
  - what
- id: typehash
  call: '0x223b787a82d286bec67b9f8068c1d679ca4cfb4a'
  fn: EIP712_PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit signs the standard EIP-2612 Permit struct
  for:
  - what
- id: ecrecover
  bytecode: '0x223b787a82d286bec67b9f8068c1d679ca4cfb4a'
  has: 6020604051602081039080840390855afa
  says: the permit staticcalls the ecrecover precompile with all remaining gas
  for:
  - what
- id: no-1271
  bytecode: '0x223b787a82d286bec67b9f8068c1d679ca4cfb4a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for:
  - evidence-1
  - what
- id: approve
  call: '0x223b787a82d286bec67b9f8068c1d679ca4cfb4a'
  data: '0x095ea7b300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x223b787a82d286bec67b9f8068c1d679ca4cfb4a'
  fn: totalSupply()(uint256)
  is: '8111865650815472184152025'
  says: 8,111,865.65 tokens (18 decimals) are in circulation
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-223b787a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ethic (ETHC) token, unverified: its EIP-2612 permit checks the holder''s signature only with ecrecover
    (all gas forwarded, no ERC-1271), so a holder whose account takes real code loses permit but can still approve
    directly. INFORMATIONAL PQ-19, candidate from bytecode. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-foreign reverts 'Permittable: Invalid signature', no 1626ba7e/20c13b0b in code, approve from 0xdead returns true; ecrecover staticcall to address 1 with GAS in bytecode"
  claims: "465214b3e186496ca71c6f062b76f7387715b15d649968c35aca199f7bb6c385"
related: []
---

## What happens

This Ethic (ETHC) token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and a direct approve still works.

## Evidence

- [The token](https://etherscan.io/address/0x223b787a82d286bec67b9f8068c1d679ca4cfb4a#code) refuses a permit whose signature recovers anyone but the holder, and has no ERC-1271 check.
- [The token](https://etherscan.io/address/0x223b787a82d286bec67b9f8068c1d679ca4cfb4a#readContract) lets a holder call approve directly; 8,111,865.65 ETHC are in circulation.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. permit (selector 0xd505accf) increments the owner's nonce (mapping at slot 8), hashes the EIP-2612 Permit struct (typehash 0x6e71edae…, returned by EIP712_PERMIT_TYPEHASH) with the domain separator in slot 7, and staticcalls the ecrecover precompile (address 1) forwarding all remaining gas. It then requires the recovered address to equal the owner argument ('Permittable: Invalid signature'), to be non-zero ('Permittable: Zero address') and the deadline not passed ('Permittable: Expired'), and calls the internal approve. The only external call in the runtime is that staticcall; no ERC-1271 selector appears. approve (0x095ea7b3) and increaseAllowance (0x39509351) set the caller's allowance without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the staticcall to the precompile passes GAS (bytes 90855afa), all remaining gas.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code, and the staticcall is the only external call.
- Ruled out: a lock: approve needs no signature, so a holder with real code keeps every right; the permit is the only signed path.
- Ruled out: upgrade or proxy: the tool reads no proxy and no admin; the code is a plain 6,028-byte token with a minter role (addMinter, renounceMinter), which does not touch permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
