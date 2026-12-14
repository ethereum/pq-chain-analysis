---
id: contract-7f695400-signed-shortcut-lost
format: 2
title: 'Look-alike WETH/USDT pool: holders with real code lose permit'
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals stop for holders who move to real code; approve stays open, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  code: bytecode
  code_url: https://etherscan.io/address/0x7f6954002ba2e582dac80659b6112293c33e2c76#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders to call approve directly once their accounts take real code, as permit stops working
  for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  fn: name()(string)
  args: []
  is: Uniswap V2
  says: the pool names itself Uniswap V2 on chain
  for:
  - what
- id: token0
  call: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  fn: token0()(address)
  args: []
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  fn: token1()(address)
  args: []
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852'
  says: the Uniswap V2 factory's WETH/USDT pair is another address, not this one
  for:
  - what
- id: permit-body
  bytecode: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  has: 42821061060f5760035473ffffffffffffffffffffffffffffffffffffffff861692838852600460205260408820908154917fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff83146105e2579282602095928b95600160809601905560405190878201927f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9845289604084015273ffffffffffffffffffffffffffffffffffffffff8b1660608401528b8784015260a083015260c082015260c081526104c860e082612281565b51902060405190868201927f19010000000000000000000000000000000000000000000000000000000000008452602283015260428201526042815261050f606282612281565b519020906040519182528482015260a435604082015260c435606082015282805260015afa
  says: permit checks the deadline, bumps the nonce, hashes the Permit message and calls ecrecover with all gas;
    it reads no pause flag
  for:
  - what
- id: recover
  bytecode: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  has: 60015afa156105d75773ffffffffffffffffffffffffffffffffffffffff8551169081151591826105cd575b50501561056f5761056c92612ad0565b80f35b
  says: permit requires the recovered address to be non-zero and equal to the owner, then sets the allowance through
    the internal approval routine
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-path
  bytecode: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  has: 6024359033612ad0
  says: approve calls the same internal approval routine with the caller as owner
  for:
  - evidence-2
  - justification
- id: no-1271
  selector: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code either
  for:
  - notes
- id: good-permit
  call: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c56cd980f966e5cc45817c4cf7e11516518b892878c97da03072d724596ecbcce65941125a85fd276221d5bafab8878993eb88dd5401b164c0265ab16f6c0f363'
  is: 0x
  says: a permit signed with an ordinary ECDSA key for nonce 0 succeeds at the block, so the signed path is open
  for:
  - what
- id: bad-sig
  call: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the owner reverts
  for:
  - evidence-1
- id: approve-call
  call: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: any holder can set an allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: the pool's token supply is 1,000
  for:
  - what
- id: zero-bal
  call: '0x7f6954002ba2e582dac80659b6112293c33e2c76'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the whole supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f695400, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the supply is 1,000 base units of an 18-decimal token (0.000000000000001 UNI-V2, the
    burned minimum liquidity), not 1,000 tokens; the card should say the only supply is the minimum liquidity burned
    to the zero address, so no one holds any (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified lookalike Uniswap V2 WETH/USDT pool: permit accepts only ECDSA, no ERC-1271; a holder
    whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live. The refuter''s
    objection was applied: the supply is 1,000 base units of an 18-decimal token (the burned minimum liquidity),
    all at the zero address.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and live (bytecode recover, no 1626ba7e/20c13b0b, good-permit succeeds, bad-sig reverts); approve-call sets the same allowance directly"
  claims: "a61f0538188c6aad8748642916cca2c8a35bea1f1558205ecc1d685c1597c004"
related: []
---

## What happens

It calls itself Uniswap V2 WETH/USDT, but the factory's pair for those tokens is another address. Its permit accepts only the holder's ECDSA signature and is live; approve does the same directly. Its whole supply, 1,000 base units (the burned minimum liquidity), sits at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x7f6954002ba2e582dac80659b6112293c33e2c76#code) recovers the signer with ECDSA, requires it to be the owner and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x7f6954002ba2e582dac80659b6112293c33e2c76#code) sets the same allowance by a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

permit (selector d505accf) requires the deadline to be at or after the block time, increments the owner's nonce, builds the EIP-712 digest with the standard Permit typehash and the stored domain separator, and calls the ecrecover precompile with all remaining gas. It requires the recovered address to be non-zero and equal to the owner, else reverts with INVALID_SIGNATURE, and then runs the same internal approval routine that approve runs for the caller. A permit signed by an ordinary key succeeds at the block; one whose signature does not recover the owner reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: neither the final nor the legacy ERC-1271 selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: a pause or switch on permit: its code reads only the domain separator and the nonce before the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
