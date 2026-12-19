---
id: contract-32ff22f4-signed-shortcut-lost
format: 2
title: Liquidity holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  code: bytecode
  code_url: https://etherscan.io/address/0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098#code
  copies: 2
  family: 2f786d2c3b0cf9808ba84939625485fb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once the account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  has: 600060018286868660405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa158015
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141580156128bd57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b61292f57
  says: the recovered address must be non-zero and equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pool exposes permit
  for:
  - what
- id: badsig
  call: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'RibeSwap: INVALID_SIGNATURE'
  says: a signature that does not recover to the owner is refused
  for:
  - evidence-1
  - what
- id: approve
  call: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder can approve a spender by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: token0
  call: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  fn: token0()(address)
  is: '0x15f2ED83abeF5cdc462975310B958C237eaE4710'
  says: the pool's first token
  for:
  - what
- id: token1
  call: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: name
  call: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  fn: name()(string)
  is: 'RibeSwap '
  says: the pool's share token is named RibeSwap
  for:
  - what
- id: pair
  call: '0x5accfe50f9d5a9f3cdab8864943250b1074146b1'
  fn: getPair(address,address)(address)
  args:
  - '0x15f2ED83abeF5cdc462975310B958C237eaE4710'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: '0x32ff22F4F3af2623f81ba169F5c8B1544fcd0098'
  says: the factory lists this address as the pool for the pair
  for:
  - what
- id: supply
  call: '0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool shares exist at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-32ff22f4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified RibeSwap pair (token/WETH) whose permit reverts INVALID_SIGNATURE unless ECDSA
    recovers the holder; no ERC-1271 path, direct approve works: migration notice, INFORMATIONAL (PQ-19), down from
    the study''s LOW. Share supply is 0 at the block, but anyone can add liquidity, so the path is not closed. Bytecode
    evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit bytecode requires ecrecover result nonzero and equal to owner (bad sig reverts INVALID_SIGNATURE); direct approve returns true; totalSupply 0; factory getPair names it"
  claims: "66d53a1b3be8d9d760ccc862f0c7d15f34ae302d9bf4f338e34016f926f09695"
related: []
---

## What happens

This RibeSwap pool of a token and WETH lets a holder approve a spender of its shares by signature (permit). The ECDSA signer must equal the holder: a holder whose account takes real code loses this path; a direct approve still works. The pool has no liquidity: its share supply is zero.

## Evidence

- The pool's [bytecode](https://etherscan.io/address/0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098#code) recovers the permit signer with ecrecover and reverts unless it equals the holder.
- Its [code page](https://etherscan.io/address/0x32ff22f4f3af2623f81ba169f5c8b1544fcd0098#readContract) shows a share supply of zero at the block.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (strings 'RibeSwap: EXPIRED', 'RibeSwap: INVALID_SIGNATURE'). permit (0xd505accf) checks the deadline, hashes the EIP-712 digest, calls the ecrecover precompile (PUSH1 0x01 ... GAS STATICCALL, all gas forwarded, at 0x27eb-0x283b), and requires recovered != 0 and recovered == owner (0x2856-0x28c1), else reverts 'RibeSwap: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's allowance directly. The factory 0x5accfe50... returns this address for getPair(token0, WETH). totalSupply is 0, so no liquidity was ever minted (a mint locks MINIMUM_LIQUIDITY for good). The fixed gas question does not arise: the recovery forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS.
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL and no upgrade selector; it cannot change.
- Ruled out: a project slug: the code is unverified and only the token name 'RibeSwap ' names it; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
