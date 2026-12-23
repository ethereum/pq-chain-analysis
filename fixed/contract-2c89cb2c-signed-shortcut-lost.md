---
id: contract-2c89cb2c-signed-shortcut-lost
format: 2
title: Pair token's permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: a holder with real code still calls approve, and only the 1,000-unit minimum exists.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744#code
  copies: 2
  family: d060675df3d5b92bea77759a8c1be5b9
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-fn
  selector: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-typehash
  bytecode: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 permit typehash
  for:
  - evidence-1
- id: recover-match
  bytecode: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  has: 5afa15801561265f573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906126955750886001600160a01b0316816001600160a01b0316145b6126e657
  says: permit calls the precompile with all gas (GAS STATICCALL) and continues only when the recovered address
    is non-zero and equals owner
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: otherwise permit reverts with INVALID_SIGNATURE
  for:
  - evidence-1
- id: permit-sets
  bytecode: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  has: 5b6126f189898961324e56
  says: after the match permit calls the internal approve routine at 0x324e
  for:
  - evidence-2
  - what
- id: approve-body
  bytecode: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  has: 5b600061141a33848461324e565b506001
  says: approve calls the same internal approve routine with CALLER as owner, with no other check
  for:
  - evidence-2
  - justification
  - what
- id: set-allowance
  bytecode: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  has: 5b6001600160a01b03808416600081815260026020908152604080832094871680845294825291829020859055
  says: the routine at 0x324e writes allowance[owner][spender] in the mapping at slot 2
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  fn: totalSupply()(uint256)
  is: 1000
  says: the liquidity token's total supply is 1,000 units
  for:
  - evidence-3
  - justification
  - what
- id: zero
  call: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: 'all 1,000 units sit at the zero address, the minimum locked at the first mint: no holder exists'
  for:
  - evidence-3
  - justification
  - what
- id: reserves
  call: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 15019429
  - 1
  - 1749981251
  says: reserves are 15,019,429 wei of token0 and 1 unit of token1, last updated 2025-06-15
  for:
  - notes
- id: token0
  call: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - notes
- id: factory
  call: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: factory() (slot 5) returns 0x5c69...aa6f, the address of Uniswap V2's factory; the code is not Uniswap's
    pair and no getPair read names it
  fn: factory()(address)
  for:
  - notes
- id: admin
  storage: '0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744'
  slot: '0x7'
  is: '0x000000000000000000000000e18bbaf09806e7a3356dcbebc61f5ece6afc50ac'
  says: slot 7, the address the owner-only setters and sweepToken check, is 0xe18bbaf09806e7a3356dcbebc61f5ece6afc50ac
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2c89cb2c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; totalSupply and balanceOf(0x0) show only the minimum"
  claims: "ff7a9008aab4c2e2fcb0dcef5a6e75b4757707ca4b6d9879bcef17f2f9585f8f"
related: []
---

## What happens

This trading pair's liquidity token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its only liquidity is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744#code) calls ecrecover with all gas and reverts unless it returns the owner; no ERC-1271 selector is in the code.
- [approve](https://etherscan.io/address/0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744#code) sets the caller's own allowance through the same routine permit ends in.
- [totalSupply](https://etherscan.io/address/0x2c89cb2c8a9c2b4bc1c70308511fe5b76871d744#readContract) is 1,000 units, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (selector 0xd505accf, body at 0x24d4) reverts when the deadline has passed, bumps nonces[owner] (mapping at slot 4), builds the EIP-712 digest with the stored DOMAIN_SEPARATOR (slot 3) and the standard permit typehash, calls the ecrecover precompile with all remaining gas (STATICCALL at 0x264e), and reverts with 'UniswapV2: INVALID_SIGNATURE' unless the result is non-zero and equal to owner (0x266d-0x2699). It then calls the internal approve at 0x324e, which writes allowance[owner][spender] (mapping at slot 2) and emits Approval. approve (0x095ea7b3, 0x140d) calls the same internal approve with CALLER as owner, with no gate. There is no ERC-1271 path. At the block totalSupply is 1,000 and balanceOf(0x0) is 1,000: only the minimum exists, so no holder can use permit or approve today. Reserves are 15,019,429 wei of WETH (token0) and 1 unit of token1, last synced 2025-06-15.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with real code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL at 0x264e passes GAS, all remaining gas.
- Ruled out: a second recovery: the only call to the precompile is in permit; the other STATICCALLs are token balanceOf reads (scan n_ec = 1).
- Ruled out: a gate on approve: approve (0x140d) goes straight to the internal approve with CALLER; the sender and origin lists and the mode switch gate swap, not approve or permit.
- Ruled out: operator-only paths, not on the card: setImpl, setMode, setTarget and the list setters require CALLER == slot 7; sweepToken requires tx.origin == slot 7 and pays slot 7; initialize requires CALLER == slot 6 (realFactory). swap can DELEGATECALL (0x0d62) to the address in slot 0x19 when slot 0x17 (mode) is 4, which gives whoever sets that address full control of the pair's storage. None of these is open to anyone; slot 7 holds 0xe18bbaf09806e7a3356dcbebc61f5ece6afc50ac.
- Ruled out: the pair is not called Uniswap's: its revert strings say 'UniswapV2' and factory() returns Uniswap V2's factory address, but that is a stored value (slot 5), no Uniswap factory getPair read names it, and the code adds whitelists, blacklists, a mode switch and a delegatecall that Uniswap's pair does not have.
- Ruled out: holders: totalSupply equals balanceOf(0x0) (1,000 units), so nobody holds liquidity tokens and whose stays null; a new mint would create holders, who would then face the same permit loss.
- Ruled out: the copy 0xcfb88703f37c74ed9e31eeaf4d1e773214b88a22 (family lead) is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
