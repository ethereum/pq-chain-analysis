---
id: contract-63b48feb-signed-shortcut-lost
format: 2
title: LP holders of this pair whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  code: bytecode
  code_url: https://etherscan.io/address/0x63b48feb174bab265e0a93f91c4f23d45de4acba#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders who move their accounts to real code to approve spenders directly instead of signing permits.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: approve-sel
  selector: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  fn: approve(address,uint256)(bool)
  says: the code dispatches approve
  for:
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  has: 60015afa15610aa9576102f4926118ee73ffffffffffffffffffffffffffffffffffffffff6000511680151590816118f3575b5061254a565b612fc456
  says: permit calls the ecrecover precompile with all gas, requires a non-zero result and then sets the allowance
    at 0x2fc4
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  has: 5b905073ffffffffffffffffffffffffffffffffffffffff831614386118e856
  says: the recovered address is compared with EQ to the owner argument before the allowance is set
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  selector: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: same-approve
  bytecode: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  has: 5b6024359033612fc456
  says: approve passes CALLER as owner to the same internal step at 0x2fc4 that permit ends in
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  fn: totalSupply()(uint256)
  is: '1000'
  says: LP supply at the block
  for:
  - what
- id: lp-zero
  call: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: LP units held at the zero address (the 1,000-unit minimum liquidity)
  for:
  - what
- id: code-here-notes
  code: '0x63b48feb174bab265e0a93f91c4f23d45de4acba'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63b48feb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate). Dormant: the only LP supply is the 1,000-unit minimum
    at the zero address, stated with checks. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit recovers via ecrecover, must equal owner, no 1271, and ends in internal approve 0x2fc4 that approve reaches with CALLER; supply 1000 at zero address read."
  claims: "af999da5dbbca1dee431afd56fa0f1db808f32c0d18fcd7435c07f56f5665d83"
related: []
---

## What happens

This pair's LP token offers approve and an ECDSA permit. Permit needs a signature that recovers to the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps it and approve still works. Its only LP supply is the 1,000-unit minimum at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x63b48feb174bab265e0a93f91c4f23d45de4acba#code) recovers the permit signer and reverts INVALID_SIGNATURE unless it is the owner; no ERC-1271 path.
- [approve](https://etherscan.io/address/0x63b48feb174bab265e0a93f91c4f23d45de4acba#code) sets the caller's allowance through the same internal step that permit ends in.

## Reviewer notes

### Mechanism

Unverified runtime bytecode of a Uniswap V2-style pair (token0, token1, getReserves, mint, burn, swap, skim, sync); revert strings 'UniswapV2: ...'. permit (0xd505accf, entry 0x16ec) checks the deadline against the block time (reverts 'UniswapV2: EXPIRED'), increments nonces[owner] (slot 4), builds the EIP-712 digest from the stored domain separator (slot 3) and the Permit typehash 0x6e71edae..., then STATICCALLs the ecrecover precompile with all remaining gas (0x18b6-0x18b9). It requires the result to be non-zero and equal to the owner argument (0x18c6-0x1912), else reverts 'UniswapV2: INVALID_SIGNATURE' (0x254a), and on success jumps to the internal approve 0x2fc4 (writes allowance slot 2, emits Approval). approve (0x095ea7b3) calls the same 0x2fc4 with CALLER as owner and no signature (0x05a0-0x05a9). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner, while approve sent from the account itself keeps working. The recovery is the only call to the precompile in the code; it forwards all gas, so the new price breaks nothing by itself. At the block totalSupply is 1,000, all held by the zero address (the minimum liquidity of the first mint), so no LP holder exists today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code; after the recovery permit only compares with the owner argument.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (0x18b8).
- Ruled out: a stored or fixed signer: the only address the recovery is compared with is the permit's owner argument.
- Ruled out: a retired pair: totalSupply is 1,000, all at the zero address, so no LP holder exists at the block; mint stays callable, so anyone who adds liquidity would hold LP tokens with this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
