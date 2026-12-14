---
id: contract-2da2e220-signed-shortcut-lost
format: 2
title: Pair token holders whose accounts take real code lose permit and keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  code: bytecode
  code_url: https://etherscan.io/address/0x2da2e2202833e35440f900857fbf2d4f77df9c7f#code
  copies: 2
  family: c58bf6b402a85afd286c9a8ec1d8dcde
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  is: contract
  bytes: 13628
  says: the address runs 13,628 bytes of contract code
  for:
  - notes
- id: permit-sel
  selector: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has a permit function
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  fn: approve(address,uint256)
  says: the token has a direct approve function
  for:
  - notes
- id: ecrec-all-gas
  bytecode: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  has: 6101e280820193601f1981019281900390910190855afa158015612298573d6000803e3d6000fd5b5050604051601f190151915050
  says: permit calls the ecrecover precompile forwarding all gas and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  has: 6001600160a01b038116158015906122ce5750886001600160a01b0316816001600160a01b0316145b61231f57
  says: the recovered address must be non-zero and equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: a mismatch reverts with INVALID_SIGNATURE
  for:
  - evidence-1
- id: approve-caller
  bytecode: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  has: 5b6000611071338484612d0f56
  says: approve passes the caller, the spender and the amount straight to the internal approve, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 path
  for:
  - what
- id: approve-direct
  call: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the token's total supply is 1,000 units
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0x2da2e2202833e35440f900857fbf2d4f77df9c7f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 units, the minimum liquidity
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
- who: r-2da2e220, the row's refuter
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
  claims: "5121360df05eda66051975a7c1bc17e2854a3189dd6f47961546a6301bc143ad"
related: []
---

## What happens

This pair's liquidity token sets an allowance by permit when an ECDSA signature recovers to the holder, or by a direct approve. Holders whose accounts take real code lose permit only; an EIP-7702 delegation keeps working. Its only supply is the 1,000-unit minimum, held at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2da2e2202833e35440f900857fbf2d4f77df9c7f#code) recovers the permit signature and requires it to equal the owner, else reverts INVALID_SIGNATURE.
- The [token's](https://etherscan.io/address/0x2da2e2202833e35440f900857fbf2d4f77df9c7f#code) whole supply is the 1,000-unit minimum liquidity, held at the zero address.

## Reviewer notes

### Mechanism

Unverified bytecode (13,628 bytes), a UniswapV2-style pair with extra transfer controls (sender and origin whitelists and blacklists, mode, status). Storage follows UniswapV2Pair: allowance mapping slot 2, DOMAIN_SEPARATOR slot 3, nonces slot 4, factory slot 5. permit (0xd505accf, entry 0x823, body 0x210d) requires deadline >= timestamp, increments nonces[owner], builds the EIP-712 digest (0x1901, PERMIT_TYPEHASH 0x6e71edae...), STATICCALLs precompile 0x01 with GAS (pc 0x2286-0x2287), requires recovered != 0 and recovered == owner (pc 0x22a6-0x22d2), else reverts 'UniswapV2: INVALID_SIGNATURE', then calls the internal _approve (0x2d0f: allowance[owner][spender] = value, emits Approval). approve (0x095ea7b3, 0x1064) calls the same _approve with CALLER and no other guard. This is the only recovery in the code (scan: one ecrecover site). No ERC-1271 selector. Admin setters (setSenderBlacklist, setOriginBlacklist, setSenderWhitelist, setOriginWhitelist) require the caller to be factory.feeToSetter(); setMode and 0xa1b7c8ca require the caller stored at slot 0x15; initialize requires the factory. None touches allowances or signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code holds no 0x1626ba7e selector and permit only compares the recovered address with owner (pc 0x22a6-0x22d2).
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x2286), so the change in price breaks nothing by itself.
- Ruled out: a gate on approve that permit lacks, or the reverse: approve goes straight to _approve with the caller; the whitelist and blacklist setters are the factory's feeToSetter's or the slot-0x15 address's own paths and do not touch allowances.
- Ruled out: a live liquidity holder: totalSupply is 1,000 and the zero address holds all of it, so no account holds liquidity at the block; the pair is dormant (who may add liquidity again through mint was not read).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
