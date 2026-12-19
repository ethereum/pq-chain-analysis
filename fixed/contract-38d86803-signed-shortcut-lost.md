---
id: contract-38d86803-signed-shortcut-lost
format: 2
title: USDC-WETH pool token's permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: a holder can still call approve itself, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  code: bytecode
  code_url: https://etherscan.io/address/0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Call approve directly instead of permit once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: token0
  call: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  fn: token0()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token0 is USDC
  for:
  - what
- id: token1
  call: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
- id: permit-fn
  selector: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - notes
- id: permit-valid
  call: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cc675fefe1e2bb2ea3e8e90d9b64b128e228ef25cda6be0e293bb7fb1a8294e0a13aeb92dbf35e429f0b9449be6744473c523ff2042347aab0f3b0814326e96e0'
  is: 0x
  says: a permit ECDSA-signed by the holder's key (throwaway key 1, nonce 0) is accepted at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the holder reverts with INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: the code holds the INVALID_SIGNATURE revert reason of the recovered-address check
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
- id: approve-direct
  call: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can call approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's supply is 1,000 units
  for:
  - evidence-3
  - what
- id: zero-bal
  call: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole supply
  for:
  - evidence-3
  - what
- id: gas-all
  bytecode: '0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f'
  has: 1f1981019281900390910190855afa158015
  says: 'the recovery staticcall is preceded by GAS: it forwards all remaining gas'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38d86803, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap-V2-style USDC/WETH pair (factory 0xff3cbf4c, not Uniswap''s own): permit accepts
    only an ECDSA signature recovering the holder, no ERC-1271 path; approve works directly. The minimum liquidity
    sits at the zero address and reserves are dust, but anyone can still mint. A migration notice: re-rated from
    the study''s LOW to INFORMATIONAL (PQ-19). Refuter agreed. Candidate on bytecode evidence; whose and the team
    are open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "faa5c81969ac656798b4810fbc172aa2a8034bcb620075938dae0db92e6559c3"
related: []
---

## What happens

This USDC-WETH pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works. Today the zero address holds its whole supply.

## Evidence

- The [contract](https://etherscan.io/address/0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f#code) sets an allowance from a permit whose ECDSA signature recovers the holder, reverts with INVALID_SIGNATURE otherwise, and has no ERC-1271 function.
- Its [approve](https://etherscan.io/address/0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f#code) sets the caller's own allowance with no signature.
- Its [supply](https://etherscan.io/address/0x38d8680366bf5b42dbbc94a8eee996ce4d712e2f#code) is 1,000 units, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (name() Uniswap V2, token0 USDC, token1 WETH, factory 0xff3cbf4c...7776, not Uniswap's own factory). permit(owner, spender, value, deadline, v, r, s) checks the deadline, builds the EIP-712 digest with PERMIT_TYPEHASH and the owner's nonce, calls ecrecover and requires a nonzero result equal to owner, else reverts 'UniswapV2: INVALID_SIGNATURE'; then it sets the allowance. A permit signed by a throwaway key (0x7e5f...5bdf, nonce 0) succeeds in an eth_call at the block; a junk signature reverts with INVALID_SIGNATURE. approve(spender, value) sets msg.sender's allowance directly. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit reverts for it while approve, transfer and transferFrom keep working. Read from the bytecode and a decompilation; no verified source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: A fixed gas amount for the recovery: the staticcall before the INVALID_SIGNATURE check is preceded by GAS (bytes 855afa), so it forwards all remaining gas; no PQ-14 issue.
- Ruled out: Other signed functions: the selector list shows only permit takes a signature; swap is gated by calls to the factory and tx.origin, not by a signature.
- Ruled out: A retired pair: the whole supply (1,000) sits at the zero address and the reserves are dust (2 USDC units, 477,602,507 wei of WETH), but mint has no signature or owner gate in the decompilation and the address had 7 calls in the 90 days to the block, so it is filed as in use with its state stated.

### Questions

- The code is unverified: a second reading of permit in the bytecode is needed before the card is confirmed.
- Which team deployed this pool and its factory 0xff3cbf4c0cf9aaf599c96005579dd78e4fc7776 is not established; whether the pool is retired (its whole supply at the zero address) is for a reader, from its 7 transactions in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
