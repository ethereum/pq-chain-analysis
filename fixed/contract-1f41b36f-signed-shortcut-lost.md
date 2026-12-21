---
id: contract-1f41b36f-signed-shortcut-lost
format: 2
title: Holders lose permit on this token once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit checks only an ECDSA signature; a holder with real code can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f41b36f6db26b89faac745bb669e758bf9e152e'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f41b36f6db26b89faac745bb669e758bf9e152e#code
  copies: 3
  family: e2dd2a12766a26987c8a736330ead075
  upgradeable: 'no'
  admin: '0xbffbe811763b66b8efb455a84b2d3934223f8142'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by a direct approve call instead of a signed permit once a holder account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x1f41b36f6db26b89faac745bb669e758bf9e152e'
  fn: name()(string)
  is: Tether USD
  says: the token names itself Tether USD
  for:
  - what
- id: decimals
  call: '0x1f41b36f6db26b89faac745bb669e758bf9e152e'
  fn: decimals()(uint8)
  is: 18
  says: this token has 18 decimals
  for:
  - what
- id: real-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint256)
  is: 6
  says: Tether's own USDT contract has 6 decimals, so this is another token
  for:
  - what
- id: permit
  selector: '0x1f41b36f6db26b89faac745bb669e758bf9e152e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an ERC-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x1f41b36f6db26b89faac745bb669e758bf9e152e'
  fn: approve(address,uint256)
  says: the token has a direct approve function
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0x1f41b36f6db26b89faac745bb669e758bf9e152e'
  has: 5f6001888888886040515f8152602001604052604051
  says: the code calls the ecrecover precompile (address 1) with the digest and v, r, s
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x1f41b36f6db26b89faac745bb669e758bf9e152e'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error raised when the recovered address is not the owner
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x1f41b36f6db26b89faac745bb669e758bf9e152e'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: not-paused
  call: '0x1f41b36f6db26b89faac745bb669e758bf9e152e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f41b36f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-20 named Tether USD (18 decimals, not Tether''s USDT): permit recovers with ECDSA
    only (OZ 5 ERC20Permit errors, no ERC-1271); approve stays open. PQ-19, INFORMATIONAL (re-rated from LOW), candidate
    on bytecode. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) recovers via the ecrecover precompile and errors ERC2612InvalidSigner, no 1271 in the code; a direct approve call returns true at block 26438999"
  claims: "119f0b586ed98944a3372b01d924b73ddc6731671b5903324021edb052b748a7"
related: []
---

## What happens

This token, named Tether USD but not Tether's own USDT contract, lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- The [runtime code](https://etherscan.io/address/0x1f41b36f6db26b89faac745bb669e758bf9e152e#code) has permit, recovers its signer with the ecrecover precompile, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

The code is unverified. Its selectors and custom errors match an OpenZeppelin 5.x ERC20 with ERC20Permit, Pausable, Ownable, burn and flash mint, plus a few batch functions. permit (0xd505accf) builds the EIP-712 digest (0x1901 prefix), rejects high-s values (constant 0x7fff...20a0, ECDSAInvalidSignatureS), calls the ecrecover precompile with all remaining gas (PUSH0 PUSH1 1 ... GAS STATICCALL), and reverts with ERC2612InvalidSigner (0x4b800e46) when the recovered address is not the owner. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits revert; approve (0x095ea7b3) takes no signature. The precompile gets all gas, so no fixed gas amount breaks. Token name Tether USD, symbol USDT, 18 decimals; Tether's USDT at 0xdac17f95... has 6.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e appears nowhere in the runtime code.
- Ruled out: a fixed gas amount to the precompile: the staticcall passes GAS, all remaining gas.
- Ruled out: a proxy: the tool read no proxy and no upgrade function is in the selector list; the address is the token itself, called in the last 90 days.
- Ruled out: a paused token: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
