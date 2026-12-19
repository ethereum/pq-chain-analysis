---
id: impossiblepair-b7dfa008-signed-shortcut-lost
format: 2
title: DAI/USDT pool LP holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for holders with real code; a direct approve still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7dfa00870602cf09c5a91123f8910742778ad16'
  name: ImpossiblePair
  project: impossible-finance
  code: verified
  code_url: https://etherscan.io/address/0xb7dfa00870602cf09c5a91123f8910742778ad16#code
  copies: 11
  family: 6e39e48fe8f2f57bc66c683b0afd00eb
  upgradeable: 'no'
value:
  usd: 4997
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell LP holders whose accounts take real code to approve by a direct call instead of signing a permit.
evidence_level: source
checks:
- id: permit
  source: '0xb7dfa00870602cf09c5a91123f8910742778ad16'
  file: contracts/ImpossibleERC20.sol
  lines:
  - 124
  - 126
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''IF: INVALID_SIGNATURE'');'
  says: permit recovers the signer with ecrecover and sets the allowance only if it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb7dfa00870602cf09c5a91123f8910742778ad16'
  file: contracts/ImpossibleERC20.sol
  lines:
  - 85
  - 88
  has: _approve(msg.sender, spender, value);
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: burn
  source: '0xb7dfa00870602cf09c5a91123f8910742778ad16'
  file: contracts/ImpossiblePair.sol
  lines:
  - 483
  - 485
  has: amount0 = liquidity.mul(balance0) / _totalSupply;
  says: burning LP tokens pays out the pool's tokens pro rata to the LP holder
  for:
  - evidence-2
  - whose
- id: supply
  call: '0xb7dfa00870602cf09c5a91123f8910742778ad16'
  fn: totalSupply()(uint256)
  args: []
  is: '5000000000000000'
  says: LP tokens are outstanding
  for:
  - whose
- id: pair
  call: '0xb7dfa00870602cf09c5a91123f8910742778ad16'
  fn: name()(string)
  args: []
  is: 'Impossible Swap LPs: DAI/USDT'
  says: the LP token is the Impossible Swap DAI/USDT pool's
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7dfa00870602cf09c5a91123f8910742778ad16'
  is: '4999028267306834167983'
  says: the pool holds about 4,999 DAI
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7dfa00870602cf09c5a91123f8910742778ad16'
  is: '0'
  says: the pool holds no USDT
  for:
  - evidence-2
- id: team
  source: '0xb7dfa00870602cf09c5a91123f8910742778ad16'
  file: contracts/ImpossiblePair.sol
  lines:
  - 15
  - 16
  has: '@author Impossible Finance'
  says: the verified source names Impossible Finance as the author of the Impossible Swap pair
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7dfa008, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The Impossible Finance pair''s LP permit (ImpossibleERC20.sol
    lines 124-126) approves only when the ECDSA-recovered address equals the owner, with no ERC-1271 path; approve
    (lines 85-88) and burn stay open to any holder. It holds about 4,999 DAI (reserve0), 0 USDT. Project impossible-finance
    rests on the @author line (ImpossiblePair.sol lines 15-16). The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ImpossibleERC20.sol:124-126 requires ecrecover == owner for permit and lines 85-88 approve sets it directly; name, DAI/USDT balances and supply match the node."
  claims: "2bf2e6f16db43edec13a06a11d44aa5a6f592e458b66dda18778d35ffb637518"
related: []
---

## What happens

This Impossible Swap DAI/USDT pool issues LP tokens whose permit approves a spender only when an ECDSA signature recovers the holder's address. A holder whose account takes real code can no longer sign a permit; a direct approve still works, and so does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xb7dfa00870602cf09c5a91123f8910742778ad16#code) requires the ECDSA-recovered address to equal the owner; approve does the same for the caller with no signature.
- The [pool](https://etherscan.io/address/0xb7dfa00870602cf09c5a91123f8910742778ad16) holds about 4,999 DAI and no USDT, paid out pro rata to LP holders when they burn.

## Reviewer notes

### Mechanism

permit (ImpossibleERC20.sol, lines 107-127) builds an EIP-712 digest over owner, spender, value, the owner's nonce and deadline, recovers it with ecrecover (line 124) and requires the result to be non-zero and equal to owner (line 125) before setting the allowance. There is no ERC-1271 branch, so under EIP-8151 an owner whose account has real code recovers to nothing and permit reverts. approve (lines 85-88) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. The bundled router source calls permit in its removeLiquidityWithPermit functions (ImpossibleRouter.sol line 537); those flows stop for such holders, while removal after a direct approve, or by sending LP tokens to the pair and calling burn (ImpossiblePair.sol lines 472-514), still works. ecrecover is called through Solidity with all remaining gas, so no fixed gas amount breaks under EIP-8151 by itself. At the block the pair is a stable-curve pool (isXybk true, trade state SELL_ALL, boosts 2000/2000) with reserves of about 4,999 DAI and 0 USDT and an LP supply of 5e15, of which 1,000 sit at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 107-127).
- Ruled out: a fixed gas amount to the precompile: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: a locked asset: approve (lines 85-88) and burn need no signature, so nothing is locked.
- Ruled out: the other 10 addresses running this code: each has its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
