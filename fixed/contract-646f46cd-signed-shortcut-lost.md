---
id: contract-646f46cd-signed-shortcut-lost
format: 2
title: MortgageFi earn token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder's account takes real code; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  project: mortgagefi
  code: bytecode
  code_url: https://etherscan.io/address/0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0#code
  copies: 1
value:
  usd: 28
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by direct call instead of a signed permit once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  fn: name()(string)
  is: mortgagefi-earn-usdc-wbtc
  says: the token's on-chain name is mortgagefi-earn-usdc-wbtc, naming MortgageFi
  for:
  - project
  - what
- id: sel-permit
  selector: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit function
  for:
  - what
- id: sel-approve
  selector: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
- id: typehash
  bytecode: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - what
- id: ecr
  bytecode: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  has: 60006001612ee661115456
  says: permit pushes the ecrecover precompile address 1 before building the signed digest
  for:
  - evidence-1
  - justification
  - what
- id: call
  bytecode: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  has: 855afa
  says: the precompile is called by STATICCALL with all remaining gas
  for:
  - notes
- id: cmp
  bytecode: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  has: 6001600160a01b038116158015906130285750876001600160a01b0316816001600160a01b031614
  says: permit requires the recovered address to be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  has: 6d24a72b20a624a22fa9a4a3a722a960911b
  says: a mismatch reverts with INVALID_SIGNER
  for:
  - evidence-1
- id: setallow
  bytecode: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  has: 5b6001600160a01b0390811660009081526004602090815260408083208a851680855290835292819020899055
  says: after the check permit writes the allowance mapping in slot 4 for the signer and spender
  for:
  - evidence-1
  - what
- id: approve
  bytecode: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  has: 5b3360008181526004602090815260408083206001600160a01b0387168085529252808320859055
  says: approve writes the same slot 4 allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-646f46cd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MortgageFi earn token (unverified, Solmate-style ERC20): permit checks only an ECDSA signature
    against the holder (all gas, no ERC-1271), and approve works by direct call, so a holder whose account takes
    real code loses only permit. LOW -> INFORMATIONAL PQ-19, a candidate on bytecode evidence. Project mortgagefi
    backed by the on-chain name(). Holds about 25.46 USDC; whose left empty. The refuter agrees; no correction to
    the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the permit's ECDSA comparison with the holder, the direct approve, and the project named by the on-chain name(). PQ-19 INFORMATIONAL fits; candidate on bytecode evidence."
  claims: "48c5a9da15528af679281474c6fa61a960f8f2b9d34b3ed45e74c50a79681724"
related: []
---

## What happens

This MortgageFi earn token lets a holder approve a spender with a signed permit, checked with ECDSA against the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0#code) (unverified code) requires the recovered signer to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x646f46cdc7b1b8a6c6b5e0ea996b3b4424df3da0#code) (unverified code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode with the shape of Solmate's ERC20 permit. Selector 0xd505accf decodes seven arguments and jumps to 0x2e90. There it reverts PERMIT_DEADLINE_EXPIRED if the deadline has passed, increments nonces[owner] (slot 5), hashes the Permit typehash with owner, spender, value, nonce and deadline under the domain separator, and calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas. It requires the recovered address to be non-zero and equal to owner, else reverts INVALID_SIGNER, then writes allowance[recovered][spender] (slot 4). approve (0x095ea7b3, body at 0xdbf) writes allowance[msg.sender][spender] in the same slot 4 mapping with no signature. Permit has no pause or role guard on its path, so it is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the code, and the permit path compares the ecrecover result with owner only.
- Ruled out: a fixed gas amount: the precompile call passes all remaining gas (DUP6 GAS STATICCALL), so nothing breaks under EIP-8151 unless a holder migrates.
- Ruled out: a closed path: the permit body checks only the deadline and the signature; no pause flag or role is read on it.
- Ruled out: the delegatecall in the code is multicall to the contract itself (OpenZeppelin Address functionDelegateCall), not a second signature path.
- Ruled out: the scanner counts one recovery in this code, the one in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
