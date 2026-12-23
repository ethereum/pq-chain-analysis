---
id: contract-061e3046-signed-shortcut-lost
format: 2
title: Safeswap V1 pool token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses permit but can still call approve, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x061e3046613a83c808baa0186c502537ce25de5f'
  code: bytecode
  code_url: https://etherscan.io/address/0x061e3046613a83c808baa0186c502537ce25de5f#code
  copies: 11
  family: 63859be70d5640cb74179f62d4e1ff6a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell liquidity holders to call approve instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x061e3046613a83c808baa0186c502537ce25de5f'
  fn: name()(string)
  is: Safeswap V1
  says: the liquidity token is named Safeswap V1
  for:
  - what
- id: permit-sel
  selector: '0x061e3046613a83c808baa0186c502537ce25de5f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: recover-call
  bytecode: '0x061e3046613a83c808baa0186c502537ce25de5f'
  has: 600060018286868660405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa1580156126da57
  says: permit calls the ecrecover precompile (address 1) with the digest, v, r, s and all remaining gas
  for:
  - evidence-1
  - what
- id: permit-check
  bytecode: '0x061e3046613a83c808baa0186c502537ce25de5f'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561274e57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6127c057
  says: permit goes on only if the recovered address is not zero and equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x061e3046613a83c808baa0186c502537ce25de5f'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason UniswapV2: INVALID_SIGNATURE'
  for:
  - notes
- id: permit-approve
  bytecode: '0x061e3046613a83c808baa0186c502537ce25de5f'
  has: 5b6127cb89898961315e
  says: after the check permit jumps to the internal approve routine at 0x315e with owner, spender and value
  for:
  - evidence-1
  - evidence-2
- id: approve-body
  bytecode: '0x061e3046613a83c808baa0186c502537ce25de5f'
  has: 5b60006112b933848461315e56
  says: approve jumps to the same internal approve routine with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x061e3046613a83c808baa0186c502537ce25de5f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xe2f5a761d36ed97d2df28f07d7dac92dcaee04a9'
  is: true
  says: a holder can call approve directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce-used
  call: '0x061e3046613a83c808baa0186c502537ce25de5f'
  fn: nonces(address)(uint256)
  args:
  - '0xe2f5a761d36ed97d2df28f07d7dac92dcaee04a9'
  is: 1
  says: a holder has used permit here once
  for:
  - notes
- id: erc1271-absent
  bytecode: '0x061e3046613a83c808baa0186c502537ce25de5f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: reserves
  call: '0x061e3046613a83c808baa0186c502537ce25de5f'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 11334889332059409839
  - 3162578806934
  - 1789203935
  says: the pool holds reserves of both tokens at the block
  for:
  - whose
- id: supply
  call: '0x061e3046613a83c808baa0186c502537ce25de5f'
  fn: totalSupply()(uint256)
  is: 5950295901994977
  says: liquidity tokens are outstanding, so the reserves belong to their holders
  for:
  - whose
- id: burn-sel
  selector: '0x061e3046613a83c808baa0186c502537ce25de5f'
  fn: burn(address)
  says: the pool pays out reserves to liquidity holders who return their tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-061e3046, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2 pair fork (liquidity token Safeswap V1, paired with WETH), judged from
    bytecode (candidate): permit accepts only an ECDSA signature recovered to the owner, no ERC-1271; approve stays
    direct through the same internal approve. A holder whose account takes real code loses only permit. A migration
    notice: INFORMATIONAL PQ-19 (was LOW). The 10 other copies are not covered. No corrections by the reader; refuter
    agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires signer == owner (permit-check, bad-sig); approve reaches the same routine 0x315e with CALLER (approve-body, approve-call true); no 1626ba7e"
  claims: "10579cc0ec56d5ad7aa4ff51e2c8e0d15ad3b347c78845f4572782cfe9acf28b"
related: []
---

## What happens

This Safeswap V1 pool's liquidity token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code fails the permit check and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x061e3046613a83c808baa0186c502537ce25de5f#code) recovers the signer with ecrecover and approves only if it is not zero and equals the owner named in the call.
- [approve](https://etherscan.io/address/0x061e3046613a83c808baa0186c502537ce25de5f#code) sets the caller's own allowance with no signature, through the same routine permit uses.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 pair fork whose token is named Safeswap V1 (symbol SFT-V1 in the code). permit (0xd505accf) checks the deadline (UniswapV2: EXPIRED), builds the EIP-712 digest, and calls the ecrecover precompile (address 1) with all remaining gas (GAS before STATICCALL at pc 0x26c8). It then requires the recovered address to be non-zero and equal to the owner argument (pc 0x26e7-0x2752), else reverts with UniswapV2: INVALID_SIGNATURE, and on success jumps to the internal approve routine at 0x315e with the owner, spender and value. approve (0x095ea7b3) jumps to the same routine with CALLER as owner (pc 0x12ac-0x12b8) and returns true. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so the recovered address is zero and permit reverts for that holder; approve is unaffected. At the block the pool is initialized (factory 0xb919ad41..., token0 0x560cc7de..., token1 WETH), its reserves and total supply are non-zero, and a holder that recovered here before (0xe2f5a761...) has permit nonce 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the ERC-1271 selector 0x1626ba7e is absent from the bytecode (check erc1271-absent), and permit compares the recovered address directly with the owner.
- Ruled out: a fixed gas amount to the precompile: the call passes GAS (all remaining gas), so nothing breaks at activation by itself (check recover-call).
- Ruled out: a template match describing other code: the permit and approve paths above were read from this address's own bytecode, not from the template the old row was placed by.
- Ruled out: copies: the dossier lists 11 addresses with this code; this card covers only this address, which is initialized and holds reserves.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
