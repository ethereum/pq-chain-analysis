---
id: contract-0ba413ff-signed-shortcut-lost
format: 2
title: MortgageFi earn share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ba413ff871c7685706a2d593f9e5f5a08c46972'
  project: mortgagefi
  code: bytecode
  code_url: https://etherscan.io/address/0x0ba413ff871c7685706a2d593f9e5f5a08c46972#code
  copies: 1
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders that permit stops working once their accounts take real code, and to call approve directly.
evidence_level: bytecode
checks:
- id: name
  call: '0x0ba413ff871c7685706a2d593f9e5f5a08c46972'
  fn: name()(string)
  is: mortgagefi-earn-usdc-weth
  says: the token names itself a MortgageFi earn share for USDC and WETH
  for:
  - project
  - what
- id: permit-sel
  selector: '0x0ba413ff871c7685706a2d593f9e5f5a08c46972'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - action
  - justification
  - what
- id: typehash
  bytecode: '0x0ba413ff871c7685706a2d593f9e5f5a08c46972'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: recover-cmp
  bytecode: '0x0ba413ff871c7685706a2d593f9e5f5a08c46972'
  has: 5afa158015613c7a573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615801590613cb05750876001600160a01b0316816001600160a01b031614
  says: the precompile is called with all gas and the recovered address must be non-zero and equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x0ba413ff871c7685706a2d593f9e5f5a08c46972'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: any account can approve a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x0ba413ff871c7685706a2d593f9e5f5a08c46972'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ba413ff, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19), candidate (bytecode only): the mortgagefi-earn-usdc-weth
    share token''s Solmate-style permit requires ecrecover to return the owner, with no ERC-1271 path; approve still
    works by a direct call. Holds 1 USDC; whose open. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: permit requires ecrecover to return the holder with no ERC-1271 path, and approve gives the same allowance by a direct call. PQ-19 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "d71d59ab0f5da50231eabf719308a972e2c05dccd92002211271b04d898ced7e"
related: []
---

## What happens

This MortgageFi earn share token lets a holder approve a spender with a permit signature, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x0ba413ff871c7685706a2d593f9e5f5a08c46972#code) builds the EIP-2612 permit hash and requires the recovered address to be non-zero and equal to the owner.
- A plain approve call from any address succeeds on the [contract](https://etherscan.io/address/0x0ba413ff871c7685706a2d593f9e5f5a08c46972#code).

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit (0xd505accf) checks the deadline (reverts PERMIT_DEADLINE_EXPIRED), increments nonces[owner] (slot 5 mapping), hashes the EIP-2612 Permit typehash with owner, spender, value, nonce and deadline, prefixes 0x1901 and the domain separator, and staticcalls the ecrecover precompile with all gas (offset 0x3c68). It then requires the recovered address to be non-zero and equal to owner (else INVALID_SIGNER) and writes allowance[recovered][spender] = value (slot 4 mapping), emitting Approval. This is the solmate ERC20 permit. approve (0x095ea7b3) sets the caller's allowance without a signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code, and the only recovery site compares directly with owner.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: a second recovery site: the scanner counts one recovery in this code, and the only call with the recovery's shape is the one in permit; the single DELEGATECALL is in the Address library's delegate-call helper (its revert text is in the code), next to a multicall function; its target was not traced.
- Ruled out: a proxy: the tool reads no proxy and the code is the address's own (23,319 bytes).

### Questions

- Who holds the 2,000,000 base units (2 shares at 6 decimals) of supply, and whose are the about $1.36 of USDC the contract holds: users' deposits or the operator's own test deposit? Only Transfer logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
