---
id: kingswappair-c3c96477-signed-shortcut-lost
format: 2
title: KingSwap LP holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; a holder still approves a spender by a direct call, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3c96477e37015300989987b3636ccc1e607ae25'
  name: KingSwapPair
  code: verified
  code_url: https://etherscan.io/address/0xc3c96477e37015300989987b3636ccc1e607ae25#code
  copies: 8
  family: e351853b8cbdd3c9571f19b0c54853b6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders by calling approve from the account itself once it takes real code; its signed permits
  stop counting.
evidence_level: source
checks:
- id: ecr
  source: '0xc3c96477e37015300989987b3636ccc1e607ae25'
  file: contracts/kingswap/KingSwapERC20.sol
  line: 90
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with a raw ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: eq
  source: '0xc3c96477e37015300989987b3636ccc1e607ae25'
  file: contracts/kingswap/KingSwapERC20.sol
  line: 91
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "KingSwap: INVALID_SIGNATURE");'
  says: permit requires the recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc3c96477e37015300989987b3636ccc1e607ae25'
  file: contracts/kingswap/KingSwapERC20.sol
  lines:
  - 63
  - 66
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: token0
  call: '0xc3c96477e37015300989987b3636ccc1e607ae25'
  fn: token0()(address)
  args: []
  is: '0x0f956036a60e141c68bca12f1c6c2b458a56bbb2'
  says: the pool's first token
  for:
  - what
- id: token1
  call: '0xc3c96477e37015300989987b3636ccc1e607ae25'
  fn: token1()(address)
  args: []
  is: '0x5a731151d6510eb475cc7a0072200cffc9a3bfe5'
  says: the pool's second token
  for:
  - what
- id: sym0
  call: '0x0f956036a60e141c68bca12f1c6c2b458a56bbb2'
  fn: symbol()(string)
  args: []
  is: GIFT
  says: the first token's symbol is GIFT
  for:
  - what
- id: sym1
  call: '0x5a731151d6510eb475cc7a0072200cffc9a3bfe5'
  fn: symbol()(string)
  args: []
  is: $KING
  says: the second token's symbol is $KING
  for:
  - what
- id: supply
  call: '0xc3c96477e37015300989987b3636ccc1e607ae25'
  fn: totalSupply()(uint256)
  args: []
  is: '7071067811865475'
  says: the LP supply at the block
  for:
  - evidence-2
- id: reserves
  call: '0xc3c96477e37015300989987b3636ccc1e607ae25'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '50000000000000000'
  - '1000000000000000'
  - '1605595436'
  says: the reserves and their last update time, 1605595436 (2020-11-17)
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c3c96477, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KingSwapPair (verified): permit compares the raw ecrecover result with the named owner (KingSwapERC20.sol
    lines 81-93), no ERC-1271 or code-size branch; approve stays direct: migration notice, INFORMATIONAL (PQ-19),
    down from the study''s LOW. Reserves unchanged since 2020. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover==owner (KingSwapERC20.sol:90-91) with no ERC-1271 branch; approve (63-66) keeps the direct path; supply and reserves re-read match"
  claims: "c67c78c9f563ed0d1c69d6ec7981063b7b32344de4ded6c8d90eb3e481ae80c7"
related: []
---

## What happens

This KingSwap pool for GIFT and $KING issues an LP token that a holder can approve for a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc3c96477e37015300989987b3636ccc1e607ae25#code) requires the ecrecover result to equal the named owner; approve sets the caller's own allowance.
- [The pool](https://etherscan.io/address/0xc3c96477e37015300989987b3636ccc1e607ae25#readContract) has an LP supply of 7,071,067,811,865,475 units; its reserves last changed in November 2020.

## Reviewer notes

### Mechanism

KingSwapPair inherits KingSwapERC20, the LP token. permit (KingSwapERC20.sol, lines 81-93) builds an EIP-712 digest with the owner's nonce, recovers it with a raw Solidity ecrecover (line 90) that forwards all gas, and requires the recovered address to be non-zero and equal to the owner named in the call (line 91) before setting the allowance. There is no ERC-1271 or code-size branch. approve (lines 63-66) sets the allowance of msg.sender directly, so an LP holder whose account has real code can still approve by calling it, or by sending its LP to the pool and calling burn. At the block the pool's token0 is GIFT, token1 is $KING, the LP supply is 7,071,067,811,865,475 and the reserves' last update timestamp is 1605595436 (2020-11-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 81-93).
- Ruled out: a fixed gas amount: the recovery is a Solidity ecrecover with all gas, not a staticcall with a constant.
- Ruled out: a lost act: approve (lines 63-66) gives the same allowance by a direct call, so nothing is locked.
- Ruled out: an unused implementation: this address is the pair itself, not a proxy, with its own tokens and a non-zero LP supply at the block.
- Ruled out: other pairs of the same factory (allPairsLength reads 8) run this code with their own state; they are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
