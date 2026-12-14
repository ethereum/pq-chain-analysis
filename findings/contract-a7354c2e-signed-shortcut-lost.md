---
id: contract-a7354c2e-signed-shortcut-lost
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
  address: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  code: bytecode
  code_url: https://etherscan.io/address/0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39#code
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
- id: name
  call: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: name()(string)
  args: []
  is: SushiSwap LP Token
  says: the pair's name is SushiSwap LP Token
  for:
  - what
- id: symbol
  call: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: symbol()(string)
  args: []
  is: SLP
  says: the pair's symbol is SLP
  for:
  - notes
- id: factory-of
  call: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: factory()(address)
  args: []
  is: '0x2055723f9e1112fe157e0a2f00cb535b4155e53a'
  says: the pair's factory is 0x2055723f
  for:
  - notes
- id: no-upgrade
  selector: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: t0
  call: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: token0()(address)
  args: []
  is: '0x18bc66f0c15e27179dd8e2277c1c9c056df0a14d'
  says: token0 is 0x18bc66f0
  for:
  - notes
- id: t0sym
  call: '0x18bc66f0c15e27179dd8e2277c1c9c056df0a14d'
  fn: symbol()(string)
  args: []
  is: DEEPAI
  says: token0's symbol is DEEPAI
  for:
  - what
- id: t1
  call: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: factory
  call: '0x2055723f9e1112fe157e0a2f00cb535b4155e53a'
  fn: getPair(address,address)(address)
  args:
  - '0x18bc66f0c15e27179dd8e2277c1c9c056df0a14d'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  says: the factory lists this address as the DEEPAI/WETH pair
  for:
  - notes
- id: permit-sel
  selector: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - action
  - justification
  - what
- id: no-owner
  selector: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-pause
  selector: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: paused()
  absent: true
  says: the code has no paused function
  for:
  - what
- id: sig-err
  bytecode: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text UniswapV2: INVALID_SIGNATURE of permit''s recovered-owner check'
  for:
  - evidence-1
  - justification
  - what
- id: expired
  bytecode: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  has: 556e697377617056323a2045585049524544
  says: 'the code holds permit''s deadline revert text UniswapV2: EXPIRED'
  for:
  - notes
- id: ecr
  bytecode: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  has: 855afa158015611ae3573d6000803e3d6000fd5b
  says: the recovery is a staticcall that forwards all gas (GAS, STATICCALL) just before the recovered-owner check
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no1271-legacy
  bytecode: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: totalSupply()(uint256)
  args: []
  is: '31622776601683793'
  says: the LP supply is 31,622,776,601,683,793 wei
  for:
  - evidence-2
  - what
- id: lp-zero
  call: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 wei of LP sit at the zero address
  for:
  - what
- id: lp-holder
  call: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3511d40ee8eb992fe125ac32eed82d42e755073'
  is: '31622776601682793'
  says: 0xf3511d40 holds the rest of the LP supply
  for:
  - evidence-2
  - what
- id: holder-code
  code: '0xf3511d40ee8eb992fe125ac32eed82d42e755073'
  is: contract
  says: the LP holder is an account with real code
  for:
  - what
- id: lp-tx
  tx: '0xd75749ef94257e81e4c1c76962d1d1d5be79dbe71b2cbf2c08fe93be16a3c629'
  to: '0xf3511d40ee8eb992fe125ac32eed82d42e755073'
  ok: true
  says: the transaction that moved the LP tokens to 0xf3511d40 succeeded
  for:
  - evidence-2
- id: lp-log
  logs: '0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 22567117
  to: 22567117
  topics:
  - '0x000000000000000000000000ef259d2b01f3248e3598524198c0534804735b57'
  - '0x000000000000000000000000f3511d40ee8eb992fe125ac32eed82d42e755073'
  count: 1
  has: 7058bf6e27a369
  says: in that block the pair logged one Transfer of 31,622,776,601,682,793 wei of LP from the minter 0xef259d2b
    to 0xf3511d40
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7354c2e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and approve selectors, the INVALID_SIGNATURE text and the GAS/STATICCALL recovery are in the bytecode; no owner, pause or 1271 selector, so the live permit path is lost only for migrated holders"
  claims: "d590d897529e6c26fcdacb0a02f8dd738a51948533ae75759edb3991ce396fc5"
related: []
---

## What happens

This unverified DEEPAI/WETH pair lets LP holders approve by signed permit, a live path with no owner or pause. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. Its LP tokens sit with one contract, apart from 1,000 at the zero address.

## Evidence

- [Bytecode](https://etherscan.io/address/0xa7354c2ef027f52c66f6ec766b9bfa0fa32d3a39#code) has permit and the INVALID_SIGNATURE check on the recovered signer.
- [The LP transfer](https://etherscan.io/tx/0xd75749ef94257e81e4c1c76962d1d1d5be79dbe71b2cbf2c08fe93be16a3c629) moved the minted LP tokens to the contract that holds them at the block.

## Reviewer notes

### Mechanism

The code is a Uniswap V2-style pair (name SushiSwap LP Token, symbol SLP) of DEEPAI and WETH, made by factory 0x2055723f9e1112fe157e0a2f00cb535b4155e53a, whose getPair returns this address. permit (d505accf) checks the deadline (EXPIRED), builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (GAS, STATICCALL), and requires the recovered address to be non-zero and equal to the owner argument, else it reverts with UniswapV2: INVALID_SIGNATURE. Nothing asks the owner's code. approve (095ea7b3) sets the allowance directly. The code has no owner, pause or upgrade function. Under EIP-8151 an owner whose account takes real code recovers nothing, so permit fails for it and approve remains. Total supply is 31,622,776,601,683,793 wei of LP: 1,000 at the zero address and the rest at 0xf3511d40ee8eb992fe125ac32eed82d42e755073, an account with real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for ecrecover: the call forwards GAS, no constant.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a pause or owner switch on permit: owner() and paused() selectors are absent.
- Ruled out: a replay or recoveries: none in the dossier's scan, and it lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
