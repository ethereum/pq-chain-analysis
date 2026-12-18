---
id: contract-237ca0c3-signed-shortcut-lost
format: 2
title: SYN/WETH pool's LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a direct approve call stays open and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  code: bytecode
  code_url: https://etherscan.io/address/0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a#code
  copies: 2
  family: 0f02a81b05c2591b570322af5168348e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 357
impact: liveness
action: Approve spenders by a direct approve call, not permit, once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: typehash
  bytecode: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  has: 60015afa156103ac5784516001600160a01b0316801515
  says: permit calls the ecrecover precompile (address 1) with all remaining gas and checks the result is non-zero
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'permit reverts with UniswapV2: INVALID_SIGNATURE when the recovered address is not the owner'
  for:
  - evidence-1
  - what
- id: permitsel
  selector: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pool has permit
  for:
  - what
- id: approvesel
  selector: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  fn: approve(address,uint256)
  says: the pool has a direct approve
  for:
  - action
  - justification
  - what
- id: approvecall
  call: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  is: 'true'
  says: any account can call approve directly, without a signature
  for:
  - action
  - justification
  - what
- id: token0
  call: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  fn: token0()(address)
  is: '0x0f2D719407FdBeFF09D87557AbB7232601FD9F29'
  says: token0 is the SYN token
  for:
  - what
- id: syn
  call: '0x0f2d719407fdbeff09d87557abb7232601fd9f29'
  fn: symbol()(string)
  is: SYN
  says: token0's symbol is SYN
  for:
  - what
- id: token1
  call: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
- id: supply
  call: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP supply is 1,000 units
  for:
  - evidence-2
  - what
- id: zerobal
  call: '0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the whole LP supply (the locked minimum liquidity)
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-237ca0c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Uniswap V2-style SYN/WETH pair: its LP-token permit compares ecrecover (all gas) with
    the owner and has no ERC-1271 fallback, so a holder whose account takes real code loses permit but can still
    approve. Today only the locked minimum (1,000 units at the zero address) exists. INFORMATIONAL PQ-19, candidate
    from bytecode. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at the block: permit uses the Permit typehash, ecrecover and the INVALID_SIGNATURE revert; direct approve works; token0 SYN, token1 WETH; supply 1,000 all at 0x0"
  claims: "df06ff676433b5629e7fcc568f3cdb19533b24fcb307358fbb02e1b838fff33a"
related: []
---

## What happens

This SYN/WETH pool's LP token lets a holder approve a spender by an ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. Its whole LP supply is the minimum locked at the zero address.

## Evidence

- The pool's [bytecode](https://etherscan.io/address/0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a#code) recovers the permit signer with ecrecover and reverts with UniswapV2: INVALID_SIGNATURE on a mismatch.
- Its [LP supply](https://etherscan.io/token/0x237ca0c31e9c5382ad0a09f2ec62158c04210b8a) is 1,000 units, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair bytecode (name Uniswap V2, symbol UNI-V2, token0 SYN, token1 WETH, factory 0x425a0f1b0bb5330af02deeb2737d51455edb9425). permit (0xd505accf) increments nonces[owner], hashes the EIP-2612 Permit typehash 0x6e71edae... under the EIP-712 domain, calls the ecrecover precompile with STATICCALL forwarding all gas (PUSH1 1, GAS, STATICCALL), requires the result to be non-zero and equal to owner, else reverts UniswapV2: INVALID_SIGNATURE, then calls the internal approve. approve (0x095ea7b3) sets the caller's allowance directly. At the block totalSupply is 1,000 and balanceOf(0x0) is 1,000: only the locked minimum liquidity exists, so no holder has LP to approve today; mint is public, so anyone adding liquidity becomes a holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for owners with code: the bytecode's selectors are the standard Uniswap V2 pair set; permit reverts unless ecrecover returns owner.
- Ruled out: A fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS, so EIP-8151's higher price does not break it with nobody migrating.
- Ruled out: A locked asset: approve by direct call stays open for the same act; the dossier lists no replays for this code family.
- Ruled out: The one other address running this code (the dossier does not name it) is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
