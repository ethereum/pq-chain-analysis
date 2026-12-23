---
id: contract-1cddd402-signed-shortcut-lost
format: 2
title: This pool's signed LP-token permit stops for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  code: bytecode
  code_url: https://etherscan.io/address/0x1cddd402c6caeebca5889bc1a2e633579361cfdd#code
  copies: 5
  family: be39be4ab713a790f051d0614815ecd1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers to approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-selector
  selector: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches EIP-2612 permit
  for:
  - evidence-1
- id: permit-typehash
  bytecode: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit(owner,spender,value,nonce,deadline) type
  for:
  - evidence-1
- id: permit-ecdsa
  bytecode: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  has: 5afa1580156117f9573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b0381161580159061182f5750886001600160a01b0316816001600160a01b0316145b61188057
  says: permit calls ecrecover with all gas and reverts unless the result is non-zero and equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  has: 5b61188b898989611e2156
  says: after the signature check permit calls the internal approve function at 0x1e21 with owner, spender and value
  for:
  - what
- id: approve-selector
  selector: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - evidence-2
- id: approve
  bytecode: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  has: 5b6000610b26338484611e21565b5060015b9291505056
  says: approve calls the same internal approve function at 0x1e21 with the caller as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: code
  code: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  is: contract
  bytes: 9069
  says: the address runs 9,069 bytes of contract code
  for:
  - notes
- id: pool-factory
  call: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: factory()(address)
  args: []
  is: '0x14b1d795805ba3472c97b1ad609adb5aff67edf2'
  says: the factory that created this pool
  for:
  - notes
- id: pool-token0
  call: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: token0()(address)
  args: []
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the pool's first token is DAI
  for:
  - what
- id: pool-token1
  call: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: reserves
  call: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '64638'
  - '16'
  - '1639891586'
  says: 'the pool holds dust: 64,638 wei of DAI and 16 wei of WETH, last updated in December 2021'
  for:
  - what
- id: supply
  call: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: only 1,000 LP tokens exist, the minimum liquidity locked by the first mint
  for:
  - what
- id: domain
  call: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0xef77bfae01dbaa2740b99e76fd1e876dc7bb58ff4454b7d98633fc7a181007d6'
  says: permit's domain is mainnet and this address, so a permit signed today verifies
  for:
  - notes
- id: zero-holds-all
  call: '0x1cddd402c6caeebca5889bc1a2e633579361cfdd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds every LP token, so no holder can approve or permit anything today
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1cddd402, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: totalSupply 1000 with 18 decimals is 1,000 base units (1e-15 LP token, the locked minimum
    liquidity), not ''1,000 LP tokens''; the card should say the only LP supply is the minimum liquidity locked
    at the zero address (the card was edited after this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. Unverified pair code read from bytecode, so the card stays
    a candidate; the deployer-only paths in this code are in the reviewer notes, not on the card. The only LP supply
    is the 1,000-unit minimum at the zero address, stated with totalSupply and balanceOf(0x0) checks. Refuter objection
    resolved: ''all 1,000 LP tokens'' reworded to the 1,000-unit minimum liquidity; the card check ran on the final
    text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the ecrecover result with the owner, approve direct, no 1271 selector; supply is only the zero-address minimum"
  claims: "011bb446626f14d7d167a688f054579a465dd47a743264756e642f884c0af896"
related: []
---

## What happens

This DAI/WETH pool's LP token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. Dormant: its only LP supply is the 1,000-unit minimum locked at the zero address. A holder whose account takes real code would lose permit but keep approve.

## Evidence

- [permit](https://etherscan.io/address/0x1cddd402c6caeebca5889bc1a2e633579361cfdd#code) sets the allowance only when ECDSA recovers the holder named in the call; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x1cddd402c6caeebca5889bc1a2e633579361cfdd#code) sets the caller's own allowance directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (Solidity 0.6.12; revert texts 'UniswapV2: ...', a SushiSwap style migrator() hook in mint). permit (selector 0xd505accf, dispatched to 0x1694) checks deadline >= block.timestamp (0x1694-0x169c), increments nonces[owner] (slot 4), builds the EIP-712 digest from DOMAIN_SEPARATOR (slot 3) and the standard Permit typehash 0x6e71edae (0x170a), calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x17e7), requires a non-zero result equal to the owner argument or reverts 'UniswapV2: INVALID_SIGNATURE' (0x1807-0x1833), then calls the internal _approve at 0x1e21 (0x1880-0x188a), which writes allowance (slot 2) and logs Approval. approve (selector 0x095ea7b3, body at 0xb19) calls the same _approve with CALLER as owner and no signature. permit has no pause, owner or other guard beyond the deadline and the signature, and the code holds neither ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: erc1271: the runtime code holds neither isValidSignature(bytes32,bytes) 0x1626ba7e nor isValidSignature(bytes,bytes) 0x20c13b0b, so a holder with real code cannot use permit.
- Ruled out: breaks-by-itself / gas: the only recovery forwards all remaining gas (GAS before STATICCALL at 0x17e7); no fixed gas amount, and the dossier lists no replay for this code family.
- Ruled out: direct-path: approve (0xb19) writes the same allowance through the same internal function as permit, with CALLER as owner.
- Ruled out: path-closed: permit's only guards are the deadline and the signature; there is no pause or owner check on it (0x1694-0x188a).
- Ruled out: unused-implementation: no DELEGATECALL in the code and the tool reads no proxy; token0 (DAI) and token1 (WETH) are set, so the pair was initialized and minted once; it is a pool, not implementation code.
- Ruled out: a second signed path: the scanner counts one precompile recovery in this code (n_ec 1), the permit's, and INVALID_SIGNATURE is the code's only signature revert text.
- Ruled out: copies: four other addresses run this code (family be39be4a); this card is this address alone.
- Ruled out: whose: no holder other than the zero address holds LP tokens (totalSupply 1000 = balanceOf(0x0)), so whose is left empty; the pool's factory 0x14b1d795 is not shown to be any named team's, so no project is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
