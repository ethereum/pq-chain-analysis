---
id: anyswapv6erc20-0615dbba-signed-shortcut-lost
format: 2
title: anyETH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code loses the signed paths; approve and transfer stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x0615dbba33fe61a31c7ed131bda6655ed76748b1#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0xba8da9dcf11b50b03fd5284f164ef5cdef910705'
value:
  usd: 503652
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve, transfer or withdraw directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  file: AnyswapV6ERC20.sol
  line: 438
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  file: AnyswapV6ERC20.sol
  line: 457
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  file: AnyswapV6ERC20.sol
  lines:
  - 477
  - 478
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  file: AnyswapV6ERC20.sol
  lines:
  - 487
  - 488
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - what
- id: approve-direct
  source: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  file: AnyswapV6ERC20.sol
  lines:
  - 396
  - 398
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  file: AnyswapV6ERC20.sol
  lines:
  - 497
  - 502
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
- id: withdraw-direct
  source: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  file: AnyswapV6ERC20.sol
  lines:
  - 339
  - 341
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - action
  - what
- id: symbol
  call: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  fn: symbol()(string)
  is: anyETH
  says: the token's symbol at the block
  for:
  - what
- id: underlying
  call: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  fn: underlying()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the token wraps WETH
  for:
  - what
- id: supply
  call: '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  fn: totalSupply()(uint256)
  is: '16769683593396100683'
  says: about 16.77 anyETH are outstanding at the block
  for:
  - evidence-2
  - what
- id: backing
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0615dbba33fe61a31c7ed131bda6655ed76748b1'
  is: '279099864483572967202'
  says: the token holds WETH at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit (AnyswapV6ERC20.sol:438,457) need ecrecover == target with no ERC-1271 path; approve, transfer and withdraw stay direct, matching PQ-19."
  claims: "0a6e19dcf8ea1520c405c2024c3e73bf16ef8a1b8d5c7dd4b54495f6a713b34c"
related: []
---

## What happens

This token, anyETH, wraps WETH; about 16.8 anyETH are outstanding. permit and transferWithPermit accept only an ECDSA signature from the holder. A holder whose account takes real code loses them, but approve, transfer and withdraw still work by direct call.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x0615dbba33fe61a31c7ed131bda6655ed76748b1#code) need ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0x0615dbba33fe61a31c7ed131bda6655ed76748b1) has 16.77 anyETH outstanding at the block, backed by WETH it holds.

## Reviewer notes

### Mechanism

permit (lines 426-443) and transferWithPermit (445-469) hash a typed struct with the holder's nonce and require verifyEIP712 or verifyPersonalSign (lines 471-489) to pass; both call ecrecover and require a non-zero result equal to the target, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (396-401), transfer (497-507) and withdraw (339-341) act for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: both verify functions call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: an unused copy: the supply changed between blocks 25,800,000 and 26,438,999, so the token is in use.
- Ruled out: the family's other copies, including the parent card's anySLEEPEE: this card is anyETH only; holders were not read (no log scan).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
