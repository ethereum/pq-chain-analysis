---
id: anyswapv6erc20-3ff1af9e-signed-shortcut-lost
format: 2
title: anySFI permit and transferWithPermit stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  file: AnyswapV6ERC20.sol
  line: 474
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  file: AnyswapV6ERC20.sol
  line: 493
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  file: AnyswapV6ERC20.sol
  lines:
  - 513
  - 514
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  file: AnyswapV6ERC20.sol
  lines:
  - 523
  - 524
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  file: AnyswapV6ERC20.sol
  lines:
  - 432
  - 434
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  file: AnyswapV6ERC20.sol
  lines:
  - 533
  - 540
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  file: AnyswapV6ERC20.sol
  lines:
  - 375
  - 377
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: deposit-mint
  source: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  file: AnyswapV6ERC20.sol
  lines:
  - 351
  - 354
  has: IERC20(underlying).safeTransferFrom(msg.sender, address(this), amount);
  says: deposit takes the caller's underlying and mints the same amount to it
  for:
  - what
- id: underlying
  call: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  fn: underlying()(address)
  is: '0xb753428af26E81097e7fD17f40c88aaA3E04902c'
  says: the token wraps 0xb753428a…902c
  for:
  - what
- id: underlying-symbol
  call: '0xb753428af26e81097e7fd17f40c88aaa3e04902c'
  fn: symbol()(string)
  is: SFI
  says: the wrapped token is SFI
  for:
  - what
- id: supply
  call: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens are outstanding at the block
  for:
  - what
- id: supply-earlier
  call: '0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3'
  fn: totalSupply()(uint256)
  is: '0'
  at: 22000000
  says: no tokens were outstanding at block 22,000,000 either
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: permit (AnyswapV6ERC20.sol:474) and transferWithPermit (:493) require ecrecover to return the holder (:513, :523); approve and transfer stay direct; no ERC-1271 path."
  claims: "6feed14f6b171dc6cc179d1dbcc03a11bbf2b51e4d06af665015ec99fc915653"
related: []
---

## What happens

This token wraps SFI one for one and has no tokens outstanding at the block. A holder approves or moves tokens with an ECDSA signature, or by calling approve, transfer or withdraw itself. A holder whose account takes real code would lose only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x3ff1af9e583d3790ec51e1407c9e94d8d1133dc3#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 462-479) and transferWithPermit (lines 481-505) require verifyEIP712 or verifyPersonalSign (lines 507-525) to pass; both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve, transfer and withdraw act for msg.sender with no signature. The supply is zero at the block and at an earlier block, so no holder is affected today; deposit is open to anyone.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: both verify functions call only ecrecover (lines 513-514, 523-524), and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: other copies of this code: each has its own token and holders; this card is about anySFI (Spice) alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
