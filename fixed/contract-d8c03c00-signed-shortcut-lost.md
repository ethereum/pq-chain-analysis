---
id: contract-d8c03c00-signed-shortcut-lost
format: 2
title: Gainswap LP token permit stops working for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals stop for holders whose accounts take real code; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  code: bytecode
  code_url: https://etherscan.io/address/0xd8c03c00afabb5e77a6feac72e07827390629b95#code
  copies: 5
  family: 3e496c01f03e7c875f06756338a28a43
  upgradeable: 'no'
  admin: '0x174a348d1ea9debefededcbaf4770565ae89ce17'
value:
  usd: 1999
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve by direct call instead of permit before moving the LP holder's account to real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-revert
  bytecode: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  has: 4761696e737761703a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with Gainswap: INVALID_SIGNATURE when the recovered signer does not match'
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  fn: name()(string)
  is: Gainswap LP Token
  says: the token is named Gainswap LP Token
  for:
  - what
- id: t0
  call: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: token0 is DAI
  for:
  - what
- id: t1
  call: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: supply
  call: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  fn: totalSupply()(uint256)
  is: '1000000000000000'
  says: the LP supply is 1e15
  for:
  - what
  - whose
- id: admin-lp
  call: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  fn: balanceOf(address)(uint256)
  args:
  - '0x174a348d1ea9debefededcbaf4770565ae89ce17'
  is: '999999999999000'
  says: the admin address holds all LP tokens but the 1,000 locked at the zero address
  for:
  - action
  - what
  - whose
- id: reserves
  call: '0xd8c03c00afabb5e77a6feac72e07827390629b95'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '1000000000000000000000'
  - '1000000000'
  - '1606534794'
  says: the reserves were last updated at timestamp 1606534794 (2020-11-28)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8c03c00, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gainswap DAI/USDT LP token (unverified, Uniswap V2 shape): permit checks only ecrecover (no ERC-1271,
    all gas); a holder whose account takes real code can still approve directly. Re-rated from LOW to INFORMATIONAL
    PQ-19; nearly all LP tokens are the admin EOA''s (operator''s money; reserves unchanged since 2020-11-28). Stays
    a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every displayed claim is backed by a passing check: permit, approve and the INVALID_SIGNATURE revert are in the bytecode, and the name, tokens, supply, holder balance and reserves read as stated. PQ-19 as an INFORMATIONAL migration notice with liveness impact fits a permit next to a direct approve."
  claims: "c3c1ba12f2e90153f23387f280bf6a4ed7041701932de9f31a010d2e1748f396"
related: []
---

## What happens

This DAI/USDT pool LP token accepts permit, an ECDSA-signed approval. A holder whose account takes real code can no longer sign it; approve by direct call still works, and an EIP-7702 delegation keeps working. One address holds nearly all LP; reserves last changed in Nov 2020.

## Evidence

- [The contract's bytecode](https://etherscan.io/address/0xd8c03c00afabb5e77a6feac72e07827390629b95#code) has permit, approve and the INVALID_SIGNATURE revert.

## Reviewer notes

### Mechanism

Unverified UniswapV2-style pair (name 'Gainswap LP Token'). permit (0xd505accf) checks the deadline, increments nonces[owner], recovers the signer with ecrecover (STATICCALL to 0x01 forwarding all gas, bytes 90910190855afa) and requires it non-zero and equal to owner ('Gainswap: INVALID_SIGNATURE'), then sets allowance and emits Approval. approve (0x095ea7b3) sets the same allowance for msg.sender directly. Read from the decompiled code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS (5a) before STATICCALL (fa).
- Ruled out: an ERC-1271 path: none in the decompiled permit.
- Ruled out: a proxy: facts read no proxy and upgradeable no.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
