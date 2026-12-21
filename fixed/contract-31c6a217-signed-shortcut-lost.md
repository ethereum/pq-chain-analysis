---
id: contract-31c6a217-signed-shortcut-lost
format: 2
title: LP holders of this pair whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  code: bytecode
  code_url: https://etherscan.io/address/0x31c6a21792cf279adf0c1543308b66e46a855423#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call, not by a signed
  permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - action
  - evidence-2
  - what
- id: typehash
  bytecode: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit signs the standard EIP-2612 permit typehash
  for:
  - what
- id: ecrecover-all-gas
  bytecode: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  has: 5afa1580156116d6573d6000803e3d6000fd5b505060405160
  says: the ecrecover STATICCALL forwards all remaining gas and its failure reverts
  for:
  - justification
  - what
- id: owner-eq
  bytecode: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  has: 6001600160a01b0381161580159061170c5750886001600160a01b0316816001600160a01b031614
  says: the recovered address must be non-zero and equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig-text
  bytecode: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  has: 4d657461737761703a20494e56414c49445f5349474e4154555245
  says: 'the mismatch reverts with Metaswap: INVALID_SIGNATURE'
  for:
  - evidence-1
  - what
- id: no-1271-final
  bytecode: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - what
- id: approve-direct
  call: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: any account can call approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: t0
  call: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  fn: token0()(address)
  args: []
  is: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  says: token0 is the pair's other token
  for:
  - what
- id: t1
  call: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 of the pair is WETH
  for:
  - what
- id: supply
  call: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: the LP supply at the block
  for:
  - evidence-3
  - what
- id: burned
  call: '0x31c6a21792cf279adf0c1543308b66e46a855423'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the 1,000-unit minimum liquidity sits at the zero address, which is the whole supply
  for:
  - evidence-3
  - what
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31c6a21792cf279adf0c1543308b66e46a855423'
  is: '1'
  says: the pair holds 1 wei of WETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31c6a217, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); paths only a fixed address can use are in the reviewer
    notes, not on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with
    checks. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the 1,000-unit minimum supply at the zero address"
  claims: "8c94b680c8e17f41354aaa9fd54ed65f6e0f8f85a50b1001199d1b89991cfaab"
related: []
---

## What happens

This unverified Uniswap V2-style WETH pair lets LP holders approve by signed permit or by direct approve. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. Its only LP supply is the 1,000-unit minimum at the zero address.

## Evidence

- The [bytecode](https://etherscan.io/address/0x31c6a21792cf279adf0c1543308b66e46a855423#code) has permit, which requires the recovered signer to equal the owner, else Metaswap: INVALID_SIGNATURE.
- [The pair](https://etherscan.io/address/0x31c6a21792cf279adf0c1543308b66e46a855423) has approve, which any account calls directly with no signature.
- [The pair's](https://etherscan.io/address/0x31c6a21792cf279adf0c1543308b66e46a855423#readContract) LP supply is the 1,000-unit minimum, held by the zero address.

## Reviewer notes

### Mechanism

Unverified bytecode (8,810 bytes), a Uniswap V2 pair fork with revert texts prefixed 'Metaswap' and the constant 'Metaswap LPs'. permit (0xd505accf) checks the deadline (pc 0x1572, 'Metaswap: EXPIRED'), increments nonces[owner] (slot 4), builds the EIP-712 digest with the standard permit typehash 0x6e71edae... and the 0x1901 prefix, then STATICCALLs the ecrecover precompile forwarding all remaining gas (GAS STATICCALL at pc 0x16c4-0x16c5; the scanner counts one recovery call). It requires the recovered address to be non-zero and equal to the owner argument (pc 0x16e4-0x170b), else reverts 'Metaswap: INVALID_SIGNATURE', then jumps to the internal approve (0x1d02). approve (0x095ea7b3) sets the caller's allowance with no signature. Neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code, so a holder with real code is never asked. Under EIP-8151 an owner whose account has real code recovers nothing and permit reverts; an EIP-7702 delegation still recovers. permit has no pause or admin guard; only deadline and nonce. The dossier records no call in the 90 days before the block and no recovery on record (not backed by a check, so not on the card). token1 is WETH, token0 0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7; the pair holds 1 wei of WETH (the other token's balance was not read). totalSupply is 1,000 and balanceOf(0x0) is 1,000: the pair is dormant, with only the minimum liquidity; mint can reopen it for anyone who adds liquidity.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x16c4), so the change in price breaks nothing by itself.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and after the recovery permit only compares with owner (pc 0x16e4-0x170b).
- Ruled out: initialize(address,address) (0x485cc955) is a factory-only path (as in the Uniswap V2 pair template); not on the card.
- Ruled out: Uniswap's own pair: the revert texts say Metaswap and the factory was not checked against Uniswap's getPair; the card says only Uniswap V2-style.
- Ruled out: value-whose: whose is left null; no LP holder exists at the block (supply equals the zero address's 1,000-unit minimum).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
