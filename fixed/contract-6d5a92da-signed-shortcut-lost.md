---
id: contract-6d5a92da-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose permit on this pair
status: candidate
severity: INFORMATIONAL
justification: Permit fails only after a holder moves to real code; a direct approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  code: bytecode
  code_url: https://etherscan.io/address/0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94#code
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
- id: sel-permit
  selector: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: sel-approve
  selector: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: recover
  bytecode: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  has: 60015afa15610df8576102f4926118b473ffffffffffffffffffffffffffffffffffffffff6000511680151590816118b9575b50612490565b612ef756
  says: permit calls the ecrecover precompile with all remaining gas, needs a non-zero result, then calls the internal
    approve
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  has: 5b905073ffffffffffffffffffffffffffffffffffffffff831614386118ae56
  says: permit compares the recovered address with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  has: 5b1561249757565b60646040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152601c60248201527f556e697377617056323a20494e56414c49445f5349474e4154555245000000006044820152fd
  says: when the check fails, permit reverts with an INVALID_SIGNATURE message
  for:
  - what
- id: no-1271
  bytecode: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-caller
  bytecode: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  has: 5b6024359033612ef756
  says: approve passes msg.sender as the owner to the same internal approve permit uses, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP token supply at the block is 1,000 units
  for:
  - what
- id: zero-bal
  call: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 units, the minimum the first mint locks
  for:
  - what
- id: token0
  call: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: 'the pair is initialized: token0 is set'
  for:
  - notes
- id: code-here-notes
  code: '0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94'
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
- who: r-6d5a92da, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: recover, owner-eq, no-1271 and approve-caller show permit needs ecrecover to equal the owner beside a signature-free approve; supply and zero-bal back the 1,000-unit LP supply"
  claims: "df288de0bcc87d07d7da1c9ed82e3226a1ddcae55cf1611b668dbff405a30428"
related: []
---

## What happens

This pair's LP token lets a holder approve a spender directly or by ECDSA-signed permit. Permit needs a signature that recovers to the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps it. Its only LP supply is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x6d5a92daa0507a034c1e7c73d96a0bfdc6f3bc94#code) needs ecrecover to return the named owner, with no ERC-1271 path; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (selector 0xd505accf, entry 0x16b2) checks the deadline against the block time, builds the EIP-712 digest from the stored domain separator (slot 3), the standard Permit typehash and the owner's nonce (mapping at slot 4), which it increments, and calls the ecrecover precompile with all remaining gas (GAS, STATICCALL at 0x187f). It then requires the result to be non-zero and equal to the owner argument, else reverts with an INVALID_SIGNATURE message (0x18a4-0x18d8, 0x2490), and on success calls the internal approve with that owner (0x2ef7). approve (0x095ea7b3, 0x0566) calls the same internal approve with msg.sender and no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner while approve and transfer from the account itself keep working. The code is a constant-product pair (token0, token1, getReserves, mint, burn, swap, skim, sync). At the block totalSupply is 1,000 and the zero address holds all 1,000 units, the minimum the first mint locks, so no LP holder exists today; token0 is set, so the pair was initialized. The pair keeps its mint function, so anyone who adds liquidity again holds LP tokens with this permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the final ERC-1271 selector 1626ba7e and the legacy 20c13b0b appear nowhere in the runtime code, and permit has no code-size branch between the recovery (0x187f) and the comparison (0x18d3).
- Ruled out: a break with nobody migrating: the recovery forwards all remaining gas (GAS before STATICCALL at 0x187e), and the dossier lists no replays for this code.
- Ruled out: a locked balance: approve (0x0566) and transfer need no signature, so a holder that moves to real code keeps full control of its LP tokens.
- Ruled out: an unused implementation: the pair is not behind a proxy (dossier facts) and token0 is set at the block, so the pair was initialized.
- Ruled out: setting the row aside unreviewed: the dossier reads two tokens held by the address, so it does not meet the no-use condition, although nothing called it in the 90 days to the block and no recovery is on record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
