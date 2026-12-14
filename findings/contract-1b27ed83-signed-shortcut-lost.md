---
id: contract-1b27ed83-signed-shortcut-lost
format: 2
title: Dormant pair's liquidity token loses permit for holders with real code
status: candidate
severity: INFORMATIONAL
justification: No tokens are held today; if minted, a holder loses permit only by moving to real code and keeps
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  code: bytecode
  code_url: https://etherscan.io/address/0x1b27ed834ee2e0849b915f4d934693e7297dbf71#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve rather than permit for any new liquidity tokens once the holder's account takes real code.
evidence_level: bytecode
checks:
- id: self-code
  code: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  is: contract
  bytes: 11723
  says: the address runs 11,723 bytes of code at the block
  for:
  - notes
- id: permit-sel
  selector: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas; it is the only such call
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with "UniswapV2: INVALID_SIGNATURE" when the recovered address is not the owner'
  for:
  - evidence-1
- id: approve-sel
  selector: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  bytecode: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  has: 6024359033612b8d56
  says: approve passes the amount and msg.sender to the same allowance write permit uses, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: origin-gate
  bytecode: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  has: 7f0000000000000000000000009bac1cd658b6c1f2680bbdf5a8f3e36d5e0456181632
  says: mint, burn and swap compare tx.origin with the immutable 0x9bac1cd6...
  for:
  - notes
- id: caller-gate
  bytecode: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  has: 337f000000000000000000000000a87c975255c98c0c69b4a0657195fce5696704e0
  says: the alternative to that gate is msg.sender equal to the immutable 0xa87c9752...
  for:
  - notes
- id: total-supply
  call: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 liquidity tokens exist at the block
  for:
  - evidence-3
  - justification
  - what
- id: token0
  call: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  fn: token0()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pair's first token is USDC
  for:
  - notes
- id: token1
  call: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair's second token is WETH
  for:
  - notes
- id: reserves
  call: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 1
  - 11577192
  - 1765915367
  says: reserves of 1 USDC unit and 11,577,192 wei of WETH, last updated 2025-12-16
  for:
  - notes
- id: lp-zero
  call: '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds all 1,000 liquidity tokens
  for:
  - evidence-3
  - justification
  - what
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  is: 1
  says: the pair holds 1 USDC unit
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b27ed834ee2e0849b915f4d934693e7297dbf71'
  is: 11577192
  says: the pair holds 11,577,192 wei of WETH
  for:
  - notes
- id: gate-account-code
  code: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  is: delegation
  bytes: 23
  says: the gate's tx.origin account is an EIP-7702 delegated account
  for:
  - notes
- id: gate-account-nonce
  nonce: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  is: 1433
  says: that account has sent 1,433 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b27ed83, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. Unverified pair code read from bytecode, so the card stays
    a candidate; the deployer-only paths in this code are in the reviewer notes, not on the card. The only LP supply
    is the 1,000-unit minimum at the zero address, stated with totalSupply and balanceOf(0x0) checks. Reader correction
    after the refuter agreed: ''all 1,000 LP tokens'' reworded to the 1,000-unit minimum, as another refuter showed;
    the card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the ecrecover result with the owner, approve direct; totalSupply and balanceOf(0x0) show only the locked minimum"
  claims: "5e906a00f8024d11ae0a18e3aca5d24133eaf1afd7068c4afdd4144088db2b6d"
related: []
---

## What happens

Liquidity token holders can set an allowance by permit, an ECDSA signature, or by approve. Its only LP supply is the 1,000-unit minimum at the zero address, so no holder has a permit today. If tokens are minted again, a holder whose account takes real code loses permit and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0x1b27ed834ee2e0849b915f4d934693e7297dbf71#code) recovers the signer with ecrecover and reverts "UniswapV2: INVALID_SIGNATURE" unless it is the owner.
- [approve](https://etherscan.io/address/0x1b27ed834ee2e0849b915f4d934693e7297dbf71#code) sets the caller's own allowance with no signature.
- [totalSupply](https://etherscan.io/address/0x1b27ed834ee2e0849b915f4d934693e7297dbf71#readContract) is 1,000 base units, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code (11,723 bytes). permit(address,address,uint256,uint256,uint8,bytes32,bytes32), dispatched at 0x0371, requires v to fit a byte and deadline >= block.timestamp (else "UniswapV2: EXPIRED"), increments nonces[owner] and builds the EIP-712 digest, and calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x0503). It requires the recovered address to be non-zero and equal to owner (0x050c-0x05a0), else reverts "UniswapV2: INVALID_SIGNATURE", and then writes allowance[owner][spender] through the shared _approve at 0x2b8d. approve(address,uint256) at 0x1aef calls the same _approve with msg.sender as owner and has no other guard. permit has no pause, owner or origin gate. Separately, mint, burn and swap (gates at 0x1059, 0x0a36, 0x1cfd) run only when tx.origin is 0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618 or msg.sender is 0xa87c975255c98c0c69b4a0657195fce5696704e0 (both immutables), else revert "R"; initialize runs only for msg.sender 0x9bac... and factory() returns the constant 0x5c69bee7... The bytecode has no DELEGATECALL, no SELFDESTRUCT and no upgrade or owner function. At the block the pair holds USDC and WETH (token0, token1) with reserves of 1 USDC unit and 11,577,192 wei, equal to its balances; totalSupply is 1,000 and all of it is at the zero address (the locked minimum liquidity), so nobody holds liquidity tokens. Minting again needs the gate; 0x9bac... is a live account (nonce 1,433, an EIP-7702 delegation).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: the bytecode has no 0x1626ba7e and permit's only check is the ecrecover result against owner (0x0503-0x05a0).
- Ruled out: a gas amount fixed in the code: the ecrecover call forwards all gas (GAS before STATICCALL at 0x0505); the dossier lists no recoveries and no replays.
- Ruled out: a closed path: permit has no pause, owner or origin gate; each call sets its own deadline.
- Ruled out: a missing direct path: approve(address,uint256) sets the caller's own allowance with no signature (0x1aef, 0x2b8d).
- Ruled out: the mint, burn and swap gate (tx.origin 0x9bac... or msg.sender 0xa87c...): no signature is on that path, so it is not this issue and is not filed on its own.
- Ruled out: a pair of Uniswap's: name() and factory() return constants, but initialize answers only 0x9bac..., so no project is named; Uniswap's getPair was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
