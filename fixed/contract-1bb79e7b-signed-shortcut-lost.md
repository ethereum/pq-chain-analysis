---
id: contract-1bb79e7b-signed-shortcut-lost
format: 2
title: Pool share permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  code: bytecode
  code_url: https://etherscan.io/address/0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5#code
  copies: 1
  admin: '0x9cb03cf700ff3fa0d6423c74f223527629c5ef33'
value:
  usd: 35103
  whose: operator
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Call approve directly instead of permit once the holder's account takes real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  fn: approve(address,uint256)
  says: the code has approve, the direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit type hash
  for:
  - evidence-1
  - justification
  - what
- id: token0
  call: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: owner
  call: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  fn: owner()(address)
  is: '0x9cb03cf700ff3fa0d6423c74f223527629c5ef33'
  says: the pool's owner
  for:
  - what
  - whose
- id: owner-lp
  call: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cb03cf700ff3fa0d6423c74f223527629c5ef33'
  is: '707106781186546524'
  says: the owner's share balance
  for:
  - what
  - whose
- id: supply
  call: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  fn: totalSupply()(uint256)
  is: '707106781186547524'
  says: all shares
  for:
  - what
  - whose
- id: zero-lp
  call: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 shares are locked at the zero address
  for:
  - what
  - whose
- id: owner-nonce
  call: '0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5'
  fn: nonces(address)(uint256)
  args:
  - '0x9cb03cf700ff3fa0d6423c74f223527629c5ef33'
  is: '0'
  says: the owner has never used permit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1bb79e7b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified WETH pool whose shares have an ECDSA permit beside approve (the permit''s recovery
    is compared directly to the owner argument, all gas forwarded, no ERC-1271 selector). A holder whose account
    takes real code loses only permit: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL, a
    candidate on bytecode evidence. The owner, an account with no code, holds all shares but the 1,000 locked at
    the zero address and has never used permit (permit nonce 0), so whose is operator. The refuter agreed. Read
    by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only an ECDSA signature by the owner (a holder-signed permit passes, a bad one reverts INVALID_SIGNATURE), no 1271 selector in code; approve remains"
  claims: "362fd7e3808dbfcb640ec20b840b7c32e5499b67e7a6ff224bf18adb4895a7b9"
related: []
---

## What happens

This WETH pool's shares have an ECDSA permit beside approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The owner holds all shares but the 1,000 locked ones and has never used permit.

## Evidence

- The [code](https://etherscan.io/address/0x1bb79e7bfa86660a08b969d0fa1299e5cc7d2ec5#code) has permit with the standard permit type hash, and approve.

## Reviewer notes

### Mechanism

Unverified pair code with the Uniswap V2 pool interface (token0 WETH, getReserves, mint, burn, swap) and an LP token with permit (selector 0xd505accf) whose type hash is the standard EIP-2612 PERMIT_TYPEHASH, recovered with ecrecover and compared with the owner argument. Under EIP-8151 an owner whose account has real code recovers nothing, so permit fails for it; approve (0x095ea7b3) by direct call still sets the allowance. The pool owner (an EOA) holds 707106781186546524 of 707106781186547524 shares; the other 1,000 sit at the zero address. Its permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a locked path: approve and transfer remain direct calls, so nothing is locked.
- Ruled out: other holders: totalSupply minus the owner's and the zero address's balances is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
