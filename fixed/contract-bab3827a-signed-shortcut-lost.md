---
id: contract-bab3827a-signed-shortcut-lost
format: 2
title: Mintyswap V2 LP permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only gasless approval by signature is lost; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  code: bytecode
  code_url: https://etherscan.io/address/0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39#code
  copies: 8
  family: b0d63ea30d517b3dd02f7d35a8a274ee
  upgradeable: 'no'
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell LP holders to use approve directly, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  fn: name()(string)
  is: Mintyswap V2
  says: the token is named Mintyswap V2
  for:
  - what
- id: pair0
  call: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  fn: token0()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: token0 is USDC
  for:
  - what
- id: pair1
  call: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 is WETH
  for:
  - what
- id: permit
  selector: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the Uniswap V2 permit typehash
  for:
  - evidence-1
  - what
- id: sigerr
  bytecode: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  has: 4d696e74797377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with MintyswapV2: INVALID_SIGNATURE when the recovered signer is not the owner'
  for:
  - evidence-1
  - what
- id: reserves
  call: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '1341963'
  - '743985342044589'
  - '1794869243'
  says: the pool holds liquidity providers' USDC and WETH
  for:
  - whose
- id: supply
  call: '0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39'
  fn: totalSupply()(uint256)
  is: '30702138347'
  says: LP tokens are outstanding
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bab3827a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mintyswap V2 USDC/WETH pool (unverified, Uniswap V2 shape): permit checks only ecrecover (no
    ERC-1271); a holder whose account takes real code can still approve directly. Re-rated from LOW to INFORMATIONAL
    PQ-19; holds about $3 of its LPs'' reserves. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block (Uniswap V2 pair clone with the permit typehash, ecrecover error string and approve beside permit), and the card fits PQ-19: the signed path is lost, the direct approve stays, rated INFORMATIONAL with liveness impact; the EIP-7702 sentence matches the rules' definition of real code."
  claims: "a6112205e0659b122b314760125d5f3b522c717ba095e0c714c8afe6be4fed9c"
related: []
---

## What happens

This Mintyswap V2 USDC/WETH pool lets an LP token holder approve a spender by an ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses the signed path only; an EIP-7702 delegation keeps working.

## Evidence

- The [pool's code](https://etherscan.io/address/0xbab3827a494d8a750d23b2c72ad1ec6ca812ea39#code) has permit with its signed type and an invalid-signature revert, beside approve.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 pair clone (name Mintyswap V2, token0 USDC, token1 WETH). permit (0xd505accf) builds the EIP-712 digest with the Uniswap V2 permit typehash, recovers the signer with ecrecover and reverts 'MintyswapV2: INVALID_SIGNATURE' unless it equals owner, then sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path: no isValidSignature selector in the code, and the strings show only the Uniswap V2 checks.
- Ruled out: fixed gas for the recovery: the study's scan found no constant gas for ecrecover in this code.
- Ruled out: seven other addresses run this code; this card covers this pool only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
