---
id: contract-19ed0392-signed-shortcut-lost
format: 2
title: LP holders whose accounts take real code lose this pair's permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  code: bytecode
  code_url: https://etherscan.io/address/0x19ed039252f4c0842061f2cde6f7bd84c1068a0b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP token holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  bytecode: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  has: 5b6000610edf338484612a25565b5060015b
  says: approve calls the internal approve routine at 0x2a25 with the caller as owner and returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-approve
  bytecode: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  has: 5b61224e898989612a2556
  says: after the signature check, permit calls the same internal approve routine at 0x2a25
  for:
  - evidence-2
  - justification
  - what
- id: recover-eq
  bytecode: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  has: 73ffffffffffffffffffffffffffffffffffffffff8116158015906121d857508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: permit requires the recovered address to be nonzero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: ecrec-gas
  bytecode: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  has: 0190855afa158015
  says: the recovery is a static call that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: name-const
  bytecode: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  has: 556e69737761702056320000
  says: the code holds the token name constant 'Uniswap V2'
  for:
  - what
- id: no-1271
  selector: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an owner through the legacy ERC-1271
  for:
  - what
- id: token0
  call: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair's first token is WETH
  for:
  - what
- id: token1
  call: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pair's second token is USDT
  for:
  - what
- id: supply
  call: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: totalSupply()(uint256)
  is: '129023111'
  says: liquidity tokens exist beyond the 1,000 locked at the zero address
  for:
  - what
- id: domain
  call: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xc4c073add098f67acb17c462c2a029e385cc151a9b52c31180b43b5edcbc58d5'
  says: the stored permit domain is mainnet's for this address, so a valid permit succeeds
  for:
  - what
- id: zero-lp
  call: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds only the 1,000 minimum-liquidity tokens, so other holders hold the rest
  for:
  - what
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  is: '17725542186784'
  says: the pair holds 0.0000177 WETH
  for:
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  is: '1004'
  says: the pair holds 0.001004 USDT
  for:
  - what
- id: not-uni-pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap's V2 factory lists another address as its WETH/USDT pair, so this pair is not Uniswap's
  for:
  - notes
- id: factory-claim
  call: '0x19ed039252f4c0842061f2cde6f7bd84c1068a0b'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the pair reports Uniswap's V2 factory as its factory
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-19ed0392, the row's refuter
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
    open; nothing is locked and holders act by approve. Unverified pair code read from bytecode, so the card stays
    a candidate; the deployer-only paths in this code are in the reviewer notes, not on the card. Supply above the
    minimum at the block; not called Uniswap''s, since getPair lists another pair. Refuter agreed.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires a nonzero ecrecover result equal to owner, approve direct, no 1271 selector; supply above the minimum read at the block"
  claims: "6219cbcfd9a55aa7b91945f24cedc69bba204261ff2c63181d2602a5a934c5b9"
related: []
---

## What happens

This WETH/USDT pair runs modified Uniswap V2 code; a liquidity-token holder approves spenders by signed permit or by calling approve. Permit takes only the owner's ECDSA signature: a holder whose account takes real code loses it and keeps approve. It holds 0.0000177 WETH and 0.001004 USDT.

## Evidence

- [permit](https://etherscan.io/address/0x19ed039252f4c0842061f2cde6f7bd84c1068a0b#code) recovers the signer with ecrecover and reverts with INVALID_SIGNATURE unless it is nonzero and equals the owner.
- [approve](https://etherscan.io/address/0x19ed039252f4c0842061f2cde6f7bd84c1068a0b#code) sets the caller's allowance directly, through the same internal routine that permit calls after its check.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf, entry 0x061d) checks the deadline against block.timestamp (0x1f8d, revert 'UniswapV2: EXPIRED'), increments nonces[owner], builds the EIP-712 digest with the stored DOMAIN_SEPARATOR and the standard Permit typehash (0x6e71edae...), and calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x214b). At 0x2189-0x21d7 it requires the recovered address to be nonzero and equal to the owner argument, else reverts 'UniswapV2: INVALID_SIGNATURE'; it then jumps to the internal approve at 0x2a25 (0x2243). approve (0x095ea7b3, body 0x0ed2) calls the same internal 0x2a25 with CALLER as owner. 0x2a25 writes allowance[owner][spender] (mapping slot 2) and emits Approval. No ERC-1271 call exists in the code. The pair is a modified Uniswap V2 pair: name constant 'Uniswap V2', symbol 'UNI-V2', extra functions setFee(uint256) (0x69fe0e2d, gated to the address in slot 8, revert 'FACTORY') and 0xb67eba61 (gated to the address in slot 6, sets slot 5 to block.number - 1, which the token-transfer branches at 0x0924 and 0x098e compare with block.number); neither reaches permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature(bytes32,bytes) (0x1626ba7e) nor the legacy isValidSignature(bytes,bytes) (0x20c13b0b) appears in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS STATICCALL at 0x214b), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a proxy or upgrade path: the scan found no delegate-call in the code and the tool read the address as not upgradeable.
- Ruled out: a signature checked later by another party: permit uses the signature in the same call that sets the allowance.
- Ruled out: the extra owner-gated functions (setFee, 0xb67eba61): their code paths do not reach permit or approve.
- Ruled out: that this is Uniswap's own WETH/USDT pair: its factory() returns Uniswap's V2 factory, but that factory's getPair(WETH, USDT) returns 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, so the card does not call it Uniswap's.
- Ruled out: a pair whose liquidity tokens all sit at the zero address: the supply is 129,023,111 and the zero address holds 1,000, so other holders hold the rest; who they are needs logs, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
