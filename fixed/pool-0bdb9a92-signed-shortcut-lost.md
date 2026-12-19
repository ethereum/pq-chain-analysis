---
id: pool-0bdb9a92-signed-shortcut-lost
format: 2
title: FLASH/YFI pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve and transfer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x0bdb9a928d9a7c1ce9579ff40f72902676480342#code
  copies: 19
  family: e8355caae980c43e9fb0170acb9d7b68
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: rec
  source: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  file: Pool.sol
  line: 206
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signed data is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  file: Pool.sol
  line: 208
  has: require(recoveredAddress != address(0) && recoveredAddress == signer
  says: the recovered address must be nonzero and equal the named signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  file: Pool.sol
  lines:
  - 298
  - 300
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit checks the owner's signature before setting the allowance
  for:
  - action
  - evidence-1
  - what
- id: twa-from
  source: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  file: Pool.sol
  line: 321
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization checks the sender's signature
  for:
  - what
- id: approve
  source: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  file: Pool.sol
  lines:
  - 261
  - 264
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  file: Pool.sol
  lines:
  - 266
  - 269
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's tokens with no signature
  for:
  - justification
  - what
- id: no-1271
  selector: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 isValidSignature is not in the runtime code
  for:
  - what
- id: no-1271-legacy
  selector: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy isValidSignature(bytes,bytes) is not in the runtime code
  for:
  - what
- id: permit-revert
  call: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'FLASH-ALT-LP Token:: INVALID_SIGNATURE'
  says: a permit with a signature that does not recover to the owner is refused
  for:
  - what
- id: pool
  call: '0xa91902085405ce0f648a7eb82045aefc1b7bac01'
  fn: pools(address)(address)
  args:
  - '0x0bc529c00c6401aef6d220be8c6ea1667f6ad93e'
  is: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  says: the factory registers this address as its YFI pool
  for:
  - what
- id: alt
  call: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  fn: token()(address)
  is: '0x0bc529c00c6401aef6d220be8c6ea1667f6ad93e'
  says: the pool's second token is YFI
  for:
  - what
- id: supply
  call: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP supply is the 1,000-unit minimum liquidity
  for:
  - what
- id: zero-held
  call: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the whole supply sits at the zero address, so no account holds LP tokens
  for:
  - what
- id: add-open
  call: '0xa91902085405ce0f648a7eb82045aefc1b7bac01'
  fn: addLiquidityInPool(uint256,uint256,uint256,uint256,address)()
  args:
  - 1000
  - 1000
  - 0
  - 0
  - '0x0bc529c00c6401aef6d220be8c6ea1667f6ad93e'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Pool:: INSUFFICIENT_LIQUIDITY_MINTED'
  says: an arbitrary caller's add of liquidity reaches the pool's minting step, so anyone can add liquidity
  for:
  - what
- id: last-tx
  tx: '0x959eb1b370928f838e3154377382bb7a1c070f61a6d0aea1d002111a1cf02533'
  to: '0x0bdb9a928d9a7c1ce9579ff40f72902676480342'
  ok: true
  says: the latest call to the pool, a direct approve of the factory for zero, succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0bdb9a92, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FLASH/YFI pool LP token (verified): permit and transferWithAuthorization accept only the holder''s
    ECDSA signature, no ERC-1271; approve and transfer work directly. Open: only the 1,000 minimum LP exists (at
    the zero address) and anyone can add liquidity (factory has no owner or pause). Holds dust. PQ-19, INFORMATIONAL.
    Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FLASH/YFI pool LP token (verified): permit and transferWithAuthorization accept only the holder's ECDSA signature, no ERC-1271; approve and transfer work directly. Open: only the 1,000 minimum LP e..."
  claims: "8b2518de704f35f50e0bcb976d36d9f2e8d77cbdc51ca946eb95d40eacdb6de1"
related: []
---

## What happens

This FLASH/YFI pool's LP token accepts permit and transferWithAuthorization only when an ECDSA signature recovers to the holder. A holder whose account takes real code loses both; approve and transfer still work. Today nobody holds its LP token, but anyone can add liquidity.

## Evidence

- [Verified source](https://etherscan.io/address/0x0bdb9a928d9a7c1ce9579ff40f72902676480342#code): permit requires the recovered address to equal the owner; approve needs no signature.
- [The last call](https://etherscan.io/tx/0x959eb1b370928f838e3154377382bb7a1c070f61a6d0aea1d002111a1cf02533) is a direct approve that sets the factory's allowance to zero.

## Reviewer notes

### Mechanism

PoolERC20._validateSignedData (Pool.sol, lines 198-209) recovers the EIP-712 digest with ecrecover and requires a nonzero result equal to the named signer. permit (lines 285-301) passes the owner and then sets the allowance; transferWithAuthorization (lines 303-327) passes from and then moves the tokens. approve (lines 261-264) and transfer (lines 266-269) act for msg.sender with no signature, so a holder whose account takes real code keeps both acts. The contract has no ERC-1271 path. Pool has no owner or upgrade path; its factory registers it as the YFI pool (pools(YFI)). At the block the LP supply is 1,000, all of it the minimum liquidity locked at the zero address, so no account holds LP tokens; a call of the factory's addLiquidityInPool from an arbitrary address reaches the pool's minting step, so anyone with FLASH and YFI can become a holder again.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a closed path: the supply is only the locked minimum, but an arbitrary caller's addLiquidityInPool reaches the pool's mint step, so the path is dormant, not closed.
- Ruled out: a rated break: ecrecover is called through Solidity's built-in, which forwards all remaining gas; no replay is listed for this code.
- Ruled out: the family's richest copy, 0x92f0d856ef5be5e3ce58072d43a14320f8f3a4dc (the factory's DAI pool, about 78 DAI held, with LP holders), is its own row; this address is in use as the factory's YFI pool.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
