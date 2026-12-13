---
id: contract-2fbc9705-signed-shortcut-lost
format: 2
title: DEED token holders lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder with real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fbc97054295b399e3332167682a06ff710efee5'
  code: bytecode
  code_url: https://etherscan.io/address/0x2fbc97054295b399e3332167682a06ff710efee5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 202
impact: liveness
action: Tell DEED holders to call approve directly, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2fbc97054295b399e3332167682a06ff710efee5'
  fn: symbol()(string)
  is: DEED
  says: the token's symbol on chain is DEED
  for:
  - what
- id: permit
  selector: '0x2fbc97054295b399e3332167682a06ff710efee5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: typehash
  bytecode: '0x2fbc97054295b399e3332167682a06ff710efee5'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x2fbc97054295b399e3332167682a06ff710efee5'
  has: 82805260015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invalidsigner
  bytecode: '0x2fbc97054295b399e3332167682a06ff710efee5'
  has: 1684810361030a57506103089350610ab6565b005b84906325c0072360e11b
  says: permit compares the recovered address with the owner argument and reverts ERC2612InvalidSigner when they
    differ, else approves
  for:
  - evidence-1
- id: nonerc1271
  selector: '0x2fbc97054295b399e3332167682a06ff710efee5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: approvesel
  selector: '0x2fbc97054295b399e3332167682a06ff710efee5'
  fn: approve(address,uint256)
  says: the token has an approve function
  for:
  - evidence-2
- id: approve
  bytecode: '0x2fbc97054295b399e3332167682a06ff710efee5'
  has: 6106f26107c2565b6024359033610ab6
  says: approve calls the same internal approve with msg.sender as owner, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fbc9705, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: deed.fun (DEED) token, unverified ERC20Permit: permit accepts only ECDSA recovering to the named
    owner (reverts 0x4b800e46), no ERC-1271; approve sets the same allowance directly. PQ-19, INFORMATIONAL (re-rated
    from LOW), candidate on bytecode. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit recovers via ecrecover and requires owner (ERC2612InvalidSigner), no ERC-1271; approve calls the same internal approve (0x0ab6) for msg.sender."
  claims: "47cfd08a51d704f405dafa8786eef7edac4db3bc39f56b0ac641985a682024c6"
related: []
---

## What happens

This DEED token lets a holder grant an allowance by an ECDSA-signed permit that anyone submits. If the holder's account takes real code, that signature stops counting; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x2fbc97054295b399e3332167682a06ff710efee5#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0x2fbc97054295b399e3332167682a06ff710efee5#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode (an OpenZeppelin 5 style ERC20Permit, Solidity 0.8.26). permit (selector 0xd505accf) checks the deadline (ERC2612ExpiredSignature), hashes the Permit typehash with the owner's nonce, builds the EIP-712 digest and calls the ecrecover precompile with all gas (PUSH1 1, GAS, STATICCALL). It then requires the recovered address to equal the owner argument, else reverts ERC2612InvalidSigner (0x4b800e46), and calls the internal approve. approve (0x095ea7b3) runs the same internal approve for msg.sender. No ERC-1271 call and no owner, admin or proxy logic are in the code; the supply is fixed at 1e27 (1 billion tokens of 18 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: fixed gas: the ecrecover staticcall forwards GAS, not a constant.
- Ruled out: an unused implementation: the address is not a proxy, holds its own state (name, supply) and was called in 202 transactions in the 90 days to the block (dossier lead).
- Ruled out: a lock: approve gives the holder the same allowance by direct call, so nothing breaks unless a holder relies on permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
