---
id: contract-23bff4f3-signed-shortcut-lost
format: 2
title: CharterSwap UNI/WETH LP permit fails for holders with real code
status: candidate
severity: INFORMATIONAL
justification: 'Only signed approval is lost: holders can still call approve, and no one holds LP tokens today.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e'
  code: bytecode
  code_url: https://etherscan.io/address/0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e#code
  copies: 6
  family: b05ff76994bd08caee8403bf8d1520ec
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell liquidity providers to approve spenders with a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  call: '0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'CharterSwap: INVALID_SIGNATURE'
  says: permit reverts when the signature does not recover to the named owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  call: '0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder can set an allowance by calling approve directly
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: selpermit
  selector: '0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: nofl
  selector: '0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: pair
  call: '0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e'
  fn: token0()(address)
  is: '0x1f9840a85d5aF5bf1D1762F925BDADdC4201F984'
  says: token0 is UNI
  for:
  - what
- id: name
  call: '0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e'
  fn: name()(string)
  is: CharterSwap LP Token
  says: the token's name
  for:
  - notes
- id: supply
  call: '0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e'
  fn: totalSupply()(uint256)
  is: '1000'
  says: only 1,000 LP units exist
  for:
  - justification
  - what
- id: burned
  call: '0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all of them are the minimum locked at the zero address
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23bff4f3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CharterSwap UNI/WETH pair (unverified, Uniswap V2-style LP token): permit reverts unless the
    signature recovers to the owner named in the call, and the holder can call approve directly. No ERC-1271 path.
    Re-rated LOW -> INFORMATIONAL PQ-19, liveness. No holder is affected today (the only LP tokens are the 1,000
    locked at the zero address), but anyone can add liquidity, so the path is not closed. Candidate on bytecode
    evidence. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNATURE unless ecrecover gives the owner and approve from the holder succeeds on the node; no ERC-1271; supply is only the 1,000 locked units"
  claims: "93e9b793e19e321e80cc3096a5c7437c37a201b485bc5cee470c2f6a9be18516"
related: []
---

## What happens

This CharterSwap UNI/WETH pair's LP token accepts an ECDSA permit and reverts unless the signer recovers to the owner named in the call. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Only the 1,000 locked units exist.

## Evidence

- [permit](https://etherscan.io/address/0x23bff4f3bbd5d1d3f20b9d105798853b723e4e7e#code) with a signature that does not recover to the owner reverts with INVALID_SIGNATURE; a direct approve from the owner succeeds.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 pair fork (name CharterSwap LP Token, token0 UNI, token1 WETH). permit (0xd505accf) builds the EIP-712 digest, recovers it with the ecrecover precompile, and reverts with 'CharterSwap: INVALID_SIGNATURE' unless the recovered address matches the owner argument; a call with a non-matching signature shows that revert. approve (0x095ea7b3) sets the caller's allowance directly. Under EIP-8151 a holder whose account has real code recovers to nothing, so only permit fails for it. totalSupply is 1,000 and balanceOf(0x0) is 1,000: only the minimum liquidity locked at mint exists, so no holder is affected today, but anyone can add liquidity again.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path in permit: the code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a fixed gas amount for the recovery: the scanner found none and the 5 other copies of this code are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
