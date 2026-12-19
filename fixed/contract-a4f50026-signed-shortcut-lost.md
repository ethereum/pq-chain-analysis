---
id: contract-a4f50026-signed-shortcut-lost
format: 2
title: WETH/USDT pool's signed LP-token permit stops for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  code: bytecode
  code_url: https://etherscan.io/address/0xa4f500267994f063efba4d8c170ae5ba770eb40d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'LP holders: approve spenders directly, not by signed permit, once your account takes real code.'
evidence_level: bytecode
checks:
- id: permit-body
  bytecode: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  has: 4282106105ec5760035473ffffffffffffffffffffffffffffffffffffffff861692838852600460205260408820908154917fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff83146105bf579282602095928b95600160809601905560405190878201927f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit checks the deadline, reads the domain separator and the holder's nonce, bumps it and hashes the permit
    type
  for:
  - evidence-1
  - justification
  - what
- id: permit-recover
  bytecode: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  has: 82805260015afa156105b45773ffffffffffffffffffffffffffffffffffffffff8551169081151591826105aa575b50501561054c5761054992612857565b
  says: permit calls the ecrecover precompile with all remaining gas and requires a non-zero signer before approving
  for:
  - notes
- id: permit-sig
  call: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a permit whose ECDSA signer is not the holder named in it is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-expired
  call: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '1'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2: EXPIRED'
  says: permit refuses a passed deadline
  for:
  - what
- id: no-1271
  bytecode: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  call: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token0
  call: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  fn: token1()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT
  for:
  - what
- id: supply
  call: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: 1,000 LP units exist
  for:
  - what
- id: zero-holds
  call: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 LP units
  for:
  - what
- id: mint-open
  call: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'UniswapV2: INSUFFICIENT_LIQUIDITY_MINTED'
  says: mint from an arbitrary caller fails only for lack of added liquidity
  for:
  - what
- id: not-uniswap
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap's factory names another address as its WETH/USDT pair
  for:
  - notes
- id: name
  call: '0xa4f500267994f063efba4d8c170ae5ba770eb40d'
  fn: name()(string)
  args: []
  is: Uniswap V2
  says: the token calls itself Uniswap V2
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4f50026, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path anyone can reopen through mint, direct approve remains;
    PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-body, permit-recover and permit-sig show an ECDSA-only permit with no 1271; approve works directly; supply and zero-holds back the dormant state the card states"
  claims: "027501012478b56bb3e2e3a8b9f04b3a2e4bf1319ed975abf935c87ed33028df"
related: []
---

## What happens

This WETH/USDT pool's LP token takes a permit checked only by deadline, nonce and ECDSA signer; nothing pauses it; approve acts directly. Only the zero address holds LP tokens, so permit is dormant until liquidity is added. A holder whose account takes real code loses it; EIP-7702 delegation works.

## Evidence

- [permit](https://etherscan.io/address/0xa4f500267994f063efba4d8c170ae5ba770eb40d#code) in this unverified code recovers the signer with ECDSA and reverts unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0xa4f500267994f063efba4d8c170ae5ba770eb40d#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from its bytecode. permit (selector 0xd505accf, code from offset 0x37c) checks the deadline against the block time, reads DOMAIN_SEPARATOR (slot 3) and the holder's nonce (mapping at slot 4) and increments it, builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas, and requires a non-zero result equal to the holder before setting the allowance. It reads no other storage: no pause flag, no role. The code holds no ERC-1271 selector. approve sets the caller's allowance directly. totalSupply is 1,000 LP units and the zero address holds all of them, so no holder has LP tokens to permit today; mint reverts only for lack of liquidity when called from an arbitrary address, so whoever adds liquidity gets LP tokens that permit then covers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the runtime code contains no 0x1626ba7e selector and permit compares the recovered address with the holder only.
- Ruled out: breaks-by-itself: the precompile call forwards all remaining gas (PUSH1 1, GAS, STATICCALL); the dossier lists no replay of this code.
- Ruled out: direct-path: approve from an arbitrary address returns true at the block with no signature.
- Ruled out: path-closed: permit has no flag or phase; it is dormant only because no account but the zero address holds LP tokens, and mint has no caller restriction.
- Ruled out: project: name() returns 'Uniswap V2', but the Uniswap V2 factory's getPair for WETH/USDT returns another address, so no team is named.
- Ruled out: unused-implementation / proxy: the address keeps its own token0, token1 and reserves; the tool reads no proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
