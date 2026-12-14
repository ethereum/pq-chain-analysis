---
id: contract-85d8fedc-signed-shortcut-lost
format: 2
title: 'GameSwift-WETH pool: holders moving to real code lose signed approvals'
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder who moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  code: bytecode
  code_url: https://etherscan.io/address/0x85d8fedc47e4c1423a0b06a2eb870ef038355c77#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct call, not a permit signature, once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  fn: name()(string)
  is: Uniswap V2
  says: the pool token is named like a Uniswap V2 pool token
  for:
  - what
- id: token0
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  fn: token0()(address)
  is: '0x580e933d90091b9ce380740e3a4a39c67eb85b4c'
  says: token0 is the GameSwift token
  for:
  - what
- id: token1
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: gsname
  call: '0x580e933d90091b9ce380740e3a4a39c67eb85b4c'
  fn: name()(string)
  is: GameSwift
  says: token0 is named GameSwift
  for:
  - notes
- id: ecrec
  bytecode: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  has: 0390910190855afa
  says: the call to the ecrecover precompile is a STATICCALL passing all remaining gas
  for:
  - evidence-1
- id: permit-ok
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bc71ea0f56e5e89ffb7172160389e2a52b8351a741a435c74151514f1ec8339f74b6738966ef268552d5ddbab1b0339b418b693820cc9a34a685b8db415ee2765'
  is: 0x
  says: a permit signed with ECDSA by the owner it names, an account with an EIP-7702 delegation, passes at the
    block
  for:
  - evidence-1
  - justification
  - what
- id: delegated
  code: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: delegation
  says: the test owner's account holds an EIP-7702 delegation
  for:
  - notes
- id: permit-other
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  data: '0xd505accf0000000000000000000000003333333333333333333333333333333333333333000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bc71ea0f56e5e89ffb7172160389e2a52b8351a741a435c74151514f1ec8339f74b6738966ef268552d5ddbab1b0339b418b693820cc9a34a685b8db415ee2765'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature naming another owner reverts: the recovered address must equal the owner'
  for:
  - evidence-1
  - what
- id: no-1271
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  data: '0xd505accf0000000000000000000000003333333333333333333333333333333333333333000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bc71ea0f56e5e89ffb7172160389e2a52b8351a741a435c74151514f1ec8339f74b6738966ef268552d5ddbab1b0339b418b693820cc9a34a685b8db415ee2765'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'an owner whose code returns the ERC-1271 magic value for any input is still refused: permit never asks
    ERC-1271'
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-sel
  selector: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: approve
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder approves a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token's supply is 1,000
  for:
  - evidence-3
  - what
- id: zero-holds
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole supply
  for:
  - evidence-3
  - what
- id: self-lp
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  is: 0
  says: the pool holds none of its own token
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  is: 3
  says: the pool holds 3 wei of WETH
  for:
  - notes
- id: gswift
  call: '0x580e933d90091b9ce380740e3a4a39c67eb85b4c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  is: 357978
  says: the pool holds 357,978 base units of GameSwift
  for:
  - notes
- id: reserves
  call: '0x85d8fedc47e4c1423a0b06a2eb870ef038355c77'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 357978
  - 3
  - 1745304731
  says: the reserves equal the balances it holds
  for:
  - notes
- id: factory
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0x580e933d90091b9ce380740e3a4a39c67eb85b4c'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x0000000000000000000000000000000000000000'
  says: the Uniswap V2 factory lists no pool for these two tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85d8fedc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified imitation Uniswap V2 GameSwift/WETH pool: permit accepts only ECDSA, no ERC-1271; a holder
    whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live (the whitelist
    flag does not gate permit). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, permit-other, no-1271 and approve show an ECDSA-only permit beside a direct approve; supply and zero-holds back the stated live-but-idle path"
  claims: "7ff1e725c93b483c45a23619db11a027b3092c3e537a11b0e0eb48b119f76fc3"
related: []
---

## What happens

This GameSwift-WETH pool copies Uniswap V2; its pool token takes approvals signed with ECDSA and never asks ERC-1271. A holder whose account takes real code loses that signature and can still approve directly. The path is live but idle: the whole supply of 1,000 sits at the zero address.

## Evidence

- [The code](https://etherscan.io/address/0x85d8fedc47e4c1423a0b06a2eb870ef038355c77#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the owner named in the call.
- [A permit](https://etherscan.io/address/0x85d8fedc47e4c1423a0b06a2eb870ef038355c77#code) whose owner has real code that answers ERC-1271 still reverts; the same owner's approve call succeeds.
- [The pool token](https://etherscan.io/token/0x85d8fedc47e4c1423a0b06a2eb870ef038355c77) has a supply of 1,000, all held by the zero address.

## Reviewer notes

### Mechanism

permit(owner, spender, value, deadline, v, r, s) checks the deadline, builds the EIP-712 digest with the owner's nonce, and calls the ecrecover precompile with all remaining gas. It reverts with INVALID_SIGNATURE unless the recovered address equals owner; then it sets the allowance. A permit signed by a test key, whose account holds an EIP-7702 delegation, passes at the block; the same signature naming another owner reverts. With the owner replaced by code that returns the ERC-1271 magic value for any input, the permit still reverts, so no ERC-1271 path exists. approve() sets the same allowance for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature selector is absent, and a permit for an owner whose code answers ERC-1271 reverts with INVALID_SIGNATURE.
- Ruled out: a fixed gas amount: the precompile call passes all remaining gas (GAS then STATICCALL).
- Ruled out: a Uniswap V2 factory pool: the factory's getPair for these two tokens returns the zero address, so this pool is not listed there.
- Ruled out: holdings: it holds 3 wei of WETH, 357,978 base units of GameSwift and none of its own pool token; these are its reserves, and no account but the zero address holds a pool token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
