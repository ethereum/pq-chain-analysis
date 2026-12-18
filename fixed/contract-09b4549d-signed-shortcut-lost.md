---
id: contract-09b4549d-signed-shortcut-lost
format: 2
title: LP holders of this V2-style pair whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  code: bytecode
  code_url: https://etherscan.io/address/0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 174
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call, not by a signed
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  fn: name()(string)
  args: []
  is: Grove LPs
  says: the pair's name is Grove LPs
  for:
  - what
- id: t0
  call: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  fn: token0()(address)
  args: []
  is: '0xbce569bb0db23a4422ab247b7256883e959a6984'
  says: token0 is 0xbce569bb
  for:
  - what
- id: testy
  call: '0xbce569bb0db23a4422ab247b7256883e959a6984'
  fn: name()(string)
  args: []
  is: Testy
  says: token0 is named Testy
  for:
  - what
- id: t1
  call: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  fn: token1()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: supply
  call: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  fn: totalSupply()(uint256)
  args: []
  is: '14142135623730950488'
  says: LP tokens exist at the block
  for:
  - action
  - evidence-2
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  is: '96177375503768821'
  says: the pair holds about 0.096 WETH
  for:
  - evidence-2
  - what
- id: reserves
  call: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '2080335270761339894845'
  - '96177375503768821'
  - '1672840751'
  says: the reserves were last synced at timestamp 1672840751 (2023-01-04)
  for:
  - what
- id: permit-sel
  selector: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-err
  bytecode: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  has: 47726f76653a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text Grove: INVALID_SIGNATURE of permit''s recovered-owner check'
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8'
  has: 5afa1580156116d4573d6000803e3d6000fd5b
  says: the code makes a staticcall that forwards all gas (GAS, STATICCALL) just before that check
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09b4549d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Grove LPs WETH/Testy pair (unverified, bytecode): permit''s only signature check is the ecrecover
    comparison with the owner (''Grove: INVALID_SIGNATURE''), no ERC-1271; open, no admin, not upgradeable; approve
    works directly. Candidate: whose stays a question. PQ-19, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Grove LPs WETH/Testy pair (unverified, bytecode): permit's only signature check is the ecrecover comparison with the owner ('Grove: INVALID_SIGNATURE'), no ERC-1271; open, no admin, not upgradeable..."
  claims: "1bdda2529ca277c624be2c4a5449d104f16840008d3f39f1bc1ba8773d6ca9ed"
related: []
---

## What happens

This unverified Uniswap V2-style WETH/Testy pair lets an LP holder approve a spender by signed permit. A holder whose account takes real code loses that path; approve still works, and an EIP-7702 delegation keeps permit. LP tokens exist and it holds WETH; its reserves last changed in January 2023.

## Evidence

- [Bytecode](https://etherscan.io/address/0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8#code) has permit and the Grove: INVALID_SIGNATURE check on the recovered signer, beside approve.
- [The pair](https://etherscan.io/address/0x09b4549d1382f4e3cc55963b4aa49e7de1d3d4b8) has LP supply above zero and holds WETH.

## Reviewer notes

### Mechanism

The code is a Uniswap V2 pair fork (name Grove LPs, symbol Grove-LP, revert texts prefixed Grove:). permit (d505accf) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all remaining gas (GAS, STATICCALL, no fixed amount), and requires the recovered address to be non-zero and equal to the owner argument, else it reverts with Grove: INVALID_SIGNATURE. Nothing asks the owner's code: neither ERC-1271 selector is in the code. approve (095ea7b3) sets the allowance for the caller directly. The only guards on the signed path are the deadline, the nonce and that comparison: no pause, flag or setter exists, and the pair is not upgradeable, so the path is open at the block. Under EIP-8151 an owner whose account takes real code recovers nothing, so permit fails for it while approve remains; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for ecrecover: the call forwards GAS, no constant.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a dormant or closed path: permit has no pause or flag guard; LP supply is 14.14 tokens, of which 1000 wei are locked at the zero address, so holders exist.
- Ruled out: whose: who holds the LP supply needs Transfer logs; the factory's feeTo and feeToSetter hold none. Left empty.
- Ruled out: copies: the dossier lists none; the factory 0xde6e59a0aeb96f804519abbe08e93d59d4fca9ef has one pair, this one.
- Ruled out: a team name: only the token and pair names (Grove, Testy) show, so no project is given.
- Ruled out: a replay or recoveries: none in the dossier; no calls in 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
