---
id: contract-d5e99acf-signed-shortcut-lost
format: 2
title: Nyanswap LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals stop, for holders who move to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  project: nyanswap
  code: bytecode
  code_url: https://etherscan.io/address/0xd5e99acfbc78bd362b11f7dd098db110f4370e4b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 30
  whose: users
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Approve LP tokens with a direct approve call after moving an account to real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: lp-name
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: name()(string)
  is: Nyanswap LP Token
  says: the token names itself Nyanswap LP Token on chain
  for:
  - project
  - what
- id: token0
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: permit-sel
  selector: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: ecdsa-path
  bytecode: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  has: 855afa158015611802573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906118385750886001600160a01b0316816001600160a01b0316145b611889
  says: permit calls the recovery precompile with all gas, and needs a nonzero recovered address equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the failed comparison reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: permit-ok
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000002ab3d7501fff63b89c53a7fb2d1b2fb56bd013900000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cdb6589aba1adb0a3fe988557c8af5f01287182afe01b5dbb32dae3aea7f25f0938ab3f65cba8214c7530dd9bc57c84f401ac9cc0bd56a919a3c9561abf4b96d2'
  is: 0x
  says: 'a permit signed with ECDSA by a public test key for its own address succeeds at the block: only a deadline
    and the nonce guard the path'
  for:
  - action
  - what
- id: test-key-delegated
  code: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: that test key's account holds an EIP-7702 delegation, and its permit still recovers
  for:
  - action
  - what
- id: permit-wrong-owner
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  data: '0xd505accf0000000000000000000000002ab3d7501fff63b89c53a7fb2d1b2fb56bd013900000000000000000000000002ab3d7501fff63b89c53a7fb2d1b2fb56bd013900000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cdb6589aba1adb0a3fe988557c8af5f01287182afe01b5dbb32dae3aea7f25f0938ab3f65cba8214c7530dd9bc57c84f401ac9cc0bd56a919a3c9561abf4b96d2'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature with another owner named reverts, so the recovered address must equal the owner
  for:
  - evidence-1
- id: approve-direct
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2ab3d7501fff63b89c53a7fb2d1b2fb56bd01390'
  - 1
  from: '0xf0b6638527062e757bdde2880e5698d70399e919'
  is: true
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-owner
  selector: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: owner()
  absent: true
  says: the pool has no owner function
  for:
  - whose
- id: no-upgrade
  selector: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: upgradeTo(address)
  absent: true
  says: the pool has no upgrade function
  for:
  - notes
- id: supply
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: totalSupply()(uint256)
  is: 348789010989
  says: 348,789,010,989 LP units exist
  for:
  - whose
- id: holder-1
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf0b6638527062e757bdde2880e5698d70399e919'
  is: 346789010989
  says: one account holds 346,789,010,989 LP units
  for:
  - evidence-2
  - whose
- id: holder-2
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ab3d7501fff63b89c53a7fb2d1b2fb56bd01390'
  is: 1999999000
  says: a second account holds 1,999,999,000 LP units
  for:
  - whose
- id: holder-0
  call: '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the 1,000 locked minimum liquidity; the three balances add up to the supply
  for:
  - whose
- id: holder-1-code
  code: '0xf0b6638527062e757bdde2880e5698d70399e919'
  is: empty
  says: the largest holder's account has no code
  for:
  - whose
- id: holder-2-code
  code: '0x2ab3d7501fff63b89c53a7fb2d1b2fb56bd01390'
  is: empty
  says: the second holder's account has no code
  for:
  - whose
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd5e99acfbc78bd362b11f7dd098db110f4370e4b'
  is: 8342930759783134
  says: the pool holds 0.00834 WETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5e99acf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nyanswap LP token: permit ecrecover only, approve stays; PQ-19 INFORMATIONAL, candidate on bytecode.
    Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Nyanswap LP token: permit ecrecover only, approve stays; PQ-19 INFORMATIONAL, candidate on bytecode. Refuter agreed."
  claims: "ac06b19571990c9b85053d0f889b5ff6782336cefdd7c82357e75e6a8402d976"
related: []
---

## What happens

This Nyanswap WETH/USDT pool lets an LP holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xd5e99acfbc78bd362b11f7dd098db110f4370e4b#code) recovers the signer with ecrecover and reverts unless it equals the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0xd5e99acfbc78bd362b11f7dd098db110f4370e4b#code) sets an allowance by a direct call: a read-only call from the largest LP holder returns true.

## Reviewer notes

### Mechanism

The code is unverified (no Sourcify or Blockscout match); it is a Uniswap V2 pair (selectors and revert strings) for WETH/USDT. permit (0xd505accf) requires deadline >= block.timestamp (UniswapV2: EXPIRED), increments nonces[owner], builds the EIP-712 digest with the stored DOMAIN_SEPARATOR and PERMIT_TYPEHASH, staticcalls the recovery precompile with all remaining gas, and requires the recovered address to be nonzero and equal to the owner argument, else UniswapV2: INVALID_SIGNATURE; then it sets the allowance. No pause, owner or upgrade guards the path, so it is live: a test permit by a public key succeeds at the block. Under EIP-8151 the precompile returns nothing for an owner with real code, so permit reverts for that owner; approve from the owner's own address does the same act. No gas amount is fixed (GAS before STATICCALL), so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, so no signature checker library is used; ECDSA is the only scheme.
- Ruled out: a fixed gas amount: the recovery call passes GAS, all remaining gas.
- Ruled out: a proxy or upgrade: no upgrade or owner function in the code; the dossier lists no proxy pointing here and no copies.
- Ruled out: a closed path: only a deadline and the per-owner nonce guard permit, and a test permit succeeds at the block.
- Ruled out: a signature another party already relies on: permit uses the signature in the same call, so it is not checked later on chain.

### Questions

- Is the account 0xf0b6638527062e757bdde2880e5698d70399e919, which holds about 99.4% of the LP tokens, the Nyanswap team's own? If so, whose is operator rather than users.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
