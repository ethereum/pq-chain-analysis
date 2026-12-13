---
id: contract-1ef57108-signed-shortcut-lost
format: 2
title: JPYdf holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed approval; approve stays open, nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ef57108ad12ec20394292b14cde116c1ff055ce'
  code: bytecode
  code_url: https://etherscan.io/address/0x1ef57108ad12ec20394292b14cde116c1ff055ce#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders whose accounts take real code to call approve instead of permit; an EIP-7702 delegation keeps
  permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0x1ef57108ad12ec20394292b14cde116c1ff055ce'
  fn: name()(string)
  is: JPYdf Stablecoin
  says: the token's name is JPYdf Stablecoin
  for:
  - what
- id: permit-sel
  selector: '0x1ef57108ad12ec20394292b14cde116c1ff055ce'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has EIP-2612 permit
  for:
  - evidence-1
  - what
- id: permit-sig
  bytecode: '0x1ef57108ad12ec20394292b14cde116c1ff055ce'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'permit reverts with ''ERC20Permit: invalid signature'' when the ECDSA-recovered address is not the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x1ef57108ad12ec20394292b14cde116c1ff055ce'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x1ef57108ad12ec20394292b14cde116c1ff055ce'
  fn: approve(address,uint256)
  says: the holder can set the same allowance with a direct approve call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x1ef57108ad12ec20394292b14cde116c1ff055ce'
  fn: totalSupply()(uint256)
  is: '0'
  says: no JPYdf exists at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ef57108, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified JPYdf stablecoin: permit accepts only ECDSA, no ERC-1271 path; approve works directly.
    Supply 0, but BorrowerOperations can still mint. A migration notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-19). Refuter agreed. Candidate on bytecode evidence; whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "920fc4e37978ded807ef12fa7612e5f9d953faa40062267ecdb236d61d59c2d7"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) needs ECDSA and neither ERC-1271 selector is in the 9,346-byte code, while approve (0x095ea7b3) sets the same allowance; totalSupply is 0 at the block."
  claims: "920fc4e37978ded807ef12fa7612e5f9d953faa40062267ecdb236d61d59c2d7"
related: []
---

## What happens

The JPYdf Stablecoin token lets a holder approve a spender by an ECDSA-signed permit, or directly with approve. Permit asks no ERC-1271, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. At the block its supply is zero.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1ef57108ad12ec20394292b14cde116c1ff055ce#code) has permit with the error 'ERC20Permit: invalid signature', approve, and no ERC-1271 call.
- Its [totalSupply](https://etherscan.io/address/0x1ef57108ad12ec20394292b14cde116c1ff055ce#readContract) is 0 at the block.

## Reviewer notes

### Mechanism

Unverified bytecode (9,346 bytes) of an OpenZeppelin v4-style ERC20Permit stablecoin in the Liquity v2 (BOLD) style: permit(0xd505accf) checks the deadline ('ERC20Permit: expired deadline'), hashes the EIP-712 struct, calls the ecrecover precompile through the ECDSA library (the only STATICCALL in the code, at pc 0x1f75) and requires the result to equal owner ('ERC20Permit: invalid signature'), then sets the allowance. approve(0x095ea7b3) sets the same allowance for msg.sender without a signature. No isValidSignature selector (0x1626ba7e or 0x20c13b0b) appears in the code, so a holder with real code cannot use permit after EIP-8151; a holder with an EIP-7702 delegation still recovers. The token is not a proxy and has no upgrade path; owner() is zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode, so the owner ruling on ECDSA-then-ERC-1271 does not apply.
- Ruled out: a fixed gas amount: the single STATICCALL to the precompile forwards GAS (pc 0x1f74), so nothing breaks with nobody migrating.
- Ruled out: a signature checked later by another party: permit uses the signature in the same call.
- Ruled out: the path closed for good: the collateral registry 0xa8f0ae9234aeb5aeb9d362f14d9bd0ff0128f416 lists trove manager 0x79fc0315aa6d641b774ae958298bf776450390f9, whose shutdownTime() is 0 with no troves; the token's storage mapping at slot 13 holds 1 for that branch's borrowerOperations 0x03d2e55781c6e8e77914ef4e41a9dba25a30c28a, which looks like a minter registration, so the supply could grow again.

### Questions

- Whose: the supply is zero at the block, so no holder's balance is at stake today; whose money a future supply would be (borrowers' JPYdf, users) is not backed by a check here.
- Can JPYdf still be minted? The token's storage slot 13 mapping holds 1 for borrowerOperations 0x03d2e55781c6e8e77914ef4e41a9dba25a30c28a and the branch is not shut down, but the code is unverified, so the meaning of that slot is a reading of the bytecode, not a fact.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
