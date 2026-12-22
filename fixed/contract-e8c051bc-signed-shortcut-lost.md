---
id: contract-e8c051bc-signed-shortcut-lost
format: 2
title: LP token permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  code: bytecode
  code_url: https://etherscan.io/address/0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d#code
  copies: 2
  family: decd782f66fbcbaca0dc185b8d8bba31
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to call approve directly instead of signing a permit before their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  is: contract
  bytes: 9084
  says: the address holds 9,084 bytes of contract code
  for:
  - what
- id: sel-permit
  selector: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: sel-approve
  selector: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - what
- id: sel-reserves
  selector: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  fn: getReserves()
  says: the code is an exchange pair with reserves
  for:
  - what
- id: typehash
  bytecode: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit(owner,spender,value,nonce,deadline) struct
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  has: 7f556e697377617056323a20494e56414c49445f5349474e415455524500000000
  says: 'permit reverts with Uniswap V2''s ''UniswapV2: INVALID_SIGNATURE'' when the recovered address does not
    match'
  for:
  - evidence-1
  - what
- id: permit-entry
  bytecode: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  has: 5b428410156116ed57
  says: permit's body starts with the deadline check (block.timestamp against the deadline argument), with no flag
    read before it
  for:
  - what
- id: cmp
  bytecode: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  has: 81161580159061183e5750886001600160a01b0316816001600160a01b031614
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  has: 5b61189a898989611e3056
  says: after the signature matches, permit calls the internal approval routine at pc 0x1e30
  for:
  - evidence-2
  - justification
  - what
- id: approve
  bytecode: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  has: 5b6000610b30338484611e3056
  says: approve calls the same approval routine with the caller as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  has: 0b135d3f
  absent: true
  says: nor the one-bit-shifted form a compiler can emit for it
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: domain
  storage: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  slot: '0x3'
  is: '0x22b999c6555e13490e2b5b26e150fbef13cb3fac0525ecd5eec4725b80d66dab'
  says: the stored domain separator, which permit reads, is the one for chain 1 and this address, so mainnet permits
    verify
  for:
  - what
- id: supply
  call: '0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d'
  fn: totalSupply()(uint256)
  is: '12011856373416'
  says: 12,011,856,373,416 base units of pool shares are outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e8c051bc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): LP token permits stop working for holders
    whose accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover, must equal owner, no ERC-1271 (cmp, no-1271*), then calls _approve 0x1e30 that approve calls with CALLER (permit-approve, approve); no flag before deadline check"
  claims: "c15eb68670d86f30ac13b8e27a4a82c551b814850b0dc42ce9ca811bb8f6f90a"
related: []
---

## What happens

This pool share token of a Uniswap V2-style exchange pair accepts permit, an approval signed with ECDSA, beside approve. Permit has no pause or switch and is live. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d#code) recovers the signer with ECDSA and requires it to equal the owner named in the call; no ERC-1271 check.
- [approve](https://etherscan.io/address/0xe8c051bc4eb222a87fabbc67d6120bd0e2662d9d#code) sets the same allowance for the caller, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (selector 0xd505accf, body at pc 0x16a3) first requires deadline >= block.timestamp (revert 'UniswapV2: EXPIRED'), then reads the domain separator from slot 3, increments nonces[owner] (mapping at slot 4), hashes the EIP-2612 Permit struct (typehash 0x6e71edae...), calls the ecrecover precompile with all gas, and requires the result to be non-zero and equal to the owner argument (revert 'UniswapV2: INVALID_SIGNATURE', pc 0x181e-0x188e). It then jumps to the internal _approve at pc 0x1e30, which writes allowance[owner][spender] (mapping at slot 2) and emits Approval. approve (0x095ea7b3, body at pc 0x0b23) calls the same _approve with CALLER as owner. No state flag, owner, pause or lock is read on the permit path; the only guards are the caller's deadline, the per-owner nonce and the stored domain separator.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e, its one-bit-shifted form 0x0b135d3f nor the legacy 0x20c13b0b occurs in the runtime code.
- Ruled out: a pause or switch on permit: the body at pc 0x16a3 goes from the deadline check straight to the recovery and the approval.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL at pc 0x17f6).
- Ruled out: an unused implementation: the code makes no DELEGATECALL, and the pair's state (supply, reserves, domain separator for this address) is read at its own address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
