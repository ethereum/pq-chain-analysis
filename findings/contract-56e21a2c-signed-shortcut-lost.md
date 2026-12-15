---
id: contract-56e21a2c-signed-shortcut-lost
format: 2
title: Pair token holders whose accounts take real code lose permit and keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  code: bytecode
  code_url: https://etherscan.io/address/0x56e21a2c443dce05260dfe71b8129ef3264ff1d0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  is: contract
  says: the address holds contract code
  for:
  - notes
- id: sel-permit
  selector: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - justification
  - what
- id: sel-approve
  selector: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - notes
- id: no-1271
  selector: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: ecrec
  bytecode: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  has: 039060015afa15610aa9576102f492
  says: permit STATICCALLs the ecrecover precompile with all remaining gas and checks the call succeeded
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  has: 73ffffffffffffffffffffffffffffffffffffffff831614386118e856
  says: the recovered address must equal the owner argument, else INVALID_SIGNATURE
  for:
  - evidence-1
  - what
- id: approve-bc
  bytecode: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  has: '602435903361337356'
  says: approve passes the caller to the internal approve with no signature
  for:
  - action
  - justification
  - what
- id: approve-direct
  call: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  fn: totalSupply()(uint256)
  is: '1000'
  says: total supply is the 1,000-unit minimum liquidity
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0x56e21a2c443dce05260dfe71b8129ef3264ff1d0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000-unit minimum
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
- who: r-56e21a2c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the team cannot call approve for holder accounts (approve acts for msg.sender); the card
    should say ''Tell holders that permit stops once their account takes real code; a direct approve call keeps
    working.'' (the card was edited after this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate). Dormant: the only LP supply is the 1,000-unit minimum
    at the zero address, stated with checks. Refuter objection resolved: the action now tells holders, not the team,
    to approve directly. Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers to owner (ecrec, owner-eq), direct approve passes the caller (approve-bc, approve-direct), no 1271 selector, supply 1,000 at 0x0: all re-run ok; permit stated live"
  claims: "d2d21a330ad173a4eb92ce67f56f405409aa5a0cf259f6540ab23b23161d26ef"
related: []
---

## What happens

This pair token's permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and a direct approve still works. Its supply is only the 1,000-unit minimum, held at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x56e21a2c443dce05260dfe71b8129ef3264ff1d0#code) recovers the permit signature and requires it to equal the owner, else reverts INVALID_SIGNATURE.
- The [token's](https://etherscan.io/address/0x56e21a2c443dce05260dfe71b8129ef3264ff1d0#code) total supply is the 1,000-unit minimum liquidity, all of it at the zero address.

## Reviewer notes

### Mechanism

Unverified bytecode of a UniswapV2-style pair (revert strings 'UniswapV2: ...', name string 'Uniswap V2', symbol 'UNI-V2'; not attributed to Uniswap: no getPair check was made). permit (0xd505accf, entry pc 0x16ec) requires deadline >= timestamp (pc 0x1754, else 'UniswapV2: EXPIRED'), increments nonces[owner] (slot 4 mapping), builds the EIP-712 digest from PERMIT_TYPEHASH 0x6e71edae... and DOMAIN_SEPARATOR (slot 3), STATICCALLs the ecrecover precompile (address 1) with all remaining gas (pc 0x18b6-0x18b9), requires recovered != 0 and recovered == owner (pc 0x18c6-0x1912), else reverts 'UniswapV2: INVALID_SIGNATURE' (pc 0x26f5), then jumps to the internal approve (pc 0x3373, writes allowance slot 2 and emits Approval). approve (0x095ea7b3, entry pc 0x566) calls the same internal approve with CALLER (pc 0x5a1-0x5a9) and returns true, with no other guard. The only address the signature is compared with is permit's owner argument. At the block totalSupply is 1,000 and balanceOf(0x0) is 1,000: only the 1,000-unit minimum exists, so no holder can use permit today; anyone who adds liquidity would.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code, and after the recovery permit compares only with owner (pc 0x18c6-0x1912).
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x18b8), so the change in price breaks nothing by itself; no replay is listed for this code family.
- Ruled out: a closed permit path: permit has no guard other than the deadline and the signature, so it stays open.
- Ruled out: swap (0x022c0d9f) reads a flag mapping keyed by tx.origin (slot 15) and an environment test (pc 0x27ea: zero base fee, gas price below base fee, coinbase 0xc014ba5e..., chain id other than 1, and others) and takes a second branch (pc 0x2afa) when either is set; this concerns swap only, does not touch permit or approve, and who sets slot 15 was not traced.
- Ruled out: an extra function 0x27ca0afc and getAmountOut/getAmountIn(uint256,uint256,uint256) (0x054d50d4, 0x85f8c259) are in the dispatcher; none reaches the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
