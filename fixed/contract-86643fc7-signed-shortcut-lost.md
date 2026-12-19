---
id: contract-86643fc7-signed-shortcut-lost
format: 2
title: RatelSwap LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86643fc75280df61c61d18b35be5a1caa24254d2'
  project: ratelswap
  code: bytecode
  code_url: https://etherscan.io/address/0x86643fc75280df61c61d18b35be5a1caa24254d2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Point LP holders whose accounts take real code to approve by a direct call, since permit stops accepting
  their signatures.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x86643fc75280df61c61d18b35be5a1caa24254d2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit entry point
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  call: '0x86643fc75280df61c61d18b35be5a1caa24254d2'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit signs the standard EIP-2612 Permit struct
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0x86643fc75280df61c61d18b35be5a1caa24254d2'
  has: 6001600160a01b038116158015906119895750886001600160a01b0316816001600160a01b0316145b6119da57
  says: after the recovery the code requires a non-zero recovered address equal to the owner argument, else it jumps
    to the INVALID_SIGNATURE revert
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x86643fc75280df61c61d18b35be5a1caa24254d2'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: approve-call
  call: '0x86643fc75280df61c61d18b35be5a1caa24254d2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: any holder can approve a spender by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pair-name
  call: '0x86643fc75280df61c61d18b35be5a1caa24254d2'
  fn: name()(string)
  is: RatelSwap LPs
  says: the token names itself RatelSwap LP shares
  for:
  - evidence-2
  - project
  - what
  - whose
- id: token1
  call: '0x86643fc75280df61c61d18b35be5a1caa24254d2'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: one side of the pool is USDT
  for:
  - evidence-2
- id: reserves
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x86643fc75280df61c61d18b35be5a1caa24254d2'
  is: '2509411'
  says: the pool holds liquidity providers' USDT
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-86643fc7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RatelSwap LP pool (unverified): permit requires a non-zero recovered owner (INVALID_SIGNATURE),
    no ERC-1271; approve stays open. PQ-19, candidate on bytecode; whose = users. INFORMATIONAL (re-rated from LOW).
    Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) hashes the EIP-2612 struct, calls ecrecover and requires the result to equal the owner, with no 1271 path; a direct approve returns true"
  claims: "6f84ac084875ff6debcfe692003d75ba8d1b540b993525d5d03d7fa54a0c44ba"
related: []
---

## What happens

This RatelSwap pool's LP token lets a holder approve a spender by an ECDSA signature (permit) or by calling approve. Permit requires the recovered address to be the named owner, so it fails for an owner whose account takes real code; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x86643fc75280df61c61d18b35be5a1caa24254d2#code) has the permit function, the EIP-2612 permit type hash and the revert "RatelSwap: INVALID_SIGNATURE".
- The [contract](https://etherscan.io/address/0x86643fc75280df61c61d18b35be5a1caa24254d2#readContract) is a RatelSwap LP pool of USDT with another token, and approve called directly returns true.

## Reviewer notes

### Mechanism

Unverified code of the Uniswap V2 pair shape (token0, token1, factory, getReserves, permit, nonces, DOMAIN_SEPARATOR, PERMIT_TYPEHASH). permit (selector 0xd505accf, body near 0x17ee) reverts "RatelSwap: EXPIRED" when the deadline has passed, increments the owner's nonce, hashes the EIP-2612 Permit struct with the stored domain separator, calls the ecrecover precompile, and requires the recovered address to be non-zero and equal to the owner argument, else reverts "RatelSwap: INVALID_SIGNATURE"; then it sets the allowance. There is no code-size branch or ERC-1271 call on this path. approve (0x095ea7b3) sets the allowance for msg.sender without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for owners with code: the permit body reads only the deadline, the nonce and the domain separator before the recovery, and compares the result with the owner argument only.
- Ruled out: a pause or flag that closes permit: the only guards on the path are the deadline and the signature; nothing reads a pause slot.
- Ruled out: a gas amount fixed in the code: the recovery call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an unused implementation: the address holds its own reserves and LP supply, and the dossier lists no proxy or copy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
