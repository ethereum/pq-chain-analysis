---
id: contract-519d97f1-signed-shortcut-lost
format: 2
title: FarmSwap LP token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature of the holder; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  code: bytecode
  code_url: https://etherscan.io/address/0x519d97f11721fef2fd754dd5e368e9ce897ec0c9#code
  copies: 4
  family: 0ede6ee348380b02453d8fdd0aff5477
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to call approve directly once their accounts take real code; permit signatures will stop
  counting.
evidence_level: bytecode
checks:
- id: name
  call: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  fn: name()(string)
  is: Farm-LP-Token
  says: the token's name
  for:
  - what
- id: token0
  call: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: permit-fn
  selector: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  has: 81019281900390910190855afa15801561
  says: the precompile is called with all remaining gas (GAS STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  call: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: 'FarmSwap: INVALID_SIGNATURE'
  says: permit reverts when the recovered signer is not the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x519d97f11721fef2fd754dd5e368e9ce897ec0c9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-519d97f1-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2 style pair (revert strings ''FarmSwap: ...''), token0 WETH, token1 USDT.
    permit (selector d505accf) builds the EIP-712 digest and calls the ecrecover precompile with GAS (bytes ...855afa
    at 0x218e-0x2190); an eth_call of permit with a signature that does not recover the owner reverts ''FarmSwap:
    INVALID_SIGNATURE''. No ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code. approve (095ea7b3) lets the
    holder do the same act directly. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode evidence, as the author
    found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: permit recovers with all the gas, reverts INVALID_SIGNATURE on a mismatch, has no ERC-1271 selector, and approve stays open; this fits PQ-19, a migration notice rated INFORMATIONAL with impact liveness."
  claims: "2aa3cd4709fa7b7d17f093aec359ea366f885478fb488067e5c42d1f47fce9d3"
related: []
---

## What happens

This FarmSwap WETH/USDT pool token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. Permit reverts unless the recovered signer is the holder and never asks the account, so a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x519d97f11721fef2fd754dd5e368e9ce897ec0c9#code) has permit, recovers the signer with all the gas, reverts with INVALID_SIGNATURE on a mismatch and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (revert strings 'FarmSwap: ...'), token0 WETH, token1 USDT. permit (selector d505accf) builds the EIP-712 digest and calls the ecrecover precompile with GAS (bytes ...855afa at 0x218e-0x2190); an eth_call of permit with a signature that does not recover the owner reverts 'FarmSwap: INVALID_SIGNATURE'. No ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code. approve (095ea7b3) lets the holder do the same act directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: fixed gas: the precompile call passes GAS, not a constant.
- Ruled out: proxy or implementation-only: no proxy; runs.tsv lists no proxy or delegate running it, and the address has its own reserves and supply.
- Ruled out: 3 copies of the same code by the same deployer have their own state and are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
