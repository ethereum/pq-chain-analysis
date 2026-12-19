---
id: contract-6e301e14-signed-shortcut-lost
format: 2
title: Liquidity holders whose accounts take real code lose this pair's permit
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses only the signed permit; calling approve directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e301e140402baa8310d303a57999f8003fee251'
  code: bytecode
  code_url: https://etherscan.io/address/0x6e301e140402baa8310d303a57999f8003fee251#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders to call approve directly instead of signing a permit once their accounts take real
  code.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x6e301e140402baa8310d303a57999f8003fee251'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pair exposes permit
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0x6e301e140402baa8310d303a57999f8003fee251'
  fn: approve(address,uint256)
  says: the pair exposes approve
  for:
  - action
  - what
- id: ecdsa
  bytecode: '0x6e301e140402baa8310d303a57999f8003fee251'
  has: 60015afa156105b45773ffffffffffffffffffffffffffffffffffffffff8551169081151591826105aa575b50501561
  says: permit calls the ecrecover precompile with all gas and requires a non-zero recovered address equal to the
    owner
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x6e301e140402baa8310d303a57999f8003fee251'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a mismatch reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - notes
- id: permit-approve
  bytecode: '0x6e301e140402baa8310d303a57999f8003fee251'
  has: '6105499261345156'
  says: after the signature check, permit jumps to the internal approve at 0x3451
  for:
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0x6e301e140402baa8310d303a57999f8003fee251'
  has: 5b602435903361345156
  says: approve calls the same internal approve at 0x3451 with the caller as owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x6e301e140402baa8310d303a57999f8003fee251'
  has: 1626ba7e
  absent: true
  says: no final ERC-1271 selector in the code
  for:
  - what
- id: nolegacy1271
  bytecode: '0x6e301e140402baa8310d303a57999f8003fee251'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - what
- id: supply
  call: '0x6e301e140402baa8310d303a57999f8003fee251'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the liquidity token's supply is 1,000 units
  for:
  - what
- id: zero
  call: '0x6e301e140402baa8310d303a57999f8003fee251'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 units are the minimum held by the zero address
  for:
  - what
- id: code-here-notes
  code: '0x6e301e140402baa8310d303a57999f8003fee251'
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
- who: r-6e301e14, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit's ECDSA-only check and the direct approve twin are both shown by the bytecode checks (0x3451); supply 1,000 at 0x0 gives the dormant state; set-aside fails: tokens_held 2"
  claims: "dc3015727d5ef172b96d6ee840a39711b8824a3b39ae5ee4f520ff2b7b7304a6"
related: []
---

## What happens

This pair's liquidity token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Its only supply is the 1,000-unit minimum at the zero address, so it is dormant. A holder whose account takes real code would lose permit only; approve and EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0x6e301e140402baa8310d303a57999f8003fee251#code) recovers the signer with ECDSA and approves only if it is the owner; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

Unverified code (15,286 bytes). permit (0xd505accf, entry 0x037c) checks the deadline, reads and increments nonces[owner], hashes the PERMIT_TYPEHASH struct under the stored DOMAIN_SEPARATOR with the 0x1901 prefix, and calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x050e). It requires the recovered address to be non-zero and equal to owner, else reverts 'UniswapV2: INVALID_SIGNATURE', then jumps to the internal approve at 0x3451 (writes the allowance, emits Approval). approve (0x095ea7b3, entry 0x1b0b) calls the same internal approve with CALLER as owner, so a holder can always set the same allowance directly. At the block totalSupply is 1,000 and balanceOf(0x0) is 1,000: the only supply is the 1,000-unit minimum at the zero address, so no holder can use permit today; anyone who adds liquidity makes it live again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the runtime code.
- Ruled out: A fixed gas amount to the precompile: permit forwards all remaining gas (GAS before STATICCALL at 0x050e), so nothing fails under the change with nobody migrating.
- Ruled out: Attribution: the revert strings say 'UniswapV2', but no read shows Uniswap's factory lists this pair, so the card names no project.
- Ruled out: Use: the dossier records no call in the 90 days to the block and no recovery on record; no copies or dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
