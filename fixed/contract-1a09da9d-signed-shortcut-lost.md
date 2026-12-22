---
id: contract-1a09da9d-signed-shortcut-lost
format: 2
title: LP token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder moves to real code; a direct approve still works and
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb#code
  copies: 3
  family: c5f859dea04a064f427f5801a2634052
  upgradeable: 'no'
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell LP token holders to approve spenders directly instead of by permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: token0
  call: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  fn: token0()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the pool's first token is DAI
  for:
  - what
- id: token1
  call: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: typehash
  bytecode: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash
  for:
  - what
- id: sig-revert
  bytecode: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  has: 855afa158015611994573d6000803e3d6000fd
  says: the recovery is a staticcall that forwards all remaining gas and bubbles up its failure
  for:
  - evidence-1
  - what
- id: bad-sig
  call: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b6f8d6d5e76114fc3a55e5ddaeb77cd9277a544d81acb77f93bf070752edf5f5e468f68072f52472e0f5630934b20fd9051a79ccc119d9960020aec4bc6246faf'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: permit reverts when the recovered address is not the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: nonce0
  call: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  fn: nonces(address)(uint256)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0
  says: the test owner's permit nonce is 0, the nonce the signature below signs
  for:
  - notes
- id: good-permit
  call: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b6f8d6d5e76114fc3a55e5ddaeb77cd9277a544d81acb77f93bf070752edf5f5e468f68072f52472e0f5630934b20fd9051a79ccc119d9960020aec4bc6246faf'
  is: 0x
  says: 'a permit signed with ECDSA by the owner''s key (test key 1) succeeds at the block: the signed path is live'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a holder sets the same allowance by a direct approve call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - action
  - evidence-3
  - what
- id: no-1271-legacy
  selector: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-3
- id: supply
  call: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  fn: totalSupply()(uint256)
  is: 120093971538957774
  says: LP tokens are outstanding, each a share of the pool's reserves
  for:
  - whose
- id: zero-lp
  call: '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: only the 1,000 minimum-liquidity units are locked at the zero address; the rest belongs to liquidity providers
  for:
  - whose
- id: dai-held
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb'
  is: 5314288806039629180
  says: the pool holds the DAI its liquidity providers deposited
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a09da9d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gocheto DAI/WETH LP token: permit ecrecover only, approve stays; PQ-19 INFORMATIONAL, candidate
    on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Gocheto DAI/WETH LP token: permit ecrecover only, approve stays; PQ-19 INFORMATIONAL, candidate on bytecode. Refuter agreed."
  claims: "34b27d9c9eac8e13d746574bbf537640889496bc291568608b96ce459313a4c0"
related: []
---

## What happens

This DAI/WETH pool's LP token lets a holder approve a spender by an ECDSA permit or by a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb#code) recovers the signer with ecrecover and reverts with "UniswapV2: INVALID_SIGNATURE" unless it is the owner.
- [approve](https://etherscan.io/address/0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb#code) sets the same allowance by a direct call from the holder, with no signature.
- The [code](https://etherscan.io/address/0x1a09da9d1dfc0d358ae91c75c290d25b65b19aeb#code) has no ERC-1271 isValidSignature call, so a holder with real code is never asked another way.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (name() is "Gocheto LP Token", token0 DAI, token1 WETH). permit (0xd505accf) requires deadline >= now ("UniswapV2: EXPIRED"), builds the EIP-712 digest from the stored DOMAIN_SEPARATOR (slot 3), the standard permit typehash and nonces[owner]++, calls the ecrecover precompile with all remaining gas (DUP6 GAS STATICCALL, no fixed amount), and requires the recovered address to be non-zero and equal to owner, else "UniswapV2: INVALID_SIGNATURE"; then it sets the allowance. No signature checker library is used: the recovery is inline, with no ERC-1271 path. The path is live at the block: an eth_call of permit with a fresh signature of a test key at nonce 0 succeeds, and the bytecode has no pause or owner guard on it. approve (0x095ea7b3) sets the caller's allowance directly; an eth_call from the same holder returns true. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it, while approve, transfer and burn stay open by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount to the precompile: the call forwards all gas (bytes 855afa at the recovery), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a closed path: the signed permit succeeds in an eth_call at the block; its only guards are the caller's deadline and the holder's nonce.
- Ruled out: a lock: approve works by direct call, so the same act stays open; nothing is held hostage by the signature.
- Ruled out: unused code: this address is the third pair of factory 0x0f8018bd90c61ee0b4d3c75b0fbde738a70b788e (allPairsLength 3) and holds reserves; the other two pairs, 0xfcd5d7c56329a1ca2f7b263f3703932c98f1addb and 0xb0a1810138522a0520b22a072afbd8024e34d4f1, run the same code (same code hash) as separate contracts, not proxies, and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
