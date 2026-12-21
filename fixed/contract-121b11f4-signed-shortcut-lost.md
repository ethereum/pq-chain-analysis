---
id: contract-121b11f4-signed-shortcut-lost
format: 2
title: Pendle Market LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for such holders; approve by a direct call still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  project: pendle
  label: 'created by Pendle: Compound Market Factory'
  code: bytecode
  code_url: https://etherscan.io/address/0x121b11f4c73dbf3e25688689ba256cfd8bf8b322#code
  copies: 7
  family: 08e8854da55610f92092a4443b1ffab4
  upgradeable: 'no'
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: recover
  bytecode: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  has: 5b600060018686868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the code staticcalls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  has: 6001600160a01b038116158015906117535750886001600160a01b0316816001600160a01b0316145b611798576040805162461bcd60e51b8152602060048201526011602482015270494e56414c49445f5349474e4154555245
  says: permit requires the recovered address to be nonzero and equal to the owner, else reverts INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b3fceacf8ada303352d71ac115b7a27dfd4c07cfa3ae26dd7db5fa938a62a1ab447ffe6c0d25d4b942a357f8c8be58314bac92ee7d83c47f378d1525c752fc6de'
  reverts_with: INVALID_SIGNATURE
  says: 'a permit signed by a key other than the owner''s reaches the signer comparison and reverts INVALID_SIGNATURE:
    the path is not paused'
  for:
  - what
- id: no-1271
  selector: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: approve
  call: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can set an allowance by calling approve directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lp-name
  call: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  fn: name()(string)
  is: Pendle Market
  says: the token names itself Pendle Market on chain
  for:
  - project
  - what
- id: lp-supply
  call: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  fn: totalSupply()(uint256)
  is: 707107231
  says: LP shares are outstanding, held by liquidity providers
  for:
  - whose
- id: base-token
  call: '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the market's base token is USDC
  for:
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x121b11f4c73dbf3e25688689ba256cfd8bf8b322'
  is: 10020047
  says: the market holds about 10 USDC of reserves backing the LP shares
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-121b11f4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. This Pendle Market''s LP
    token permit reverts INVALID_SIGNATURE unless the recovered address is the owner, with all gas forwarded and
    no ERC-1271 path; approve works directly. It holds 10.02 USDC of reserves backing LP shares (users). Project
    pendle rests on name() ''Pendle Market''. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode shows permit staticcalls ecrecover and reverts INVALID_SIGNATURE unless recovered == owner, no 1626ba7e; approve called directly returns true; name() is Pendle Market"
  claims: "7b75a7f167d7e3128904e18dd17c2518520bdad592a4f0472b7ada5740c2d5f1"
related: []
---

## What happens

This Pendle Market LP token lets a holder grant an allowance by an ECDSA-signed permit, which counts only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by a direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract code](https://etherscan.io/address/0x121b11f4c73dbf3e25688689ba256cfd8bf8b322#code) recovers the permit signer and reverts with INVALID_SIGNATURE unless it equals the owner; it has no ERC-1271 call.
- The [contract](https://etherscan.io/address/0x121b11f4c73dbf3e25688689ba256cfd8bf8b322#readContract) also has approve, which a holder calls directly with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. permit (0xd505accf) checks the deadline (PERMIT_EXPIRED), increments the owner's nonce, hashes the EIP-2612 struct (permit typehash 0x6e71edae…) under the stored domain separator, and calls an OpenZeppelin-style ECDSA.recover at 0x2ea2, which staticcalls precompile 1 with all remaining gas (GAS before STATICCALL). At 0x172b-0x1785 it requires recovered != 0 and recovered == owner, else reverts INVALID_SIGNATURE. There is no isValidSignature call. approve (0x095ea7b3) sets the caller's allowance without a signature. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it; approve stays open. The token is the LP share of a market whose base token is USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: ERC-1271 for holders with code: selector 0x1626ba7e and the legacy 0x20c13b0b are absent from the code.
- Ruled out: Fixed gas to the precompile: the recovery passes GAS to STATICCALL, so the higher price does not break it with nobody migrating.
- Ruled out: A paused or closed permit path: a permit with a well-formed signature of another key reverts with INVALID_SIGNATURE at the block, so the path is live and reaches the signer comparison.
- Ruled out: Other copies of this code (6 more addresses) are not part of this card; their state was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
