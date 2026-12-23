---
id: contract-bb5923d7-signed-shortcut-lost
format: 2
title: Fastswap WBTC-WETH pool permit stops for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca'
  label: 'deployed by Toshify.Finance: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca#code
  copies: 11
  family: ea9f19a7e2467b4383632f0b1f0fa678
  upgradeable: 'no'
value:
  usd: 415
  basis: held
activity:
  txs_90d: 112
impact: liveness
action: Tell liquidity providers whose accounts take real code to approve with a direct call instead of permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca'
  fn: name()(string)
  is: Fastswap V1
  says: the liquidity token is named Fastswap V1
  for:
  - what
- id: t0
  call: '0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca'
  fn: token0()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: token0 is WBTC
  for:
  - what
- id: t1
  call: '0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
- id: permit
  selector: '0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca'
  has: 601f1981019281900390910190855afa
  says: the signature recovery is a STATICCALL that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca'
  has: 466173747377617056313a20494e56414c49445f5349474e4154555245
  says: 'permit reverts with FastswapV1: INVALID_SIGNATURE when the recovered address does not match'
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
- who: r-bb5923d7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fastswap V1 WBTC/WETH pool (unverified, Uniswap V2 shape): permit checks only ecrecover with
    all gas (no ERC-1271); a holder whose account takes real code can still approve directly. Re-rated from LOW
    to INFORMATIONAL PQ-19; holds about $415 of its own reserves (whose open). Stays a candidate (bytecode only).
    The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass at the block: permit and approve both exist, recovery forwards all remaining gas, and a mismatched signer reverts. PQ-19, migration-notice, INFORMATIONAL, liveness and the direct-approve action all follow the rules."
  claims: "89b0cf8a4aa5939903a7b986543505bed60d467c212394010db40c50a0610b2e"
related: []
---

## What happens

This Fastswap pool of WBTC and WETH issues liquidity tokens that holders can approve with a signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve stays open.

## Evidence

- The [contract's code](https://etherscan.io/address/0xbb5923d7e55f7dc9b9c14f26710d6fbe976fe4ca#code) has permit, recovers the signer with all remaining gas and rejects a mismatch, and has approve.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2-style pair (name 'Fastswap V1', factory 0x5bdd..c899, token0 WBTC, token1 WETH). permit (0xd505accf) calls the ecrecover precompile by STATICCALL forwarding all gas (bytes ...855afa) and reverts with 'FastswapV1: INVALID_SIGNATURE' when the recovered address is not the owner. approve (0x095ea7b3) sets the same allowance by a direct call from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: ERC-1271: the code has no call to isValidSignature on the permit path; the only revert string for it is INVALID_SIGNATURE.
- Ruled out: fixed gas: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks under the new price by itself.
- Ruled out: unused address: it is a live pool with liquidity tokens outstanding (totalSupply 190243505600).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
