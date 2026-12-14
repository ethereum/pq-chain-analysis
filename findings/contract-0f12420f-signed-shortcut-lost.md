---
id: contract-0f12420f-signed-shortcut-lost
format: 2
title: LP holders of this DAI/WUKONG pair whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  code: bytecode
  code_url: https://etherscan.io/address/0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317#code
  copies: 4
  family: 54828e535e012181313c7e2c925bb501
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
- id: name
  call: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  fn: name()(string)
  args: []
  is: Wukong LPs
  says: name() returns Wukong LPs
  for:
  - what
- id: t0
  call: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  fn: token0()(address)
  args: []
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: token0 is DAI
  for:
  - what
- id: t1
  call: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  fn: token1()(address)
  args: []
  is: '0x7c1aa5e99b86d0f1615e964bd07ce66d77570493'
  says: token1 is 0x7c1aa5e99b86d0f1615e964bd07ce66d77570493
  for:
  - what
- id: t1sym
  call: '0x7c1aa5e99b86d0f1615e964bd07ce66d77570493'
  fn: symbol()(string)
  args: []
  is: WUKONG
  says: token1's symbol is WUKONG
  for:
  - what
- id: supply
  call: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  fn: totalSupply()(uint256)
  args: []
  is: '1000'
  says: the LP supply is 1,000
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds 1,000 LP tokens
  for:
  - evidence-2
  - what
- id: permit-sel
  selector: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  has: 1626ba7e
  absent: true
  says: the bytes 1626ba7e (ERC-1271 isValidSignature) are not in the code
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  has: 20c13b0b
  absent: true
  says: the bytes 20c13b0b (legacy isValidSignature) are not in the code
  for:
  - evidence-1
  - justification
  - what
- id: sig-err
  bytecode: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  has: 57756b6f6e673a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text Wukong: INVALID_SIGNATURE'
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  has: 855afa1580156116c7573d6000803e3d6000fd5b
  says: the code has a STATICCALL given all remaining gas (GAS, STATICCALL) followed by a revert on failure
  for:
  - what
- id: permit-ok
  call: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8304bee0762c52b38e357c851e05558a10feaed0b314f86c8f62845ee9786e2074299f4d1f55a1589427eac8d556ea63c04a3735f0fe18ded7cff60c6e360aaa'
  is: 0x
  says: a permit signed by the key of 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf does not revert
  for:
  - action
  - what
- id: bad-sig
  call: '0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317'
  data: '0xd505accf0000000000000000000000003e1888d320603b9cf7ab1c017b1e3f07a3805522000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8304bee0762c52b38e357c851e05558a10feaed0b314f86c8f62845ee9786e2074299f4d1f55a1589427eac8d556ea63c04a3735f0fe18ded7cff60c6e360aaa'
  reverts_with: 'Wukong: INVALID_SIGNATURE'
  says: 'the same signature with owner 0x3e1888d320603b9cf7ab1c017b1e3f07a3805522 reverts with Wukong: INVALID_SIGNATURE'
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f12420f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Wukong LP token permit is ECDSA-only, approve open; dormant but anyone
    can mint. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5f461b18f23f3dadd6cc00a61b370688fad4a64e416bf2357e5890939e6d094f"
related: []
---

## What happens

This unverified Uniswap V2-style DAI/WUKONG pair, Wukong LPs, lets an LP holder approve a spender by signed permit. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. Permit can still be called, but the zero address holds all 1,000 LP tokens.

## Evidence

- [Bytecode](https://etherscan.io/address/0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317#code) has permit and the INVALID_SIGNATURE check on the recovered signer, and no ERC-1271 call.
- [The pair](https://etherscan.io/address/0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317) has an LP supply of 1,000, all held by the zero address.

## Reviewer notes

### Mechanism

The code is a Uniswap V2 pair renamed Wukong (name Wukong LPs, revert texts prefixed Wukong:). permit (d505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS, STATICCALL, no fixed amount), and reverts with Wukong: INVALID_SIGNATURE unless the recovered address equals the owner argument. Nothing asks the owner's code: neither ERC-1271 selector (1626ba7e, 20c13b0b) is in the code. approve (095ea7b3) sets the allowance from the caller directly. Under EIP-8151 an owner whose account takes real code recovers nothing, so permit fails for it while approve remains; an EIP-7702 delegation still recovers. At the block a permit signed by a fresh key succeeds in an eth_call and a wrong signer reverts with INVALID_SIGNATURE. Total supply is 1,000 and the zero address holds all of it (the locked minimum liquidity), so no account holds LP tokens today. Reserves are 32 DAI-wei and 31,623 WUKONG-wei.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: erc1271: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: gas (fixed-gas-recovery): the precompile call forwards GAS, no constant.
- Ruled out: breaks-by-itself: no replays in the dossier and no calls in the 90 days to the block; nothing fails with nobody migrating.
- Ruled out: path-closed: permit succeeds at the block for a fresh signer, so the path is open; the pair has mint (6a627842), the Uniswap V2 way to create LP tokens.
- Ruled out: wrong-code: the code hash read at the block, 0xed7497d33130a1a359725a1a58eded7cd6966b51923587ed548ff6295c16d396, matches the dossier.
- Ruled out: copies: the family has 4 addresses; this card covers 0x0f12420f55a6cb6bd375feeb9a81d2e60ed6c317 only. Last recovery in the dossier: tx 0x38bf95254b977f5e68b26ab3abd0861c2c74e92af590c52c347ab00a8c3e1748 (block 15,447,106, a removeLiquidityWithPermit via router 0x0e6e11a91d4c1b5a5fecc0fa6d4940d635efb10d), not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
