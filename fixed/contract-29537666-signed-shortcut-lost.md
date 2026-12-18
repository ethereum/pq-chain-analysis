---
id: contract-29537666-signed-shortcut-lost
format: 2
title: Share holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for such a holder; approve by a direct call stays open, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  code: bytecode
  code_url: https://etherscan.io/address/0x29537666a98dc57d0395d77b36502eb8ee5eb2a1#code
  copies: 7
  family: 44476e9df34257892f1101cd0c64b9d2
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
- id: permit-cmp
  bytecode: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  has: 855afa1580156126b0573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906126e65750886001600160a01b0316816001600160a01b0316145b
  says: permit calls the ecrecover precompile with all gas and requires the recovered address to be non-zero and
    equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-msg
  bytecode: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  has: 7f556e697377617056323a20494e56414c49445f5349474e415455524500000000
  says: 'a mismatch reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: permit-approve
  bytecode: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  has: 5b61274289898961331e56
  says: after the check, permit jumps to the internal approve at 0x331e with owner, spender and value
  for:
  - evidence-2
  - what
- id: approve-direct
  bytecode: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  has: 61138433848461331e56
  says: approve calls the same internal approve with the caller as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  fn: name()(string)
  is: Uniswap V2
  says: the share token calls itself Uniswap V2
  for:
  - what
- id: supply
  call: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  fn: totalSupply()(uint256)
  is: 1000
  says: the share supply is 1,000
  for:
  - evidence-3
  - what
- id: zero-bal
  call: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 shares
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  has: 1626ba7e
  absent: true
  says: the code never names the ERC-1271 selector
  for:
  - notes
- id: real-pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852'
  says: the Uniswap V2 factory's WETH/USDT pair is another address
  for:
  - notes
- id: impl-slot
  storage: '0x29537666a98dc57d0395d77b36502eb8ee5eb2a1'
  slot: '0x19'
  is: '0x000000000000000000000000305a2f31ba3468720943a50d1e4e368f147614f4'
  says: slot 25 holds the delegatecall target
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29537666, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19), candidate (bytecode only): an unverified token posing
    as a Uniswap V2 pair (not listed by the factory); its own permit requires ecrecover to return the owner, with
    no ERC-1271 path, and approve works by a direct call. All 1,000 shares sit at the zero address, but mint is
    open, so new holders can appear. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: permit in this address's own code requires ecrecover to return the owner with no ERC-1271 path, and approve works by a direct call. PQ-19 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "908a6c3d58cbf83ecfc5abd9f99b0d3fcf55b48b390bafa41f8f7308cbd79af9"
related: []
---

## What happens

This unverified contract copies a Uniswap V2 pair: a holder of its share token approves a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. All 1,000 shares sit at the zero address.

## Evidence

- The [contract code](https://etherscan.io/address/0x29537666a98dc57d0395d77b36502eb8ee5eb2a1#code) recovers the permit signer with ECDSA and reverts with INVALID_SIGNATURE unless it is the named owner.
- Its [approve](https://etherscan.io/address/0x29537666a98dc57d0395d77b36502eb8ee5eb2a1#code) sets the caller's own allowance with no signature, through the same step as permit.
- The [share token](https://etherscan.io/address/0x29537666a98dc57d0395d77b36502eb8ee5eb2a1#readContract) has a supply of 1,000, all held by the zero address.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf, entry 0x0989) checks the deadline, builds the EIP-712 digest with the stored domain separator and the owner's nonce, and calls the ecrecover precompile with all remaining gas (0x269e-0x269f). At 0x26be-0x26e5 it requires the recovered address to be non-zero and equal to the owner argument, else reverts with 'UniswapV2: INVALID_SIGNATURE'; then it jumps to the internal approve at 0x331e, which writes allowance[owner][spender] and emits Approval. approve (0x095ea7b3, entry 0x04cf -> 0x1377) calls the same internal approve with CALLER as owner. There is no ERC-1271 path. The share token's total supply is 1,000 and balanceOf(0x0) is 1,000: only the locked minimum liquidity exists, so at the block no holder has shares to approve; mint (0x6a627842) can create shares for new depositors, so the path is not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: a proxy: slot 25 holds 0x305a2f31ba3468720943a50d1e4e368f147614f4, but it is only the delegatecall target of two non-standard functions that its owner (slot 7) can replace; permit and approve run in this address's own code.
- Ruled out: a real Uniswap pair: factory() returns the Uniswap V2 factory, but that factory's WETH/USDT pair is 0x0d4a11d5eeac28ec3f61d100daf4d40471f1852, not this address.
- Ruled out: an ERC-1271 path for owners with code: the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the precompile call passes GAS, all remaining gas.
- Ruled out: the six other addresses running this code were not reviewed here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
