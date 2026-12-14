---
id: uniswapv2pair-7683c1ac-signed-shortcut-lost
format: 2
title: TLP holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x7683c1acda6a5275c3caba090c2ec79d6200279a#code
  copies: 2
  family: 8e8e039a4b709a64962aded8d97d46d3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers to call approve directly, not sign permits, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sig
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Teddy: INVALID_SIGNATURE'
  says: permit with a signature that does not recover to the named holder reverts with INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expired
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 0
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Teddy: EXPIRED'
  says: permit's only guard before the signature is the deadline
  for:
  - what
- id: compare
  bytecode: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  has: 6001600160a01b038116158015906117045750886001600160a01b0316816001600160a01b0316145b61175557
  says: after the recovery the code requires the recovered address to be non-zero and equal to the owner argument,
    else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover-gas
  bytecode: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  has: 855afa15801561
  says: the recovery is a STATICCALL given all remaining gas
  for:
  - notes
- id: permit-sel
  selector: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: approve
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: no-pause
  selector: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: no-owner
  selector: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: owner()
  absent: true
  says: the code has no owner
  for:
  - notes
- id: no-transfer-owner
  selector: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: transferOwnership(address)
  absent: true
  says: the code has no ownership transfer
  for:
  - notes
- id: no-upgrade
  selector: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-proxy
  storage: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: token0
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: token0()(address)
  is: '0x10f6f2b97f3ab29583d9d38babf2994df7220c21'
  says: the pool's first token is TEDDY
  for:
  - what
- id: teddy-sym
  call: '0x10f6f2b97f3ab29583d9d38babf2994df7220c21'
  fn: symbol()(string)
  is: TEDDY
  says: the first token's symbol is TEDDY
  for:
  - notes
- id: token1
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: lp-sym
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: symbol()(string)
  is: TLP
  says: the pool token's symbol is TLP
  for:
  - notes
- id: supply
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's supply is 1,000 units
  for:
  - what
- id: locked-min
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 units are at the zero address
  for:
  - what
- id: self-lp
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  is: 0
  says: the pool holds none of its own shares
  for:
  - notes
- id: bal-teddy
  call: '0x10f6f2b97f3ab29583d9d38babf2994df7220c21'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  is: 1
  says: the pool holds 1 wei of TEDDY
  for:
  - notes
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  is: 1197085030496
  says: the pool holds 1,197,085,030,496 wei of WETH
  for:
  - notes
- id: reserves
  call: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 1
  - 1197085030496
  - 1668798299
  says: the reserves equal the pool's balances
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
- id: srcname
  source: '0x7683c1acda6a5275c3caba090c2ec79d6200279a'
  file: UniswapV2Pair.sol
  line: 310
  has: contract UniswapV2Pair is IUniswapV2Pair, UniswapV2ERC20
  says: the verified source names the contract UniswapV2Pair
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7683c1ac, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card shows the code as verified, but the dossier reads it unverified with no source;
    contract.code should be ''bytecode'' with the Etherscan bytecode page (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TEDDY/WETH Uniswap V2 style pair (UniswapV2Pair): the LP permit accepts only ECDSA, no ERC-1271;
    a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live. The refuter
    objected that the header says verified while the dossier read unverified; the source sites now answer verified
    (UniswapV2Pair), as the gate reads them, so the header stands, and the notes and name were corrected to match
    with a source check.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (UniswapV2Pair.sol:187-198) needs ecrecover == owner with only a deadline guard, no 1271 or pause; approve (169) is the direct twin; node checks and supply reads all pass"
  claims: "d4f30d4c37f73be78147cae492524e754f05b289e8953c1dc8fd4931aa60c4d8"
related: []
---

## What happens

This TEDDY and WETH pool token lets a holder approve a spender directly or by permit. Permit takes only the holder's ECDSA signature, so a holder whose account takes real code loses it; approve and EIP-7702 delegations still work. Permit is live, with no pause; only the zero address holds shares.

## Evidence

- [permit](https://etherscan.io/address/0x7683c1acda6a5275c3caba090c2ec79d6200279a#code) reverts with INVALID_SIGNATURE unless the recovered address is the holder named in the call.
- [approve](https://etherscan.io/address/0x7683c1acda6a5275c3caba090c2ec79d6200279a#code) takes no signature: a holder calls it from its own account.

## Reviewer notes

### Mechanism

Verified source (UniswapV2Pair.sol) of a Uniswap V2 style pair whose revert strings start with Teddy. permit checks the deadline (Teddy: EXPIRED), builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (offset 0x16bc GAS STATICCALL), then requires the result to be non-zero and equal to the owner argument (offsets 0x16dc-0x1708), else reverts Teddy: INVALID_SIGNATURE. approve sets the caller's own allowance without a signature. The total supply is the 1,000 units locked at the zero address, so no account holds shares that a permit could spend at the block. The pool holds 1 wei of TEDDY and 1,197,085,030,496 wei of WETH, equal to its reserves, and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither the 0x1626ba7e nor the 0x20c13b0b selector.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: an owner sweep: the code has no owner() and no transferOwnership.
- Ruled out: a fixed gas amount: the recovery is called with all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: other holdings: the pool holds no shares of itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
